import os, argparse
import re
import shutil
import subprocess
from pastasolver.pasta_parser import PastaParser
from pastasolver.pasta_solver import Pasta
def get_n_loop_atoms(out_gringo):
  lines=out_gringo.decode('utf-8').splitlines()
  for line in lines:
    if line.startswith("The number of loop atoms: "):
       return int(line.split()[5])

def get_prob(out):
  lines=out.decode('utf-8').splitlines()
  line=lines[-1]
  return float(line.split()[-1])

def get_count(out):
  lines=out.decode('utf-8').splitlines()
  line=lines[-1]
  return int(line.split()[-1])

def get_prob_ganak(out):
  lines=out.decode('utf-8').splitlines()
  line=lines[-3]
  return float(line.split()[-1])

def get_count_ganak(out):
  lines=out.decode('utf-8').splitlines()
  line=lines[-2]
  return int(line.split()[-1])

def call_gringo(file):
  out_gringo=subprocess.check_output(['gringo', '-o', 'smodels', file])
  #gringo = subprocess.run(['gringo', '-o', 'smodels', file], stdout=subprocess.PIPE)
  out=subprocess.check_output(['cmodels', '-dimacs', '-output', file], input=out_gringo)
  return out
  # gringo=subprocess.check_output(['gringo', '-o', 'smodels', file])
  # #gringo = subprocess.run(['gringo', '-o', 'smodels', file], stdout=subprocess.PIPE)
  # with open(file_out_cmodels, 'w') as out:
  #   subprocess.run(['cmodels', '-dimacs', '-output', file], stdin=gringo, stdout=out)

def call_counter(file):
  file_qcnf='qcnf_'+file+'.qcnf'
  file_out='qbfCounter_output_'+file+'.txt'
  print('counter -i {0} --it wqbf > {1}'.format(file_qcnf,file_out))
  # subprocess.run(['counter','-i {0} --it wqbf > {1}'.format(file_qcnf,file_out)])
  out=subprocess.check_output(['counter', '-i', file_qcnf, '--it', 'wqbf'])
  return get_prob(out)

def call_pcounter(file):
  file_qcnf='qcnf_'+file+'.qcnf'
  #file_out='qbfCounter_output_'+file+'.txt'
  out=subprocess.check_output(['counter', '-i', file_qcnf, '--it', 'pqbf'])
  #print("Output from projected model counter:\n{}".format(out.decode('utf-8')))
  return int(get_count(out))

def call_mcounter(file):
  file_qcnf='qcnf_'+file+'.qcnf'
#  file_out='qbfCounter_output_'+file+'.txt'
#  with open(file_out, 'w') as out:
  out=subprocess.check_output(['counter', '-i', file_qcnf])
  return get_count(out)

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
  #file_out='D4_output_'+file+'.txt'
  file_weights=file_qcnf+'.d4.weights'
  file_projection=file_qcnf+'.d4.projection'
  #print('d4 {0} -mc -wFile={1} -fpv={2} > {3}'.format(file_qcnf,file_weights,file_projection,file_out))
  out=subprocess.check_output(['d4', file_qcnf, '-mc', '-wFile={}'.format(file_weights), '-fpv={}'.format(file_projection)])
  #subprocess.run(['d4', file_qcnf, '-mc', '-wFile', file_weights, '-fpv', file_projection, '>', file_out])
  # todo:
  # check how to pass weights and projection files to d4
  # os.system('d4 {0} -mc > {1}'.format(file_qcnf,file_out))
  return get_prob(out)

def call_ganak(file):
  file_qcnf='qcnf_'+file+'.qcnf'
  #file_out='Ganak_output_'+file+'.txt'
  # print("sed -n '/^c.p.show/!p' {0}|ganak --mode 1 > {1}".format(file_qcnf,file_out))
  # todo:
   # currently removing lines on projected variables because ganak   
   # does not seem to support them
  # os.system("sed -n '/^c.p.show/!p' {0}|ganak --mode 1 > {1}".format(file_qcnf,file_out))
  out=subprocess.check_output(['ganak', '--mode', '1', file_qcnf])
  return get_prob_ganak(out)

def call_external_counter_mc(file, counter):
   print("Using external model counter: {}".format(counter))
   if counter=="d4":
       return call_d4_mc(file)
   else:
       return call_ganak_mc(file)
   
def call_d4_mc(file):
  file_qcnf='qcnf_'+file+'.qcnf'
  # file_out='D4_output_'+file+'.txt'
  # print('d4 {0} -mc > {1}'.format(file_qcnf,file_out))
  #os.system('d4 {0} -mc -wFile {1} -fpv {2} > {3}'.format(file_qcnf,file_weights,file_projection,file_out))
  out=subprocess.check_output(['d4', file_qcnf, '-mc'])
  return get_count(out)

def call_ganak_mc(file):
  file_qcnf='qcnf_'+file+'.qcnf'
  #file_out='Ganak_output_'+file+'.txt'
  with open(file_qcnf, 'r') as qcnf:
    lines=qcnf.readlines()

  # remove lines starting with c.p.weight, c.t.pwmc, c.p.show
  lines = [line for line in lines if not (line.startswith('c p weight') or line.startswith('c t pwmc') or line.startswith('c p show'))]
  #print("filtered lines:\n{}".format(''.join(lines)))
  # convert lines to a binary string and pass it to ganak
  input_data = ''.join(lines).encode('utf-8')

#   print('sed -n 2,"$"p {0} | ganak --mode 0 1> {1}'.format(file_qcnf,file_out))
#   os.system('sed -n 2,"$"p {0} | ganak --mode 0 1> {1}'.format(file_qcnf,file_out))
  # todo:
  # currently removing lines on projected variables because ganak 
  # does not seem to support them

  # print("sed -n '/^c.p.weight/!p'  {0}  | sed -n '/^c.t.pwmc/!p' | sed -n '/^c.p.show/!p' | ganak --mode 0 1> {1}".format(file_qcnf,file_out))
  # out_weight=subprocess.check_output(['sed', '-n', '/^c.p.weight/!p', file_qcnf])
  # print("out_weight:\n{}".format(out_weight.decode('utf-8')))
  # out_pwmc=subprocess.check_output(['sed', '-n', '/^c.t.pwmc/!p'], input=out_weight)
  # out_show=subprocess.check_output(['sed', '-n', '/^c.p.show/!p'], input=out_pwmc)
  # print("out_show:\n{}".format(out_show.decode('utf-8')))
  out=subprocess.check_output(['ganak', '--mode', '0'], input=input_data)
  return get_count_ganak(out)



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

def weights_proj(filein, fileout, file_weights):
  PROJECT_PATTERN = re.compile(r"^#project\s+([A-Za-z0-9_]+)\.\s*$")
  SHOW_PATTERN = re.compile(r"^#show.*")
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
          match_show = SHOW_PATTERN.match(line.strip())
          if not match_show:
            outlines.append(line)
  wa = []
  for atom in exist_lines:
      wa.append("{} {}.\n".format(atom,"1"))

  with open(file_weights, "w") as f:
      for line in wa:
          f.write(line)
  with open(fileout, "w") as f:
      for line in outlines:
          f.write(line)



def model_counting(file, external_counter="d4"):
  #file_out_cmodels=args.i+'.cmodels.out'
  out_gringo=call_gringo(file)
#    subprocess.run(['gringo', '-o', 'smodels', args.i, '|', 'cmodels', '-dimacs', '-output', args.i, '>', file_out_cmodels], shell=True)
  n_loop_atoms=get_n_loop_atoms(out_gringo)
  if n_loop_atoms:
      mc=call_mcounter(file)
  else:
      mc=call_external_counter_mc(file, external_counter)
      #_,up_p=call_pasta(file,args.q)
  return mc

def project_model_counting(file, external_counter="d4"):

#      outfileind_p = args.i.split(".lp")[0] + "_proj.lp"

  file_pc = file.split(".lp")[0] + "_pc.lp"
  file_weights = "qcnf_" + file_pc + ".qcnf.weights"
  #print(file_weights_up)
  weights_proj(file, file_pc, file_weights)

  # file_up_out_cmodels = file_up + ".cmodels.out"

  #print("Program for projected count")
  out_gringo=call_gringo(file_pc)
  # print('gringo -o smodels {0} | cmodels -dimacs -pmc -output {0} > {1}'.format(file_up,file_up_out_cmodels))

  n_loop_atoms = get_n_loop_atoms(out_gringo)
  #print('n_loop_atoms: {}'.format(n_loop_atoms))
  if n_loop_atoms:
      pmc = call_pcounter(file_pc)
  else:
      pmc = call_external_counter_mc(file_pc, external_counter) 
  return pmc

def upper_probability(file, query, asp, weights, external_counter="d4"):
  file_up=file.split('.lp')[0]+'_up.lp'
  fu=open(file_up, "w")
  fu.write(asp)
  fu.write('\n')
  fu.write(':- not '+query+'.\n')
  fu.close()
  #file_up_out_cmodels=file_up+'.cmodels.out'
  #print("Program for upper probability")
  #print('gringo', '-o', 'smodels', file_up, '|', 'cmodels', '-dimacs', '-output', file_up, '>', file_up_out_cmodels)
  file_weights_up='qcnf_'+file_up+'.qcnf.weights'
  with open(file_weights_up, "w") as fw:
    for w in weights:
        fw.write(w+'\n')
  #os.system('gringo -o smodels {0} | cmodels -dimacs -output {0} > {1}'.format(file_up,file_up_out_cmodels))
  out_gringo_up=call_gringo(file_up)
  #subprocess.run(['gringo', '-o', 'smodels', file_up, '|', 'cmodels', '-dimacs', '-output', file_up, '>', file_up_out_cmodels], shell=True)
  n_loop_atoms_up=get_n_loop_atoms(out_gringo_up)
  eliminatedweight_up=compute_weight("qcnf_"+file_up+".qcnf.eliminated_weight")
  print('n_loop_atoms_up: {}'.format(n_loop_atoms_up))
  if n_loop_atoms_up:
    up_p=call_counter(file_up)*eliminatedweight_up
  else:
    up_p=call_external_counter(file_up, external_counter)*eliminatedweight_up
    #_,up_p=call_pasta(args.i,args.q)
  return up_p

def consistency_probability(file, query, asp, weights, external_counter="d4"):
  file_cons=file.split('.lp')[0]+'_cons.lp'

  fc=open(file_cons, "w")
  fc.write(asp)
  fc.write('\n')
  fc.close()
  file_weights_cons='qcnf_'+file_cons+'.qcnf.weights'
  with open(file_weights_cons, "w") as fw:
    for w in weights:
        fw.write(w+'\n')
  out_gringo_c=call_gringo(file_cons)
  n_loop_atoms_c=get_n_loop_atoms(out_gringo_c)
  # print('n_loop_atoms_c: {}'.format(n_loop_atoms_c))  
  eliminatedweight_cons=compute_weight("qcnf_"+file_cons+".qcnf.eliminated_weight")
  if n_loop_atoms_c:
    cons_p=call_counter(file_cons)*eliminatedweight_cons
  else:
    cons_p=call_external_counter(file_cons, external_counter)*eliminatedweight_cons
  #print('Inconsistent world probability of query {}'.format(incons_p))
  return cons_p

def lower_probability(file, query, incons, asp, weights, external_counter="d4"):
  file_lo=file.split('.lp')[0]+'_lo.lp'
  fl=open(file_lo, "w")
  fl.write(asp)
  fl.write('\n')
  fl.write(':- '+query+'.\n')
  fl.close()

  file_weights_lo='qcnf_'+file_lo+'.qcnf.weights'
  with open(file_weights_lo, "w") as fw:
    for w in weights:
        fw.write(w+'\n')

  # file_lo_out_cmodels=file_lo+'.cmodels.out'
  # file_incons_out_cmodels=file_incons+'.cmodels.out'
  #print("Program for lower probability")
  #print('gringo', '-o', 'smodels', file_lo, '|', 'cmodels', '-dimacs', '-output', file_lo, '>', file_lo_out_cmodels)
  out_gringo_lo=call_gringo(file_lo)
  n_loop_atoms_lo=get_n_loop_atoms(out_gringo_lo)
  #print('n_loop_atoms_lo: {}'.format(n_loop_atoms_lo))
  eliminatedweight_lo=compute_weight("qcnf_"+file_lo+".qcnf.eliminated_weight")

  if incons==False:
    incons_p=1-consistency_probability(file, query, asp, weights, external_counter)
  else:
    incons_p=0

  if n_loop_atoms_lo:
    lo_p=1-call_counter(file_lo)*eliminatedweight_lo-incons_p
  else:
    lo_p=1-call_external_counter(file_lo, external_counter)*eliminatedweight_lo-incons_p
    #lo_p,_=call_pasta(args.i,args.q)

  return lo_p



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


if __name__ == "__main__":
  parser = argparse.ArgumentParser()
  parser.add_argument('-i','--i', help='input ASP program', required=True)
  parser.add_argument('-c', '--c', help='counting AS', required=False, choices=['pasp', 'mc', 'pmc'], default='pasp')
  parser.add_argument('-q','--q', help='query', required=False, default=None)
  parser.add_argument('-e','--e', help='external model counter', required=False, default="d4")

  parser.add_argument('-t','--t', help='timeout', default=5000, required=False)
  # parser.add_argument('-l','--lp', help='lower prob', default=False, required=False)
  # parser.add_argument('-u','--up', help='upper prob', default=False, required=False)
  parser.add_argument('-l','--lp', help='computing lower probability only', default=False, required=False, nargs='?')
  parser.add_argument('-u','--up', help='computing upper probability only', default=False, required=False, nargs='?')
  parser.add_argument('-incons','--incons', help='consider also inconsistent worlds for the lower probability', default=False, required=False, nargs='?')

  args = parser.parse_args()

  if args.c=="mc":
      mc=model_counting(args.i,args.e)
      print('Model count: {}'.format(mc))
  elif args.c=="pmc":
      pmc=project_model_counting(args.i, args.e)
      print("Projected model count: {}".format(pmc))
  else:
      if args.lp is not False:
         lower_prob=True
         upper_prob=False
      elif args.up is not False:
         lower_prob=False
         upper_prob=True 
      else:
         lower_prob=True
         upper_prob=True

      if args.q is None:
          print("No query provided. Please provide a query using the -q option.")
          exit(1)

      pasta_parser = PastaParser(args.i, args.q, for_asp_solver=True)
      pasta_parser.parse()
      program = pasta_parser.get_asp_program()
      program = list(filter(lambda x: x[0]!='#' and not x.startswith('myqueryatom'), program))
      asp='\n'.join(program)
      weights=['{} {}\n'.format(fact, pasta_parser.probabilistic_facts[fact]) for fact in pasta_parser.probabilistic_facts]
      if upper_prob:
        up=upper_probability(args.i, args.q, asp, weights, args.e)
        print('Upper probability: {}'.format(up))
      if lower_prob:
        lo=lower_probability(args.i, args.q, args.incons, asp, weights,args.e)
        print('Lower probability: {}'.format(lo))

