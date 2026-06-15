import os, argparse
import re

import shutil
from pastasolver.pasta_parser import PastaParser
from pastasolver.pasta_solver import Pasta
def get_n_loop_atoms(file_out_cmodels):
  lines=open(file_out_cmodels,'r').readlines()
  for line in lines:
    if line.startswith("The number of loop atoms: "):
       return int(line.split()[5])

def get_prob(file_out_counter):
  lines=open(file_out_counter,'r').readlines()
  line=lines[-1]
  return float(line.split()[-1])

def get_count(file_out_counter):
  lines=open(file_out_counter,'r').readlines()
  line=lines[-1]
  return int(line.split()[-1])

def get_prob_ganak(file_out_counter):
  lines=open(file_out_counter,'r').readlines()
  line=lines[-3]
  return float(line.split()[-1])

def get_count_ganak(file_out_counter):
  lines=open(file_out_counter,'r').readlines()
  line=lines[-2]
  return int(line.split()[-1])

def call_counter(file):
  file_qcnf='qcnf_'+file+'.qcnf'
  file_out='qbfCounter_output_'+file+'.txt'
  os.system('counter -i {0} --it wqbf > {1}'.format(file_qcnf, file_out))
  return get_prob(file_out)

def call_pcounter(file):
  file_qcnf='qcnf_'+file+'.qcnf'
  file_out='qbfCounter_output_'+file+'.txt'
  os.system('counter -i {0} --it pqbf > {1}'.format(file_qcnf, file_out))
  return get_count(file_out)

def call_mcounter(file):
  file_qcnf='qcnf_'+file+'.qcnf'
  file_out='qbfCounter_output_'+file+'.txt'
  os.system('counter -i {0} > {1}'.format(file_qcnf, file_out))
  return get_count(file_out)

def call_pasta(file, query):
   solver=Pasta(file,query)
   return solver.inference()

def call_external_counter(file, counter):
   print("Using external weighted model counter: {}".format(counter))
   if counter=="d4":
       return call_d4(file)
   else:
       return call_ganak(file)
   
def call_d4(file):
  file_qcnf='qcnf_'+file+'.qcnf'
  file_out='D4_output_'+file+'.txt'
  file_weights=file_qcnf+'.d4.weights'
  file_projection=file_qcnf+'.d4.projection'
  #print('d4 {0} -mc -wFile={1} -fpv={2} > {3}'.format(file_qcnf,file_weights,file_projection,file_out))
  os.system('d4 {0} -mc -wFile={1} -fpv={2} > {3}'.format(file_qcnf,file_weights,file_projection,file_out))
  #os.system('d4 {0} -mc -wFile {1} -fpv {2} > {3}'.format(file_qcnf,file_weights,file_projection,file_out))
  # todo:
  # check how to pass weights and projection files to d4
  # os.system('d4 {0} -mc > {1}'.format(file_qcnf,file_out))
  return get_prob(file_out)

def call_ganak(file):
  file_qcnf='qcnf_'+file+'.qcnf'
  file_out='Ganak_output_'+file+'.txt'
  # print("sed -n '/^c.p.show/!p' {0}|ganak --mode 1 > {1}".format(file_qcnf,file_out))
  # todo:
   # currently removing lines on projected variables because ganak   
   # does not seem to support them
  # os.system("sed -n '/^c.p.show/!p' {0}|ganak --mode 1 > {1}".format(file_qcnf,file_out))
  os.system('ganak --mode 1 {0}> {1}'.format(file_qcnf,file_out))
  return get_prob_ganak(file_out)

def call_external_counter_mc(file, counter):
   print("Using external model counter: {}".format(counter))
   if counter=="d4":
       return call_d4_mc(file)
   else:
       return call_ganak_mc(file)
   
def call_d4_mc(file):
  file_qcnf='qcnf_'+file+'.qcnf'
  file_out='D4_output_'+file+'.txt'
  # print('d4 {0} -mc > {1}'.format(file_qcnf,file_out))
  #os.system('d4 {0} -mc -wFile {1} -fpv {2} > {3}'.format(file_qcnf,file_weights,file_projection,file_out))
  os.system('d4 {0} -mc > {1}'.format(file_qcnf,file_out))
  return get_count(file_out)

def call_ganak_mc(file):
  file_qcnf='qcnf_'+file+'.qcnf'
  file_out='Ganak_output_'+file+'.txt'
#   print('sed -n 2,"$"p {0} | ganak --mode 0 1> {1}'.format(file_qcnf,file_out))
#   os.system('sed -n 2,"$"p {0} | ganak --mode 0 1> {1}'.format(file_qcnf,file_out))
  # todo:
  # currently removing lines on projected variables because ganak 
  # does not seem to support them

  # print("sed -n '/^c.p.weight/!p'  {0}  | sed -n '/^c.t.pwmc/!p' | sed -n '/^c.p.show/!p' | ganak --mode 0 1> {1}".format(file_qcnf,file_out))
  os.system("sed -n '/^c.p.weight/!p'  {0}  | sed -n '/^c.t.pwmc/!p' | sed -n '/^c.p.show/!p' | ganak --mode 0 1> {1}".format(file_qcnf,file_out))
  return get_count_ganak(file_out)

def call_external_counter_pc(file, counter):
   print("Using external projected model counter: {}".format(counter))
   if counter=="d4":
       return call_d4_pc(file)
   else:
       return call_ganak_pc(file)
   
def call_d4_pc(file):
  file_qcnf='qcnf_'+file+'.qcnf'
  file_out='D4_output_'+file+'.txt'
  # print('d4 {0} -mc > {1}'.format(file_qcnf,file_out))
  #os.system('d4 {0} -mc -wFile {1} -fpv {2} > {3}'.format(file_qcnf,file_weights,file_projection,file_out))
  os.system('d4 {0} -mc > {1}'.format(file_qcnf,file_out))
  return get_count(file_out)

def call_ganak_pc(file):
  file_qcnf='qcnf_'+file+'.qcnf'
  file_out='Ganak_output_'+file+'.txt'
#   print('sed -n 2,"$"p {0} | ganak --mode 0 1> {1}'.format(file_qcnf,file_out))
#   os.system('sed -n 2,"$"p {0} | ganak --mode 0 1> {1}'.format(file_qcnf,file_out))
  # todo:
  # currently removing lines on projected variables because ganak 
  # does not seem to support them

  # print("sed -n '/^c.p.weight/!p'  {0}  | sed -n '/^c.t.pwmc/!p' | sed -n '/^c.p.show/!p' | ganak --mode 0 1> {1}".format(file_qcnf,file_out))
  os.system("sed -n '/^c.p.weight/!p'  {0}  | sed -n '/^c.t.pwmc/!p' | sed -n '/^c.p.show/!p' | ganak --mode 0 1> {1}".format(file_qcnf,file_out))
  return get_count_ganak(file_out)

def compute_weight(file):
    line=open(file,'r').readline()
    weight=float(line.strip())
    return weight

def convert_to_Proj(filein, fileout, n_pf="all", prob=0.5):
    PROJECT_PATTERN = re.compile(r"^#project\s+([A-Za-z0-9_]+)\.\s*$")
    with open(filein, "r") as f:
        lines = f.readlines()

    exist_lines = []
    outlines = []

    for line in lines:
        match = PROJECT_PATTERN.match(line.strip())
        if match:
            atom = match.group(1)
            exist_lines.append(atom)
        else:
            outlines.append(line)

    if n_pf == "all":
        pf_lines = exist_lines
        e_lines = []
    else:
        pf_lines = exist_lines[:n_pf]
        e_lines = exist_lines[n_pf:]

    pf = []
    for atom in pf_lines:
        pf.append("{:.1f}::{}.\n".format(prob, atom))

    outlines = pf + e_lines + outlines

    with open(fileout, "w") as f:
        for line in outlines:
            f.write(line)

def weights_proj(filein, fileout):
    PROJECT_PATTERN = re.compile(r"^#project\s+([A-Za-z0-9_]+)\.\s*$")
    with open(filein, "r") as f:
        lines = f.readlines()

    exist_lines = []
    outlines = []

    for line in lines:
        match = PROJECT_PATTERN.match(line.strip())
        if match:
            atom = match.group(1)
            exist_lines.append(atom)
        else:
            outlines.append(line)
    wa = []
    for atom in exist_lines:
        wa.append("{} {}.\n".format(atom,"0.5"))

    with open(fileout, "w") as f:
        for line in wa:
            f.write(line)
parser = argparse.ArgumentParser()
parser.add_argument('-i','--i', help='input ASP program', required=True)
parser.add_argument('-c', '--c', help='counting AS', required=False, choices=['pasp', 'mc', 'pmc'], default='pasp')
parser.add_argument('-q','--q', help='query', required=False, default=None)
parser.add_argument('-e','--e', help='external model counter', required=False, default="d4")

parser.add_argument('-t','--t', help='timeout', default=5000, required=False)
args = parser.parse_args()

if args.c=="mc":
    file_out_cmodels=args.i+'.cmodels.out'
    os.system('gringo -o smodels {0} | cmodels -dimacs -output {0} > {1}'.format(args.i,file_out_cmodels))
    n_loop_atoms=get_n_loop_atoms(file_out_cmodels)
    if n_loop_atoms:
        mc=call_mcounter(args.i)
    else:
        mc=call_external_counter_mc(args.i, args.e)
        #_,up_p=call_pasta(args.i,args.q)
    print('Number of answer sets: {}'.format(mc))
else: 
    if args.c=="pmc":
      outfileind = args.i
#      outfileind_p = args.i.split(".lp")[0] + "_proj.lp"

      pasta_parser = PastaParser(outfileind, "true", for_asp_solver=True)
      pasta_parser.parse()

      file_up = args.i.split(".lp")[0] + "_pc.lp"
      program = pasta_parser.get_asp_program()
      program = list(
          filter(lambda x: x[0] != "#" and not x.startswith("myqueryatom"), program)
      )
      asp = "\n".join(program)

      fu = open(file_up, "w")
      fu.write(asp)
      fu.write("\n")
      fu.close()

      file_weights_up = "qcnf_" + file_up + ".qcnf.weights"
      print(file_weights_up)
      weights_proj(outfileind, file_weights_up)

      file_up_out_cmodels = file_up + ".cmodels.out"

      print("Program for projected count")
      os.system('gringo -o smodels {0} | cmodels -dimacs -output {0} > {1}'.format(file_up,file_up_out_cmodels))
      print('gringo -o smodels {0} | cmodels -dimacs -output {0} > {1}'.format(file_up,file_up_out_cmodels))

      n_loop_atoms_up = get_n_loop_atoms(file_up_out_cmodels)
      eliminatedweight_up = compute_weight("qcnf_" + file_up + ".qcnf.eliminated_weight")
     # elim_count_up = int(1 / eliminatedweight_up)
      if n_loop_atoms_up:
          up_p = call_pcounter(file_up) * eliminatedweight_up
      else:
          up_p = call_external_counter_mc(file_up, args.e) * eliminatedweight_up
      

      print("Projected count: {}".format(up_p))
    else:
      pasta_parser = PastaParser(args.i, args.q, for_asp_solver=True)
      pasta_parser.parse()
      # f = parser.get_file_handler()
      # program = f.readlines()
      # f.close()
      # program = list(filter(lambda x: x[0]!='#' and not x.startswith('myqueryatom'), program))
      # program_str = ''.join(program)
      # print(program_str)

      if args.q is None:
          pass

      else:
          file_up=args.i.split('.lp')[0]+'_up.lp'
          file_lo=args.i.split('.lp')[0]+'_lo.lp'
          program = pasta_parser.get_asp_program()
          program = list(filter(lambda x: x[0]!='#' and not x.startswith('myqueryatom'), program))
          asp='\n'.join(program)
          fu=open(file_up, "w")
          fu.write(asp)
          fu.write('\n')
          fu.write(':- not '+args.q+'.\n')
          fu.close()
          fl=open(file_lo, "w")
          fl.write(asp)
          fl.write('\n')
          fl.write(':- '+args.q+'.\n')
          fl.close()
          file_weights_up='qcnf_'+file_up+'.qcnf.weights'
          file_weights_lo='qcnf_'+file_lo+'.qcnf.weights'
          print(file_weights_up)
          fw=open(file_weights_up, "w")
          for fact in pasta_parser.probabilistic_facts:
                fw.write(fact+' '+str(pasta_parser.probabilistic_facts[fact])+'\n')
          fw.close()  
          shutil.copy(file_weights_up,file_weights_lo)     
          file_up_out_cmodels=file_up+'.cmodels.out'
          file_lo_out_cmodels=file_lo+'.cmodels.out'
          print("Program for upper probability")
          os.system('gringo -o smodels {0} | cmodels -dimacs -output {0} > {1}'.format(file_up,file_up_out_cmodels))
          print('gringo -o smodels {0} | cmodels -dimacs -output {0} > {1}'.format(file_up,file_up_out_cmodels))
          n_loop_atoms_up=get_n_loop_atoms(file_up_out_cmodels)
          print("Program for lower probability")
          os.system('gringo -o smodels {0} | cmodels -dimacs -output {0} > {1}'.format(file_lo,file_lo_out_cmodels))
          print('gringo -o smodels {0} | cmodels -dimacs -output {0} > {1}'.format(file_lo,file_lo_out_cmodels))
          n_loop_atoms_lo=get_n_loop_atoms(file_lo_out_cmodels)
          eliminatedweight_lo=compute_weight("qcnf_"+file_lo+".qcnf.eliminated_weight")
          eliminatedweight_up=compute_weight("qcnf_"+file_up+".qcnf.eliminated_weight")

          if n_loop_atoms_up:
            up_p=call_counter(file_up)*eliminatedweight_up
          else:
            up_p=call_external_counter(file_up, args.e)*eliminatedweight_up
            #_,up_p=call_pasta(args.i,args.q)
          print('Upper probability of query {}: {}'.format(args.q, up_p))

          if n_loop_atoms_lo:
            lo_p=1-call_counter(file_lo,)*eliminatedweight_lo
          else:
            lo_p=1-call_external_counter(file_lo, args.e)*eliminatedweight_lo
            #lo_p,_=call_pasta(args.i,args.q)

          print('Lower probability of query {}: {}'.format(args.q, lo_p))


# f=open(args.i, "r")
# fo=open('qcnf_'+args.i+'.qcnf', "a")
# program = f.readlines()
# for line in program:
#     if line.startswith('% '):
#         els=line.split()
#         fact=els[1]
#         prob=float(els[2])
#         fo.write('c p weight {} {} 0\n'.format(fact, prob))
# f.close()
# fo.close()
