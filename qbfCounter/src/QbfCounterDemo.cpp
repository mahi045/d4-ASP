/*
 * d4
 * Copyright (C) 2020  Univ. Artois & CNRS
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU Lesser General Public License
 * along with this library; if not, write to the Free Software Foundation,
 * Inc., 51 Franklin Street, Fifth Floor, Boston, MA  02110-1301 USA
 */

#include "QbfCounterDemo.hpp"

#include <signal.h>

#include <cassert>

#include "ParseOption.hpp"
#include "src/configurations/ConfigurationQbfCounter.hpp"
#include "src/methods/MethodManager.hpp"
#include "src/methods/QbfCounter.hpp"
#include "src/options/methods/OptionQbfCounter.hpp"

#include <boost/multiprecision/cpp_int.hpp>
#include <boost/multiprecision/gmp.hpp>
namespace mpz = boost::multiprecision;
extern d4::MethodManager *methodRun;

using namespace d4;

/**
 * @brief couterDemo implementation.
 */
void qbfCounterDemo(const po::variables_map &vm, ProblemManagerQbf *problem) {
  // get the configuration.
  ConfigurationQbfCounter config;

  config.methodName = d4::MethodNameManager::getMethodName("qbf-counter");

  config.inputName = vm["input"].as<std::string>();
  //std::cout << vm["input-type"].as<std::string>() << std::endl;
  if (vm["input-type"].as<std::string>() == "wqbf")
    config.problemInputType = WQBF;
  else if (vm["input-type"].as<std::string>() == "pwqbf")
    config.problemInputType = PWQBF;
  else if (vm["input-type"].as<std::string>() == "pqbf")
    config.problemInputType = PQBF;
  else
    config.problemInputType = QBF;

  config.cache = parseCacheConfiguration(vm);
  config.branchingHeuristic = parseBranchingHeuristicConfiguration(vm);
  config.partitioningHeuristic = parsePartitioningHeuristicConfiguration(vm);

  config.solver.solverName =
      d4::SolverNameManager::getSolverName(vm["solver"].as<std::string>());

  config.spec.specUpdateType = d4::SpecUpdateManager::getSpecUpdate(
      vm["occurrence-manager"].as<std::string>());

  MethodManager::displayInfoVariables(problem, std::cout);

  // init the options.
  OptionQbfCounter options(config);

  options.optionProblemInputType = config.problemInputType;

  // construct and call the counter regarding if it is MC or WMC.
  std::string outFormat = vm["output-format"].as<std::string>();
  
  if (config.problemInputType == WQBF){
    QbfCounter *counter = new QbfCounter(options, problem, std::cout);
    methodRun = counter;
    double result = counter->runW();
    std::cout << "s " << result << "\n";
    methodRun = nullptr;
    delete counter;
  }
  else
    if (config.problemInputType == PQBF){
      std::cout<<"c projection mode "<<std::endl;
      QbfCounter *counter = new QbfCounter(options, problem, std::cout);
      std::cout<<"c projection mode counter created "<<std::endl;
    methodRun = counter;
    mpz::mpz_int result = counter->runP();
    std::cout << "s " << result << "\n";
    methodRun = nullptr;
    delete counter;
  }
  else {
    QbfCounter *counter = new QbfCounter(options, problem, std::cout);
    methodRun = counter;
    mpz::mpz_int result = counter->run();
    std::cout << "s " << result << '\n';
    methodRun = nullptr;
    delete counter;
  }
}  // counterDemo