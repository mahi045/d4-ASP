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
#pragma once

#include <gmpxx.h>

#include <ctime>
#include <iomanip>
#include <iostream>

#include "Counter.hpp"
#include "DataBranch.hpp"
#include "MethodManager.hpp"
#include "src/caching/CacheManager.hpp"
#include "src/caching/CachedBucket.hpp"
#include "src/caching/TmpEntry.hpp"
#include "src/heuristics/BranchingHeuristic.hpp"
#include "src/heuristics/partitioning/PartitioningHeuristic.hpp"
#include "src/options/cache/OptionCacheManager.hpp"
#include "src/options/methods/OptionQbfCounter.hpp"
#include "src/options/solvers/OptionSolver.hpp"
#include "src/preprocs/PreprocManager.hpp"
#include "src/problem/ProblemManager.hpp"
#include "src/problem/ProblemTypes.hpp"
#include "src/problem/qbf/ProblemManagerQbf.hpp"
#include "src/solvers/WrapperSolver.hpp"
#include "src/specs/SpecManager.hpp"
#include "src/utils/MemoryStat.hpp"
#include <unordered_set>

extern "C" {

#include "3rdParty/caqe_wrapper/caqe_wrapper.h"
#include "3rdParty/depqbf/qdpll.h"

}


#define NB_SEP_QBF_MC 92
#define MASK_SHOWRUN_MC ((2 << 13) - 1)
#define WIDTH_PRINT_COLUMN_MC 12
#define MASK_HEADER 1048575

#include "CountingOperation.hpp"
#include "DecisionDNNFOperation.hpp"
#include "OperationManager.hpp"

namespace d4 {
template <class T>
class Counter;

class QbfCounter : public MethodManager {
 private:
  bool optDomConst;
  bool optReversePolarity;

  unsigned m_nbCallCall;
  unsigned m_nqbfCall;
  unsigned sat_qbfCall;
  double qbf_time;
  unsigned unsat_qbfCall;
  unsigned m_nbSplit;
  unsigned m_nbDecisionNode;
  unsigned m_optCached;
  unsigned m_stampIdx;
  unsigned m_freqDecay;
  bool m_isProjectedMode;

  std::vector<unsigned> m_stampVar;
  std::vector<std::vector<Lit>> m_clauses;
  std::vector<bool> m_isDecisionVariable;
  std::vector<bool> m_currentPrioritySet;

  ProblemManagerQbf *m_problem;
  WrapperSolver *m_solver;
  SpecManager *m_specs;

  BranchingHeuristic *m_heuristic;
  TmpEntry<mpz::mpz_int> NULL_CACHE_ENTRY;
  CacheManager<mpz::mpz_int> *m_cache;

  TmpEntry<double> NULL_CACHE_ENTRY_W;
  CacheManager<double> *m_cache_w;

  std::ostream m_out;

  int m_levelQuantification, m_nbBlock;
  std::vector<std::vector<Var>> m_freeByLevel;
  std::vector<bool> m_isUniversalVar;
  std::vector<unsigned> m_varBlockLevel;
  std::vector<unsigned> m_unassignedUnivVarBlock;
  std::vector<Block> m_qblocks;

 public:
  /**
     Constructor.

     @param[in] vm, the list of options.
   */
  QbfCounter(const OptionQbfCounter &options, ProblemManagerQbf *initProblem,
             std::ostream &out)
      : m_problem(initProblem), m_out(nullptr) {
    // init the output stream
    m_out.copyfmt(out);
    m_out.clear(out.rdstate());
    m_out.basic_ios<char>::rdbuf(out.rdbuf());
    m_out.setstate(out.rdstate());

    m_out << "c [QBF COUNTER]" << options << "\n";

    // we create and init the SAT solver.
    m_solver = WrapperSolver::makeWrapperSolver(options.optionSolver, m_out);
    m_solver->initSolver(*m_problem);
    m_solver->setNeedModel(true);

    // we initialize the object that will give info about the problem.
    m_specs = SpecManager::makeSpecManager(options.optionSpecManager,
                                           *m_problem, m_out);

    // we initialize the object used to compute score and partition.
    m_heuristic = BranchingHeuristic::makeBranchingHeuristic(
        options.optionBranchingHeuristic, m_specs, m_solver, m_out);
    // init the cache manager.
    if (options.optionProblemInputType==QBF || options.optionProblemInputType==PQBF)
        m_cache = CacheManager<mpz::mpz_int>::makeCacheManager(
            options.optionCacheManager, m_problem->getNbVar(), m_specs, m_out);
    else    m_cache_w = CacheManager<double>::makeCacheManager(
            options.optionCacheManager, m_problem->getNbVar(), m_specs, m_out);

    std::cout << "c [QBF COUNTER] Problem type: "
              << options.optionProblemInputType << "\n";
        

    // init the clock time.
    initTimer();

    m_optCached = options.optionCacheManager.isActivated;
    m_nbDecisionNode = m_nbSplit = m_nbCallCall = 0;
    m_stampIdx = 0;
    m_stampVar.resize(m_specs->getNbVariable() + 1, 0);

    m_currentPrioritySet.resize(m_specs->getNbVariable() + 1, true);
    m_isDecisionVariable.resize(m_specs->getNbVariable() + 1, true);
    //std::cout << "c before qblock" << "\n";
    m_qblocks = initProblem->getQBlocks();
    //std::cout << "c qblocks size: " << m_qblocks.size() << "\n";
    m_freeByLevel.resize(m_qblocks.size());
    m_nbBlock = m_qblocks.size();
    if (m_qblocks[1].variables.size()==0)
    // no loop vars
    {
      m_nbBlock=1;
      m_qblocks.resize(1);
    }
    m_out << "c [QBF COUNTER] Number of blocks: " << m_nbBlock << '\n';
    m_isUniversalVar.resize(m_specs->getNbVariable() + 1, false);
    m_varBlockLevel.resize(m_specs->getNbVariable() + 1, 0);
    m_unassignedUnivVarBlock.resize(m_qblocks.size(), 0);

    for (unsigned i = 0; i < m_qblocks.size(); i++) {
      for (auto &v : m_qblocks[i].variables) {
        m_isUniversalVar[v] = m_qblocks[i].isUniversal;
        m_varBlockLevel[v] = i;
      }

      if (m_qblocks[i].isUniversal)
        m_unassignedUnivVarBlock[i] = m_qblocks[i].variables.size();
    }

    m_out << "c\n";
  }  // constructor

  /**
     Destructor.
   */
  ~QbfCounter() {
    delete m_problem;
    delete m_solver;
    delete m_specs;
    delete m_heuristic;
    delete m_cache;
  }  // destructor

 private:
  /**
   * Print out information about the solving process.
   *
   * @param[in] out, the stream we use to print out information.
   */
  inline void showInter(std::ostream &out) {
    out << "c " << std::fixed << std::setprecision(2) << "|"
        << std::setw(WIDTH_PRINT_COLUMN_MC) << getTimer() << "|"
        << std::setw(WIDTH_PRINT_COLUMN_MC) << m_cache->getNbPositiveHit()
        << "|" << std::setw(WIDTH_PRINT_COLUMN_MC)
        << m_cache->getNbNegativeHit() << "|"
        << std::setw(WIDTH_PRINT_COLUMN_MC) << m_cache->usedMemory() << "|"
        << std::setw(WIDTH_PRINT_COLUMN_MC) << m_nbSplit << "|"
        << std::setw(WIDTH_PRINT_COLUMN_MC) << MemoryStat::memUsedPeak() << "|"
        << std::setw(WIDTH_PRINT_COLUMN_MC) << m_nbDecisionNode << "|\n";
  }  // showInter

  /**
     Print out a line of dashes.

     @param[in] out, the stream we use to print out information.
   */
  inline void separator(std::ostream &out) {
    out << "c ";
    for (int i = 0; i < NB_SEP_QBF_MC; i++) out << "-";
    out << "\n";
  }  // separator

  /**
     Print out the header information.

     @param[in] out, the stream we use to print out information.
  */
  inline void showHeader(std::ostream &out) {
    separator(out);
    out << "c "
        << "|" << std::setw(WIDTH_PRINT_COLUMN_MC) << "time"
        << "|" << std::setw(WIDTH_PRINT_COLUMN_MC) << "#posHit"
        << "|" << std::setw(WIDTH_PRINT_COLUMN_MC) << "#negHit"
        << "|" << std::setw(WIDTH_PRINT_COLUMN_MC) << "memory"
        << "|" << std::setw(WIDTH_PRINT_COLUMN_MC) << "#split"
        << "|" << std::setw(WIDTH_PRINT_COLUMN_MC) << "mem(MB)"
        << "|" << std::setw(WIDTH_PRINT_COLUMN_MC) << "#dec. Node"
        << "|\n";
    separator(out);
  }  // showHeader

  /**
     Print out information when it is requiered.

     @param[in] out, the stream we use to print out information.
   */
  inline void showRun(std::ostream &out) {
    if (!(m_nbCallCall & (MASK_HEADER))) showHeader(out);
    if (m_nbCallCall && !(m_nbCallCall & MASK_SHOWRUN_MC)) showInter(out);
  }  // showRun

  /**
     Print out the final stat.

     @param[in] out, the stream we use to print out information.
   */
  inline void printFinalStats(std::ostream &out) {
    separator(out);
    out << "c\n";
    out << "c \033[1m\033[31mStatistics \033[0m\n";
    out << "c \033[33mCompilation Information\033[0m\n";
    out << "c Number of recursive call: " << m_nbCallCall << "\n";
    out << "c Number of QBF solver call: " << m_nqbfCall << "\n";
    out << "c Number of SAT QBF call: " << sat_qbfCall << "\n";
    out << "c Number of UNSAT QBF call: " << unsat_qbfCall << "\n";
    out << "c QBF solving time: " << qbf_time / 1000.0 << "\n";
    out << "c Number of split formula: " << m_nbSplit << "\n";
    out << "c Number of decision: " << m_nbDecisionNode << "\n";
    out << "c\n";
    m_cache->printCacheInformation(out);
    out << "c Final time: " << getTimer() << "\n";
    out << "c\n";
  }  // printFinalStat

  /**
     Initialize the assumption in order to compute compiled formula under this
     one.

     @param[in] assums, the assumption
  */
  inline void initAssumption(std::vector<Lit> &assums) {
    m_solver->restart();
    m_solver->popAssumption(m_solver->getAssumption().size());
    m_solver->setAssumption(assums);
  }  // initAssumption

  /**
     Decide if the cache is realized or not.
   */
  bool cacheIsActivated(std::vector<Var> &connected) {
    if (!m_optCached) return false;
    return m_cache->isActivated(connected.size());
  }  // cacheIsActivated

  /**
     Decide if the cache is realized or not.
   */
  bool cacheIsActivatedW(std::vector<Var> &connected) {
    if (!m_optCached) return false;
    return m_cache_w->isActivated(connected.size());
  }  // cacheIsActivated
  /**
   * @brief Get the variables at the lowest possible level.
   *
   * @param[in] vars is the set of variables under consideration.
   * @param[out] candidate is the set of variables with the smaller index in the
   * quantification block.
   */
  void getLowestLevelVariables(std::vector<Var> &vars,
                               std::vector<Var> &candidate) {
    assert(vars.size());
    candidate = {};
    for (auto &v : vars)
    {
     // std::cout<< "v "<<v<<" "<<m_varBlockLevel[v]<<std::endl;
      if (m_varBlockLevel[v] == 0)
        candidate.push_back(v);
    }
    // assert(candidate.size());
  }  // getLowestLevelVariables

void getLowestLevelVariablesW(std::vector<Var> &vars,
                               std::vector<Var> &candidate) {
    assert(vars.size());
    candidate = {};
    for (auto &v : vars)
      if (m_problem->getProjectedVars()[v])
        candidate.push_back(v);
    //assert(candidate.size());
  }  // getLowestLevelVariables

  /**
   * @brief Get the level of the variable with the lowest quantification block.
   *
   * @param[in] vars is the set of variables under consideration.
   * @return the lowest level.
   */
  int getLowestLevel(std::vector<Var> &vars) {
    int level = -1;
    for (auto &v : vars)
      if (!m_specs->varIsAssigned(v) && level > m_varBlockLevel[v])
        level = m_varBlockLevel[v];
    return level;
  }  // getLowestLevel

  bool checkEmptyIntersection(std::vector<Var> &vars, std::vector<Lit> &units) 
  {
    //  print_assignment();
     bool emptyIntersection=true;
     for (auto &v: vars)
     {
       //   std::cout << v<<" " <<m_varBlockLevel[v]<<std::endl;
       if (m_varBlockLevel[v]==0)
       {
          bool unit=false;
          // for (auto &l : units)
          //   if (l.var()==v)
          //   {
          //  //   std::cout <<"lit "<<l<<" is unit for var "<<v<<std::endl;
          //      unit=true;
          //      break;
          //   }
          emptyIntersection &= m_specs->varIsAssigned(v);
          // emptyIntersection&=(unit|| m_solver->isInAssumption(v));
          //std::cout<<"cei var "<<v<<" block level "<<m_varBlockLevel[v]<<" assigned "<<unit<< " ei " << emptyIntersection<<std::endl;  
       }
      }

    //  for (auto &l : units)
    //  {
    //   std::cout<<"c unit literal "<<l<<" block level "<<m_varBlockLevel[l.var()]<<std::endl;  
    //   emptyIntersection &=m_varBlockLevel[l.var()]==2;
    //  }
    return emptyIntersection;
  }
  bool checkEmptyIntersectionW(std::vector<Var> &vars, std::vector<Lit> &units) 
  {
     bool emptyIntersection=true;
     for (auto &v: vars)
       if (m_varBlockLevel[v]==0 && m_problem->getProjectedVars()[v])
       {
          bool unit=false;
          // for (auto &l : units)
          //   if (l.var()==v)
          //   {
          //     //std::cout <<"lit "<<l<<" is unit for var "<<v<<std::endl;
          //      unit=true;
          //      break;
          //   }
          // Mahi: simply check whether the variable is assigned or not
          emptyIntersection &= m_specs->varIsAssigned(v);
          // emptyIntersection&=(unit|| m_solver->isInAssumption(v));
          //std::cout<<"cei var "<<v<<" block level "<<m_varBlockLevel[v]<<" assigned "<<unit<< " ei " << emptyIntersection<<std::endl;  
       }

    //  for (auto &l : units)
    //  {
    //   std::cout<<"c unit literal "<<l<<" block level "<<m_varBlockLevel[l.var()]<<std::endl;  
    //   emptyIntersection &=m_varBlockLevel[l.var()]==2;
    //  }
    return emptyIntersection;
  }
  bool allProgramVarsAssigned(std::vector<Var> &vars, std::vector<Lit> &unitsLit)
  {
     bool allAssigned=true;
     for (auto &v : vars)
       if (m_varBlockLevel[v]==0)
      {
          bool unit=false;
          // for (auto &l : unitsLit)
          //   if (l.var()==v)
          //   {
          //      unit=true;
          //      break;
          //   }
          unit = m_specs->varIsAssigned(v);
          allAssigned&=unit;
     }
     return allAssigned;
  }
  void print_assignment()
  {
    for (unsigned i = 0; i < m_nbBlock; i++) {
      for (auto &v : m_qblocks[i].variables) {
        std::cout << "c level: " << i << " var: " << v << " " << m_specs->varIsAssigned(v) << std::endl;
      }
    }
  }
  bool clauseSat(std::vector<Lit> &clause, std::vector<Var> &setOfVar, std::vector<Lit> &unitsLit)
  {
    std::cout<<"c checking clause ";
     for (auto &l : clause)
     {
       for (auto &lu : unitsLit)
         if (l==lu)
          {
              std::cout<<" is sat by unit "<<lu<<std::endl;
           return true;
          }
          bool found=false;
        for (auto &v : setOfVar)
          if (l.var() == v)
            found=true;
        if (!found)
        {
          std::cout<<" is sat by var "<<l.var()<<std::endl;
          return true;
        }
    }
    return false;
  }
  std::vector<Lit> simplify(std::vector<Lit> &clause, std::vector<Lit> &unitsLit) {
    std::vector<Lit> result=clause;
    // for (auto &l : clause) {
    //   bool unit=false;
    //   for (auto &lu : unitsLit)
    //     if (l==lu)
    //        return {};
    //     else if (l==~lu)
    //     {
    //        unit=true;
    //        break;
    //     }
    //   if (!unit)
    //     result.push_back(l);
    // }
    return result;
  }
  bool isVarAssigned(std::vector<Lit> &unitsLit, Var v)
  {
    if (m_solver->isInAssumption(v)) 
      return true;
    bool unit = false;
    for (auto &l : unitsLit)
      if (l.var() == v)
      {
        unit = true;
        break;
      }
    return unit;
  }

  bool QBF_SAT(std::vector<Var> &setOfVar, std::vector<Lit> &unitsLit) {
    // ProblemManagerQbf* simplifiedProblem= (ProblemManagerQbf*)m_problem->getConditionedFormula(unitsLit);
    // QDPLL *qdpll = qdpll_create();
    // bool debug = false;
    // print_assignment();
   // std::ofstream outfile("debug_qbf.cnf");
    std::stringstream sq;
    int nvar = m_specs->getNbVariable();
    // it is a sanity check
    // std::cout << "Component: " << std::endl;
    // for (auto &v: setOfVar) {
    //   std::cout << v << " " << " is assigned? " << m_specs->varIsAssigned(v) << " ";
    // }
    // std::cout << std::endl;
    // add variables for the 2nd level (universal)
    std::unordered_set<Var> component(setOfVar.begin(), setOfVar.end());
    if (allProgramVarsAssigned(setOfVar, unitsLit))
    {
   //   std::cout<<"c all program vars assigned "<<std::endl;
      
      sq << "a ";
      for (auto &v : m_qblocks[1].variables) {
        // the level =1 variables are universal
        // std::cout<<"c var "<<v<<" block level "<<m_varBlockLevel[v]<<std::endl;
        // if (m_varBlockLevel[v] == 1) {
          assert(!m_specs->varIsAssigned(v));
          sq << v << " ";
      }
      sq << "0\n";
          // qdpll_new_scope_at_nesting (qdpll, QDPLL_QTYPE_EXISTS, 2);
      // if (debug)
      sq << "e ";
      for (auto &v : setOfVar) {
        if (m_varBlockLevel[v] == 2 && (component.find(v) != component.end() && !m_specs->varIsAssigned(v))) 
        {
          // qdpll_add(qdpll, v);
          // if (debug)
          sq << v << " ";
        }
      }
      // qdpll_add (qdpll, 0);
      // if (debug)
      sq << "0\n";
    }
    else 
    {
      std::vector<Var> candidate_var;
      candidate_var.clear();
      unsigned level = 1;
      for (auto &v : setOfVar)
      {
        if (m_varBlockLevel[v] == 0 && (component.find(v) != component.end() && !m_specs->varIsAssigned(v))) {
          candidate_var.push_back(v);
        }
      }
      if (!candidate_var.empty()) {
        // if (debug)
          sq << "e ";
      // std::cout<<"c some program vars unassigned "<<std::endl;
            // qdpll_new_scope_at_nesting (qdpll, QDPLL_QTYPE_EXISTS, level);
        level += 1;
        for (auto &v : candidate_var) {
            // for (auto &l : unitsLit)
            //   if (l.var()==v)
            //   {
            //      unit=true;
            //      break;
            //   }
        //std::cout<<"c var "<<v<<" block level "<<m_varBlockLevel[v]<<std::endl;
          // if (m_varBlockLevel[v] == 0 && (component.find(v) != component.end() && !m_specs->varIsAssigned(v)) ) {          
            // qdpll_add(qdpll, v);
        //std::cout<<"c var "<<v<<std::endl;
            // if (debug)
              sq << v << " ";
          // }
        }
        // qdpll_add (qdpll, 0);
        // if (debug)
          sq << "0\n";
      }
      // if (debug)
        sq << "a ";
      // qdpll_new_scope_at_nesting (qdpll, QDPLL_QTYPE_FORALL, level);
      level += 1;
      for (auto &v : m_qblocks[1].variables) {
        // Mahi: level 1 atoms are universal
        // std::cout<<"c var "<<v<<" block level "<<m_varBlockLevel[v]<<std::endl;
        // if (m_varBlockLevel[v] == 1)
        // {
          // qdpll_add(qdpll, v);
          // if (debug)
            sq << v << " ";
        // }
      }
      // qdpll_add (qdpll, 0);
      // if (debug)
        sq << "0\n";
      
      // for (int v=1; v<=simplifiedProblem->getNbVar(); v++) {
      //   if (m_varBlockLevel[v] == 2)
      //   {
      //     qdpll_add(qdpll, v);
      //     sq << v << " ";
      //   }
      // }
          candidate_var.clear();
          // candidate_var.resize(0);
          for (auto &v : setOfVar) {
            if (m_varBlockLevel[v] == 2 && (component.find(v) != component.end() && !m_specs->varIsAssigned(v))) {
              candidate_var.push_back(v);
              // qdpll_add(qdpll, v);
              // sq << v << " ";
            }
          }
          if (!candidate_var.empty()) {
            // if (debug)
              sq << "e ";
            // qdpll_new_scope_at_nesting (qdpll, QDPLL_QTYPE_EXISTS, level);
            for (auto &v : candidate_var) {
                // qdpll_add(qdpll, v);
                // if (debug)
                sq << v << " ";
            }
            // qdpll_add (qdpll, 0);
            // if (debug)
            sq << "0\n";
          }
    }

    std::stringstream sc;
    int c=0;
    // add clauses
    std::vector<unsigned> idxCls;
    idxCls.resize(0);
    idxCls.clear();
    m_specs->getCurrentClauses(idxCls, setOfVar); // it will return all clauses in the current component
    for (auto &idx: idxCls) {
      auto cl = m_specs->getClause(idx);
      bool empty = true;
      for (auto &l : cl) {
        if (component.find(l.var()) != component.end() && !m_specs->varIsAssigned(l.var())) {
          // if (debug)
            sc<< (l.sign() ? -(int)l.var() : (int)l.var()) << " ";
          // qdpll_add(
          //     qdpll, l.sign() ? -(int)l.var() : (int)l.var());
          empty = false;
        }
      }
      if (!empty) {
        // qdpll_add (qdpll, 0);
        // if (debug)
          sc << "0\n";
          c++; // count the number of clauses added to the QBF solver
      }
    }
    // the following loop add the simplified program
    // for (auto &clause : simplifiedProblem->getClauses()) {
    //   std::vector<Lit> cl=simplify(clause, unitsLit);
    //   if (cl.size() == 0) continue;
    //   for (auto &l : cl) {
    //     //std::cout<<l<<" ";
    //     // bool unit=false;
    //     //   for (auto &lu : unitsLit)
    //     //     if (l==lu)
    //     //     {
    //     //        unit=true;
    //     //        break;
    //     //     }
    //     //     else if (l==~lu)
    //     //     {
    //     //        continue
    //     //     }
    //     // if (!unit)
    //       sc<< (l.sign() ? -(int)l.var() : (int)l.var()) << " ";
    //     qdpll_add(
    //         qdpll, l.sign() ? -(int)l.var() : (int)l.var());
    //   }
    //   //std::cout<<std::endl;
    //   c++;

    //  qdpll_add (qdpll, 0);
    //   sc << "0\n";
    // }
    // Mahi: from my understanding, there is no need add the assumptions and unit propagations
    // assumptions added here
    //   std::vector<Lit> assum=m_solver->getAssumption();
  //   //std::cout<<"c adding assumptions "<<assum.size()<<std::endl;
  //   for(int i=0; i<assum.size(); i++ )
  //     {
  //       c++;
  //       Lit l=assum[i];
  //  // std::cout<<"c adding assumption "<<l<<std::endl;
  //       sc<< (l.sign() ? -(int)l.var() : (int)l.var()) << " 0\n";
  //     qdpll_add(
  //           qdpll, l.sign() ? -(int)l.var() : (int)l.var());
  //           qdpll_add (qdpll, 0);
  //     }

  //   //std::cout<<"c adding units "<< unitsLit.size()<<std::endl;
  //   for(int i=0; i<unitsLit.size(); i++ )
  //     {
  //       c++;
  //       Lit l=unitsLit[i];
  //   //std::cout<<"c adding unit literal "<<l<<std::endl;
  //       sc<< (l.sign() ? -(int)l.var() : (int)l.var()) << " 0\n";
  //     qdpll_add(
  //           qdpll, l.sign() ? -(int)l.var() : (int)l.var());
  //           qdpll_add (qdpll, 0);
  //     }
    // assumptions + unit prop: end
    // solve
    std::ostringstream qdimacs;
    qdimacs << "p cnf " << nvar << " " << c << "\n" << sq.str() << sc.str();
    std::string qdimacs_string = qdimacs.str();

    auto qbf_start = std::chrono::steady_clock::now();
    // QDPLLResult res = qdpll_sat(qdpll);
    int result = caqe_solve_qdimacs(qdimacs_string.c_str());
    // clear memory
    qdimacs_string.clear();
    qdimacs_string.shrink_to_fit();
    std::ostringstream().swap(qdimacs);
    std::stringstream().swap(sc);
    std::stringstream().swap(sq);

    auto qbf_end = std::chrono::steady_clock::now();
    qbf_time += std::chrono::duration_cast<std::chrono::milliseconds>(qbf_end - qbf_start).count();
    // qdpll_delete(qdpll);
    //outfile << "p cnf " << simplifiedProblem->getNbVar() << " "
    //  << c << "\n"<< sq.str();
    //for (auto &v : setOfVar)
      //if (m_problem->getProjectedVars()[v])
       // outfile << "c p weight " << v << " "<< m_problem->getWeightLit(Lit::makeLitTrue(v)) << " 0\n";
    //outfile << sc.str();
    //outfile.close();
    //std::stringstream input;
    //std::cin >> input.rdbuf();
    return result == CAQE_RESULT_SAT;
  }  // QBF_SAT
  /**
   * Call the CNF formula into a FBDD.
   *
   * @param[in] setOfVar, the current set of considered variables
   * @param[in] out, the stream we use to print out information.
   *
   * \return an element of type U that sums up the given CNF sub-formula
   * using a DPLL style algorithm with an operation manager.
   */
  mpz::mpz_int compute_(std::vector<Var> &setOfVar, std::ostream &out) {
    //showRun(out);
    m_nbCallCall++;
    if (!m_solver->solve(setOfVar))
    {
      //out<<"c compute_ UNSAT returned 0 "<<std::endl;
      return 0;
    }

    // for (auto &v : setOfVar)
    //   std::cout << "c var " << v << " block level "
    //             << m_varBlockLevel[v] << std::endl;
    std::vector<Lit> unitsLit;
    m_solver->whichAreUnits(setOfVar, unitsLit);  // collect unit literals

    // the universal part cannot propagate unit literals (UNSAT).
    for (auto &l : unitsLit)
      if (!m_solver->isInAssumption(l.var()) && m_isUniversalVar[l.var()])
        return 0;

    m_specs->preUpdate(unitsLit);

    // look if we have to update the quantification block level.

// call sat if Var(\phi')\cap Var(P) = \emptyset
    if (checkEmptyIntersection(setOfVar,unitsLit))
    {
     //std::cout<<"c QBF_SAT called "<<std::endl;
      m_nqbfCall+=1;
      // auto qbf_start = std::chrono::steady_clock::now();
      if (QBF_SAT(setOfVar, unitsLit))
      {
        //std::cout<<"c QBF is SAT "<<std::endl;
        m_specs->postUpdate(unitsLit);
        sat_qbfCall += 1;
        // auto qbf_end = std::chrono::steady_clock::now();
        // qbf_time += std::chrono::duration_cast<std::chrono::seconds>(qbf_end - qbf_start).count();
        //std::cout<< std::to_string(2^m_freeByLevel[0].size()) << std::endl;
        return 1;
      }
      else {
        //std::cout<<"c QBF is UNSAT "<<std::endl;
        m_specs->postUpdate(unitsLit);
        unsat_qbfCall += 1;
        // auto qbf_end = std::chrono::steady_clock::now();
        // qbf_time += std::chrono::duration_cast<std::chrono::seconds>(qbf_end - qbf_start).count();
        //std::cout<< std::to_string(2^m_freeByLevel[0].size()) << std::endl;
        return 0;
      }
      
    }

    int level = getLowestLevel(setOfVar);
    if (level == -1) {
      m_specs->postUpdate(unitsLit);
      return 1;  // all the variables are assigned
    } 


    // compute the connected composant
    std::vector<std::vector<Var>> varConnected;
    std::vector<Var> freeVariable;
    int nbComponent = m_specs->computeConnectedComponent(varConnected, setOfVar,
                                                         freeVariable);
   //out<< "nbComponent "<< nbComponent<<std::endl;
    // catch the free variables.
    mpz::mpz_int scaleExist = 1;
//    unsigned count[m_nbBlock] = {0};
    for (auto &v : freeVariable) 
      if (m_varBlockLevel[v] == 0) 
          scaleExist *= 2;
    //   } else if (!m_isUniversalVar[v])
    //     count[m_varBlockLevel[v]]++;
    // }

    // // compute the scaling factor on the free existential variables.
    // unsigned sumUniv = 0;
    // for (unsigned i = level; i < m_nbBlock; i++) {
    //   if (m_qblocks[i].isUniversal)
    //     sumUniv += m_unassignedUnivVarBlock[i];
    //   else {
    //     if (!count[i]) continue;

    //     mpz::mpz_int nbLocalModel = 1;
    //     for (unsigned j = 0; j < count[i]; j++) nbLocalModel *= 2;
    //    //for (unsigned j = 0; j < sumUniv; j++) nbLocalModel *= nbLocalModel;

    //     scaleExist *= nbLocalModel;
    //   }
    // }

    // consider each connected component.
    mpz::mpz_int result = 1;
    if (nbComponent) {
      mpz::mpz_int tmpCount;
      m_nbSplit += (nbComponent > 1) ? nbComponent : 0;
      for (int cp = 0; cp < nbComponent && result != 0; cp++) {
        std::vector<Var> &connected = varConnected[cp];

        bool cacheActivated = cacheIsActivated(connected);
        TmpEntry<mpz::mpz_int> cb = cacheActivated
                                        ? m_cache->searchInCache(connected)
                                        : NULL_CACHE_ENTRY;
        if (cacheActivated && cb.defined)
          tmpCount = cb.getValue();
        else {
          // recursive call
          tmpCount = computeDecisionNode(connected, out);
          if (cacheActivated) m_cache->addInCache(cb, tmpCount);
        }
/*
        // adjust the count with the universal that move to other component.
        if (m_qblocks[m_levelQuantification].isUniversal) {
          for (unsigned i = 0; i < nbComponent; i++)
            if (i != cp) {
              for (auto &v : varConnected[i])
                if (m_varBlockLevel[v] == m_levelQuantification)
                  tmpCount *= tmpCount;
            }
        }
*/
        result *= tmpCount;
      }
    }  // else we have a tautology


    m_specs->postUpdate(unitsLit);

    // update the count regarding the free variables.
    //for (unsigned i = 0; i < nbFreeUniv; i++) result *= result;

    
    return result * scaleExist;
  }  // compute_

double computeW_(std::vector<Var> &setOfVar, std::ostream &out) {
    //showRun(out);
    //out << "c computeW_ called "<<std::endl;
    // for (auto &v : setOfVar)
    //   out << "c var " << v << " block level "
    //             << m_varBlockLevel[v] << std::endl;
    m_nbCallCall++;
    if (!m_solver->solve(setOfVar)) 
    { //out << "c computeW_ UNSAT returned 0 "<<std::endl;
      return 0;
    }

    // if (m_nbBlock==1)
    // // projected model counting of Comp(P)
    //    pass
    // for (auto &v : setOfVar)
    //   std::cout << "c var " << v << " block level "
    //             << m_varBlockLevel[v] << std::endl;
    std::vector<Lit> unitsLit;
    m_solver->whichAreUnits(setOfVar, unitsLit);  // collect unit literals
    //out << "c units literals "<<std::endl;
    // for (auto &v : setOfVar)
    //   out << "c var " << v << " block level "
    //             << m_varBlockLevel[v] << std::endl;
    // for (auto &l : unitsLit)
    //   out << "c unit literal "<<l<<" block level "<<m_varBlockLevel[l.var()]<<std::endl;
    double scaleWeight=1.0;
    for (auto &l : unitsLit)
    {
       if (m_problem->getProjectedVars()[l.var()])
       {
          scaleWeight*=m_problem->getWeightLit(l).convert_to<double>();
         // out<<"c unit literal "<<l<<" weight "<<m_problem->getWeightLit(l).convert_to<double>()<<" scaleWeight "<<scaleWeight<<std::endl;
       }
    }
    // the universal part cannot propagate unit literals (UNSAT).
    for (auto &l : unitsLit)
      if (!m_solver->isInAssumption(l.var()) && m_isUniversalVar[l.var()])
        return 0;

    m_specs->preUpdate(unitsLit);
// call sat if Var(\phi')\cap Var(P) = \emptyset
    if (checkEmptyIntersectionW(setOfVar,unitsLit))
    {
      //std::cout<<"c QBF_SAT called "<<std::endl;
      m_nqbfCall+=1;
      if (QBF_SAT(setOfVar, unitsLit))
      {
        //std::cout<<"c QBF is SAT "<<std::endl;
        m_specs->postUpdate(unitsLit);
        sat_qbfCall += 1;
        return scaleWeight;
      }
      else 
      {
        m_specs->postUpdate(unitsLit);
        unsat_qbfCall += 1;
        return 0.0;
      }
    }

    // m_specs->preUpdate(unitsLit);

    // look if we have to update the quantification block level.
    int level = getLowestLevel(setOfVar);
    if (level == -1) {
      m_specs->postUpdate(unitsLit);
      //out << "c computeW_ all vars assigned returned 1.0 "<<std::endl;
      return scaleWeight;  // all the variables are assigned
    }
    double result = 1;

    // compute the connected composant
    std::vector<std::vector<Var>> varConnected;
    std::vector<Var> freeVariable;
    int nbComponent = m_specs->computeConnectedComponent(varConnected, setOfVar,
                                                         freeVariable);
    // catch the free variables.
    double scaleExist = 1;                                                      
/*                                                         
    // catch the free variables.
    mpz::mpz_int scaleExist = 1;
    unsigned count[m_nbBlock] = {0};
    for (auto &v : freeVariable) {
      if (m_varBlockLevel[v] == 0) {
          scaleExist *= 2;
      } else if (!m_isUniversalVar[v])
        count[m_varBlockLevel[v]]++;
    }

    // compute the scaling factor on the free existential variables.
    unsigned sumUniv = 0;
    for (unsigned i = level; i < m_nbBlock; i++) {
      if (m_qblocks[i].isUniversal)
        sumUniv += m_unassignedUnivVarBlock[i];
      else {
        if (!count[i]) continue;

        mpz::mpz_int nbLocalModel = 1;
        for (unsigned j = 0; j < count[i]; j++) nbLocalModel *= 2;
       //for (unsigned j = 0; j < sumUniv; j++) nbLocalModel *= nbLocalModel;

        scaleExist *= nbLocalModel;
      }
    }
*/
    // consider each connected component.

    if (nbComponent) {
      double tmpCount;
      m_nbSplit += (nbComponent > 1) ? nbComponent : 0;
      for (int cp = 0; cp < nbComponent && result != 0; cp++) {
        std::vector<Var> &connected = varConnected[cp];

        bool cacheActivated = cacheIsActivatedW(connected);
        TmpEntry<double> cb = cacheActivated
                                        ? m_cache_w->searchInCache(connected)
                                        : NULL_CACHE_ENTRY_W;
        if (cacheActivated && cb.defined){
          tmpCount = (double) cb.getValue();
        //out<< "tmpCount cache"<<tmpCount<<std::endl;
      }
        else {
          // recursive call
          tmpCount = computeDecisionNodeW(connected, out);
        //out<< "tmpCount "<<tmpCount<<std::endl;
          if (cacheActivated) m_cache_w->addInCache(cb, tmpCount);
        }
/*
        // adjust the count with the universal that move to other component.
        if (m_qblocks[m_levelQuantification].isUniversal) {
          for (unsigned i = 0; i < nbComponent; i++)
            if (i != cp) {
              for (auto &v : varConnected[i])
                if (m_varBlockLevel[v] == m_levelQuantification)
                  tmpCount *= tmpCount;
            }
        }
*/

        result *= tmpCount;
      }
    }  // else we have a tautology


    m_specs->postUpdate(unitsLit);

    // update the count regarding the free variables.
    //for (unsigned i = 0; i < nbFreeUniv; i++) result *= result;

    return result * scaleExist *scaleWeight;
  }  // compute_

  mpz::mpz_int computeP_(std::vector<Var> &setOfVar, std::ostream &out) {
    //showRun(out);
    //out << "c computeW_ called "<<std::endl;
    // for (auto &v : setOfVar)
    //   out << "c var " << v << " block level "
    //             << m_varBlockLevel[v] << std::endl;
    out << "c computeP_ called "<<std::endl;
    m_nbCallCall++;
    if (!m_solver->solve(setOfVar)) 
    { //out << "c computeW_ UNSAT returned 0 "<<std::endl;
      return 0;
    }

    // if (m_nbBlock==1)
    // // projected model counting of Comp(P)
    //    pass
    // for (auto &v : setOfVar)
    //   std::cout << "c var " << v << " block level "
    //             << m_varBlockLevel[v] << std::endl;
    std::vector<Lit> unitsLit;
    m_solver->whichAreUnits(setOfVar, unitsLit);  // collect unit literals
    //out << "c units literals "<<std::endl;
    // for (auto &v : setOfVar)
    //   out << "c var " << v << " block level "
    //             << m_varBlockLevel[v] << std::endl;
    // for (auto &l : unitsLit)
    //   out << "c unit literal "<<l<<" block level "<<m_varBlockLevel[l.var()]<<std::endl;
//  mpz::mpz_int scaleWeight=1;
//     for (auto &l : unitsLit)
//     {
//        if (m_problem->getProjectedVars()[l.var()])
//        {
// //          scaleWeight*=m_problem->getWeightLit(l).convert_to<mpz::mpz_int>();
//           scaleWeight*=2;
//           out<<"c unit literal "<<l<<" weight "<<m_problem->getWeightLit(l).convert_to<mpz::mpz_int>()<<" scaleWeight "<<scaleWeight<<std::endl;
//        }
//     }
    // the universal part cannot propagate unit literals (UNSAT).
    for (auto &l : unitsLit)
      if (!m_solver->isInAssumption(l.var()) && m_isUniversalVar[l.var()])
        return 0;

    m_specs->preUpdate(unitsLit);
// call sat if Var(\phi')\cap Var(P) = \emptyset
    if (checkEmptyIntersectionW(setOfVar,unitsLit))
    {
      //std::cout<<"c QBF_SAT called "<<std::endl;
      m_nqbfCall+=1;
      if (QBF_SAT(setOfVar, unitsLit))
      {
        //std::cout<<"c QBF is SAT "<<std::endl;
        m_specs->postUpdate(unitsLit);
        sat_qbfCall += 1;
        return 1;
      }
      else 
      {
        m_specs->postUpdate(unitsLit);
        unsat_qbfCall += 1;
        return 0;
      }
    }

    // m_specs->preUpdate(unitsLit);

    // look if we have to update the quantification block level.
    int level = getLowestLevel(setOfVar);
    if (level == -1) {
      m_specs->postUpdate(unitsLit);
      //out << "c computeW_ all vars assigned returned 1.0 "<<std::endl;
      return 1;  // all the variables are assigned
    }
 

    // compute the connected composant
    std::vector<std::vector<Var>> varConnected;
    std::vector<Var> freeVariable;
    int nbComponent = m_specs->computeConnectedComponent(varConnected, setOfVar,
                                                         freeVariable);                                                    
                                                         
    // catch the free variables.
    mpz::mpz_int scaleExist = 1;
  //  unsigned count[m_nbBlock] = {0};
    for (auto &v : freeVariable) 
      if (m_varBlockLevel[v] == 0) 
          scaleExist *= 2;
      
    //    else if (!m_isUniversalVar[v])
    //     count[m_varBlockLevel[v]]++;
    // }

    // // compute the scaling factor on the free existential variables.
    // unsigned sumUniv = 0;
    // for (unsigned i = level; i < m_nbBlock; i++) {
    //   if (m_qblocks[i].isUniversal)
    //     sumUniv += m_unassignedUnivVarBlock[i];
    //   else {
    //     if (!count[i]) continue;

    //     mpz::mpz_int nbLocalModel = 1;
    //     for (unsigned j = 0; j < count[i]; j++) nbLocalModel *= 2;
    //    //for (unsigned j = 0; j < sumUniv; j++) nbLocalModel *= nbLocalModel;

    //     scaleExist *= nbLocalModel;
    //   }
    // }

    // consider each connected component.
    mpz::mpz_int result = 1;
    if (nbComponent) {
      mpz::mpz_int tmpCount;
      m_nbSplit += (nbComponent > 1) ? nbComponent : 0;
      for (int cp = 0; cp < nbComponent && result != 0; cp++) {
        std::vector<Var> &connected = varConnected[cp];

        bool cacheActivated = cacheIsActivated(connected);
        TmpEntry<mpz::mpz_int> cb = cacheActivated
                                        ? m_cache->searchInCache(connected)
                                        : NULL_CACHE_ENTRY;
        if (cacheActivated && cb.defined){
          tmpCount = (mpz::mpz_int) cb.getValue();
        //out<< "tmpCount cache"<<tmpCount<<std::endl;
      }
        else {
          // recursive call
          tmpCount = computeDecisionNodeP(connected, out);
        //out<< "tmpCount "<<tmpCount<<std::endl;
          if (cacheActivated) m_cache->addInCache(cb, tmpCount);
        }
/*
        // adjust the count with the universal that move to other component.
        if (m_qblocks[m_levelQuantification].isUniversal) {
          for (unsigned i = 0; i < nbComponent; i++)
            if (i != cp) {
              for (auto &v : varConnected[i])
                if (m_varBlockLevel[v] == m_levelQuantification)
                  tmpCount *= tmpCount;
            }
        }
*/

        result *= tmpCount;
      }
    }  // else we have a tautology


    m_specs->postUpdate(unitsLit);

    // update the count regarding the free variables.
    //for (unsigned i = 0; i < nbFreeUniv; i++) result *= result;

    return result * scaleExist;
  }    
  /**
   * This function select a variable and compile a decision node.
   *
   * @param[in] connected, the set of variable present in the current problem.
   * @param[in] out, the stream whare are printed out the logs.
   *
   * \return the compiled formula.
   */
  mpz::mpz_int computeDecisionNode(std::vector<Var> &connected,
                                   std::ostream &out) {
    std::vector<Var> candidateVar;
    getLowestLevelVariables(connected, candidateVar);
    if (candidateVar.size() == 0) {
      mpz::mpz_int cnt = compute_(connected, out);
      return cnt;
    }

    ListLit lits;
    m_heuristic->selectLitSet(candidateVar, m_currentPrioritySet, lits);
    assert(lits.size() == 1);

    Lit x = lits[0];
    m_nbDecisionNode++;

    // save the fact that an universal variable has been assigned
    if (m_isUniversalVar[x.var()])
      m_unassignedUnivVarBlock[m_varBlockLevel[x.var()]]--;

    // count on the formula when x is assigned true and false.
    m_solver->pushAssumption(x);
    mpz::mpz_int pos = compute_(connected, out), neg = 0;

    m_solver->popAssumption();
    if (!m_isUniversalVar[x.var()] || pos != 0) {
      m_solver->pushAssumption(~x);
      neg = compute_(connected, out);
      m_solver->popAssumption();
    }

    // unsave the fact that an universal variable has been assigned
    if (m_isUniversalVar[x.var()])
      m_unassignedUnivVarBlock[m_varBlockLevel[x.var()]]++;
    // std::cout << "Var " << x.var() << " " << pos << " " << neg << std::endl;
    if (m_varBlockLevel[x.var()] == 0) return pos + neg;

    // return the correct count regarding if we consider univ or exist.
    if (m_isUniversalVar[x.var()]) return (pos * neg>0) ? 1 : 0;
    else return (pos + neg>0) ? 1 : 0;
  }  // computeDecisionNode

/**
   * This function select a variable and compile a decision node.
   *
   * @param[in] connected, the set of variable present in the current problem.
   * @param[in] out, the stream whare are printed out the logs.
   *
   * \return the compiled formula.
   */
  double computeDecisionNodeW(std::vector<Var> &connected,
                                   std::ostream &out) {
    std::vector<Var> candidateVar;
    getLowestLevelVariablesW(connected, candidateVar);
    //out << "computeDecisionNodeW"<<std::endl;
    if (candidateVar.size() == 0) {
      double sum = computeW_(connected, out);
      return sum;
    }
    ListLit lits;
    m_heuristic->selectLitSet(candidateVar, m_currentPrioritySet, lits);
    assert(lits.size() == 1);

    Lit x = lits[0];
    //out << "selected literal "<<x<<std::endl;
    m_nbDecisionNode++;

    // save the fact that an universal variable has been assigned
    if (m_isUniversalVar[x.var()])
      m_unassignedUnivVarBlock[m_varBlockLevel[x.var()]]--;

    // count on the formula when x is assigned true and false.
    m_solver->pushAssumption(x);
    double pos = computeW_(connected, out), neg = 0;
    //out<< "pos "<<pos<<std::endl;
    m_solver->popAssumption();
    if (!m_isUniversalVar[x.var()] || pos != 0) {
      m_solver->pushAssumption(~x);
      neg = computeW_(connected, out);
      //out<< "neg "<<neg<<std::endl;
      m_solver->popAssumption();
    }

    // unsave the fact that an universal variable has been assigned
    if (m_isUniversalVar[x.var()])
      m_unassignedUnivVarBlock[m_varBlockLevel[x.var()]]++;

    if (m_varBlockLevel[x.var()] == 0) 
    {
      //std::cout<<"c weight lit "<<x<<" "<<(m_problem->getWeightLit(x)).convert_to<double>()<<" neg "<<(m_problem->getWeightLit(~x)).convert_to<double>()<<std::endl;
      //std::cout<<"pos "<<pos<<" neg "<<neg<<std::endl;
      double res;
      // if (m_problem->getProjectedVars()[x.var()])
      //    res=(m_problem->getWeightLit(x)).convert_to<double>() * pos + (m_problem->getWeightLit(~x)).convert_to<double>() * neg;
      // else
         res= pos + neg;    
      //std::cout<<"c weight result "<<res<<std::endl;
    return res;
    }
    if (m_isUniversalVar[x.var()]) return pos * neg;
    else return pos + neg;

  }  // computeDecisionNode
mpz::mpz_int computeDecisionNodeP(std::vector<Var> &connected,
                                   std::ostream &out) {
    std::vector<Var> candidateVar;
    getLowestLevelVariablesW(connected, candidateVar);
    //out << "computeDecisionNodeW"<<std::endl;
    if (candidateVar.size() == 0) {
      mpz::mpz_int sum = computeP_(connected, out);
      return sum;
    }
    ListLit lits;
    m_heuristic->selectLitSet(candidateVar, m_currentPrioritySet, lits);
    assert(lits.size() == 1);

    Lit x = lits[0];
    //out << "selected literal "<<x<<std::endl;
    m_nbDecisionNode++;

    // save the fact that an universal variable has been assigned
    if (m_isUniversalVar[x.var()])
      m_unassignedUnivVarBlock[m_varBlockLevel[x.var()]]--;

    // count on the formula when x is assigned true and false.
    m_solver->pushAssumption(x);
    mpz::mpz_int pos = computeP_(connected, out), neg = 0;
    //out<< "pos "<<pos<<std::endl;
    m_solver->popAssumption();
    if (!m_isUniversalVar[x.var()] || pos != 0) {
      m_solver->pushAssumption(~x);
      neg = computeP_(connected, out);
      //out<< "neg "<<neg<<std::endl;
      m_solver->popAssumption();
    }

    // unsave the fact that an universal variable has been assigned
    if (m_isUniversalVar[x.var()])
      m_unassignedUnivVarBlock[m_varBlockLevel[x.var()]]++;

    if (m_varBlockLevel[x.var()] == 0) 
    {
      //std::cout<<"c weight lit "<<x<<" "<<(m_problem->getWeightLit(x)).convert_to<double>()<<" neg "<<(m_problem->getWeightLit(~x)).convert_to<double>()<<std::endl;
      //std::cout<<"pos "<<pos<<" neg "<<neg<<std::endl;
      mpz::mpz_int res;
      // if (m_problem->getProjectedVars()[x.var()])
      //    res=(m_problem->getWeightLit(x)).convert_to<double>() * pos + (m_problem->getWeightLit(~x)).convert_to<double>() * neg;
      // else
         res= pos + neg;    
      //std::cout<<"c weight result "<<res<<std::endl;
    return res;
    }
    if (m_isUniversalVar[x.var()]) return pos * neg;
    else return pos + neg;

  }  // computeDecisionNode

  /**
     Compute U using the trace of a SAT solver.

     @param[in] setOfVar, the set of variables of the considered problem.
     @param[in] out, the stream are is print out the logs.
     @param[in] warmStart, to activate/deactivate the warm start strategy.
     /!\ When the warm start is activated the assumptions are reset.

     \return an element of type U that sums up the given CNF formula using a
     DPLL style algorithm with an operation manager.
  */
  mpz::mpz_int compute(std::vector<Var> &setOfVar, std::ostream &out,
                       bool warmStart = true) {
    if (m_problem->isUnsat() ||
        (warmStart && !m_solver->warmStart(29, 11, setOfVar, m_out))) {
      return 0;
    }

    m_levelQuantification = -1;
    return compute_(setOfVar, out);
  }  // compute

  double computeW(std::vector<Var> &setOfVar, std::ostream &out,
                       bool warmStart = true) {
    if (m_problem->isUnsat() ||
        (warmStart && !m_solver->warmStart(29, 11, setOfVar, m_out))) {
          out << "m_problem->isUnsat() "<< m_problem->isUnsat() << m_solver->warmStart(29, 11, setOfVar, m_out)<< std::endl;
     // return 0;
    }

    m_levelQuantification = -1;
    return computeW_(setOfVar, out);
  }  // compute

  mpz::mpz_int computeP(std::vector<Var> &setOfVar, std::ostream &out,
                       bool warmStart = true) {
    if (m_problem->isUnsat() ||
        (warmStart && !m_solver->warmStart(29, 11, setOfVar, m_out))) {
          out << "m_problem->isUnsat() "<< m_problem->isUnsat() << m_solver->warmStart(29, 11, setOfVar, m_out)<< std::endl;
     // return 0;
    }

    m_levelQuantification = -1;
    return computeP_(setOfVar, out);
  }  // compute
 public:
  /**
    Run the DPLL style algorithm with the operation manager.

    @param[in] vm, the set of options.
  */
double runW() {
    std::vector<Var> setOfVar;
    for (int i = 1; i <= m_specs->getNbVariable(); i++) setOfVar.push_back(i);

    double result = computeW(setOfVar, m_out);
    printFinalStats(m_out);
    return result;
  }  // run
    /**
    Run the DPLL style algorithm with the operation manager.

    @param[in] vm, the set of options.
  */
  mpz::mpz_int run() {
    std::vector<Var> setOfVar;
    for (int i = 1; i <= m_specs->getNbVariable(); i++) setOfVar.push_back(i);

    mpz::mpz_int result = compute(setOfVar, m_out);
    printFinalStats(m_out);
    return result;
  }  // run
    /**
    Run the DPLL style algorithm with the operation manager.

    @param[in] vm, the set of options.
  */
  mpz::mpz_int runP() {
    std::vector<Var> setOfVar;
    for (int i = 1; i <= m_specs->getNbVariable(); i++) setOfVar.push_back(i);
    std::cout<<"c runP called "<<std::endl;
    mpz::mpz_int result = computeP(setOfVar, m_out);
    printFinalStats(m_out);
    return result;
  }  // run
};
}  // namespace d4
