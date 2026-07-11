import d4_ASP
import json
import subprocess
import argparse
import re
import math
from pastasolver.pasta_parser import PastaParser
from pastasolver.pasta_solver import Pasta

failure_count = 0

def test_passed(actual, expected):
  if  math.isclose(actual, expected):
    print(f"Test passed: {actual} == {expected}")
  else:
    print(f"Test failed: {actual} != {expected}")
    global failure_count
    failure_count += 1

def call_mc(filename, mc_true, external_model_counter, no_command):
  if external_model_counter is not None:
    mc = d4_ASP.model_counting(filename,external_model_counter)
    print(f"Model counting for {filename} using {external_model_counter}: {mc}")
  else:
    mc = d4_ASP.model_counting(filename)
    print(f"Model counting for {filename}: {mc}")

  test_passed(mc,mc_true)

  print(f"No command: {no_command}")
  if no_command:
    return
  
  if external_model_counter is not None:
    emc_option=['-e', external_model_counter]
  else:
    emc_option=[]  
  output = subprocess.check_output(['python3', 'd4_ASP.py', '-i', filename, '-c', 'mc'] + emc_option)
  mc_pattern = re.compile(r"Model count: (\d+)")
  mc_match = mc_pattern.search(output.decode('utf-8'))
  if not mc_match:
    print(f"Error: Could not find model count for {filename}.")
  else:
    mc=int(mc_match.group(1))
    test_passed(mc,mc_true)

    # # run the mc command and get the actual output
    # actual_output = d4_ASP.run_mc(filename, mc)
    # # compare the actual output with the expected output
    # assert actual_output == expected_output, f"Test case failed: {test_case['name']}. Expected: {expected_output}, Actual: {actual_output}"

def call_pmc(filename, mc_true, external_model_counter, no_command):
  if external_model_counter is not None:
    mc = d4_ASP.project_model_counting(filename,external_model_counter)
    print(f"Projected Model counting for {filename} using {external_model_counter}: {mc}")
  else:
    mc = d4_ASP.project_model_counting(filename)
    print(f"Projected Model counting for {filename}: {mc}")

  test_passed(mc,mc_true)

  if no_command:
    return
  
  if external_model_counter is not None:
    emc_option=['-e', external_model_counter]
  else:
    emc_option=[]
  output = subprocess.check_output(['python3', 'd4_ASP.py', '-i', filename, '-c', 'pmc'] + emc_option)
  mc_pattern = re.compile(r"Projected model count: (\d+)")
  mc_match = mc_pattern.search(output.decode('utf-8'))
  if not mc_match:
    print(f"Error: Could not find model count for {filename}.")
  else:
    mc=int(mc_match.group(1))
    test_passed(mc,mc_true)

def call_lp(filename, query, asp, weights, incons, external_model_counter, lp_true, no_command):
  if external_model_counter is not None:
    lp = d4_ASP.lower_probability(filename,query,incons, asp, weights, external_model_counter)
    print(f"Lower probability for {filename} using {external_model_counter}: {lp}")
  else:
    lp = d4_ASP.lower_probability(filename, query,incons, asp, weights)
    print(f"Lower probability for {filename}: {lp}")

  test_passed(lp,lp_true)  
  if no_command:
    return
  
  if external_model_counter is not None:
    emc_option=['-e', external_model_counter]
  else:
    emc_option=[]
  output = subprocess.check_output(['python3', 'd4_ASP.py', '-i', filename, '-q', query] + emc_option)
  p_pattern = re.compile(r"Lower probability: (\d+\.\d+(e[+-]?\d+)?)")
  p_match = p_pattern.search(output.decode('utf-8'))
  if not p_match:
    print(f"Error: Could not find model count for {filename}.")
  else:
    lp=float(p_match.group(1))
    test_passed(lp,lp_true)

def call_up(filename, query, asp, weights, external_model_counter, up_true, no_command):
  if external_model_counter is not None:
    up = d4_ASP.upper_probability(filename,query,asp, weights, external_model_counter)
    print(f"Upper probability for {filename} using {external_model_counter}: {up}")
  else:
    up = d4_ASP.upper_probability(filename, query, asp, weights)
    print(f"Upper probability for {filename}: {up}")

  test_passed(up,up_true)  
  if no_command:
    return
  
  if external_model_counter is not None:
    emc_option=['-e', external_model_counter]
  else:
    emc_option=[]
  output = subprocess.check_output(['python3', 'd4_ASP.py', '-i', filename, '-q', query] + emc_option)
  p_pattern = re.compile(r"Upper probability: (\d+\.\d+(e[+-]?\d+)?)")
  p_match = p_pattern.search(output.decode('utf-8'))
  if not p_match:
    print(f"Error: Could not find model count for {filename}.")
  else:
    up=float(p_match.group(1))
    test_passed(up,up_true)

parser = argparse.ArgumentParser()
parser.add_argument('-nc','--no-command', help='don\'t test command line', default=False, required=False, nargs='?')
args = parser.parse_args()
# read test-case.json file
with open('test-cases.json', 'r') as f:
  test_cases = json.load(f)

if args.no_command is not False:
  no_command=True
else:
  no_command=False
for test_case in test_cases:
  filename = test_case['filename']
  # test whether test_case['mc'] exists
  if 'mc' in test_case:
    mc = test_case['mc']
    if 'external_model_counter' in test_case:
      external_model_counter = test_case['external_model_counter']
    else:
      external_model_counter = None
    call_mc(filename, mc, external_model_counter, no_command)
  if 'pmc' in test_case:
    pmc = test_case['pmc']
    if 'external_model_counter' in test_case:
      external_model_counter = test_case['external_model_counter']
    else:
      external_model_counter = None
    call_pmc(filename, pmc, external_model_counter, no_command)
  if 'pasp' in test_case:
    pasp = test_case['pasp']
    pasta_parser = PastaParser(filename, "true",for_asp_solver=True)
    pasta_parser.parse()
    program = pasta_parser.get_asp_program()
    program = list(filter(lambda x: x[0]!='#' and not x.startswith('myqueryatom'), program))
    asp='\n'.join(program)
    weights=['{} {}\n'.format(fact, pasta_parser.probabilistic_facts[fact]) for fact in pasta_parser.probabilistic_facts]
    for test_info in pasp:
      if 'external_model_counter' in test_info:
        external_model_counter = test_info['external_model_counter']
      else:
        external_model_counter = None

      query = test_info['query']
      print(f"Testing query: {query} for file: {filename}")
      if 'lower_probability' in test_info:
        lower_probability = test_info['lower_probability']
        call_lp(filename, query, asp, weights, False, external_model_counter, lower_probability, no_command)
        if external_model_counter is not None:
          call_lp(filename, query, asp, weights, False, None, lower_probability, no_command)
      if 'upper_probability' in test_info:
        upper_probability = test_info['upper_probability']
        call_up(filename, query, asp, weights, external_model_counter, upper_probability, no_command)
        if external_model_counter is not None:
          call_up(filename, query, asp, weights, None, upper_probability, no_command)
      if 'lower_probability_incons' in test_info:
        lower_probability_incons = test_info['lower_probability_incons']
        call_lp(filename, query, asp, weights, True, external_model_counter, lower_probability_incons, no_command)
        if external_model_counter is not None:
          call_lp(filename, query, asp, weights, True, None, lower_probability_incons, no_command)
  # # get the command from the test case
  # command = test_case['command']
  # # get the expected output from the test case
  # expected_output = test_case['expected_output']
  # # run the command and get the actual output
  # actual_output = d4_ASP.run_command(command)
  # # compare the actual output with the expected output
  # assert actual_output == expected_output, f"Test case failed: {test_case['name']}. Expected: {expected_output}, Actual: {actual_output}"
print(f"Total failed tests: {failure_count}")