# QBF counter

## How to compile

Works only on Linux, as it requires `glibc` https://www.gnu.org/software/libc/

Requires the Boost library https://www.boost.org/

On Ubuntu it can be installed with

```
sudo apt-get install libboost-all-dev
```

Then

```
$ cd qbfCounter/
$ ./build.sh 
```


## How to use

```
$ ./build/counter -i instanceTest/f1.qcnf 
c [QDIMACS PASER] Parse the file: instanceTest/f1.qcnf
c [INITIAL INPUT] Statistics about the input formula
c [INITIAL INPUT] Number of variables: 4
c [INITIAL INPUT] Number of clauses: 2
c [INITIAL INPUT] Number of binary clauses: 2
c [INITIAL INPUT] Number of ternary clauses: 0
c [INITIAL INPUT] Number of clauses larger than 3: 0
c [INITIAL INPUT] Number of literals: 4
c
c [QBF COUNTER] Option QBF Counter: 
c [WRAPPER SOLVER] Option Solver: solver name(minisat cnf)
c [SPEC MANAGER] Option Spec Manager: update mode(dynamic)
c [BRANCHING HEURISTIC] Option Branching Heuristic: scoring method(vsads) phase heuristic(polarity) reverse phase (0) freq-decay (128) branching heuristic (classic)
c [CACHE CLEANING MANAGER]  Option CacheCleaningManager: cleaning strategy(none) 
c [BUCKET MANAGER]  Option BucketManager: storage(not-touched)  representation(clause)  size_first_page(4294967296) size_additional_page(536870912)
c [CACHE LIST CONSTRUCTOR]
c [QBF COUNTER] Number of blocks: 2
c
c Warm start process (11): 17/29
c --------------------------------------------------------------------------------------------
c |        time|     #posHit|     #negHit|      memory|      #split|     mem(MB)|  #dec. Node|
c --------------------------------------------------------------------------------------------
c --------------------------------------------------------------------------------------------
c
c Statistics 
c Compilation Information
c Number of recursive call: 5
c Number of split formula: 2
c Number of decision: 2
c
c Cache Information
c Number of positive hit: 0
c Number of negative hit: 2
c
c Final time: 7.2e-05
c
s 16
```

```
USAGE: ../build/counter -i INPUT -m METH [OPTIONS]
Options:
  -h [ --help ]                         Help screen
  -i [ --input ] arg                    (required) Path to get the input file
  --input-type arg (=qcnf)              The input type
  -s [ --solver ] arg (=minisat)        The solver we will use
  --preproc-solver arg (=minisat)       The solver we will use in the preproc
  -p [ --preproc ] arg (=basic)         The preprocessing technique we will use
                                        (basic, backbone, vivification, 
                                        occElimination, combinaison, 
                                        sharp-equiv, equiv).
  --preproc-reducer-iteration arg (=10) The number of iterations for the 
                                        preproc that call reducer (-1 means we 
                                        want to apply until we reach a fix 
                                        point).
  --preproc-timeout arg (=0)            The time in second given to the preproc
                                        (0 means no timeout).
  --occurrence-manager arg (=dynamic)   The occurrence manager used. [add a 
                                        description]
  --branching-heuristic arg (=classic)  The branching heuristic used (classic 
                                        or large-clause if d4 selects first 
                                        literals in large clauses.)
  --branching-heuristic-limit-clause arg (=30)
                                        The size limit for the branching 
                                        heuristic based on large clauses.
  --scoring-method arg (=vsads)         The scoring method used for selecting 
                                        the next variable. [mom, dlcs, vsids, 
                                        vsads, jwts]
  --scoring-method-freq-decay arg (=128)
                                        Gives the decay frequency
  --phase-heuristic arg (=polarity)     The way the phase of the next decision 
                                        is selected (false, true, polarity or 
                                        occurrence).
  --phase-heuristic-reversed arg (=0)   Consider or not the reverse of the 
                                        current phase.
  --partitioning-heuristic arg (=decomposition-static-dual)
                                        The method used to compute a cut. 
                                        [none, decomposition-static, 
                                        bipartition-primal or bipartition-dual]
  --partitioning-heuristic-partitioner arg (=patoh)
                                        The partitioner we will call (patoh or 
                                        kahypar).
  --partitioning-heuristic-bipartite-phase arg (=none)
                                        Use a two phases heuristic, where the 
                                        tree decomposition construction is 
                                        given in parameter [none, natural, 
                                        primal or dual].
  --partitioning-heuristic-bipartite-phase-dynamic arg (=0)
                                        Use a static decomposition when it 
                                        seems that the initial decomposition is
                                        no more good enough (the given value 
                                        gives the balanced limit ratio).
  --partitioning-heuristic-bipartite-phase-static arg (=0)
                                        Use a static decomposition when the 
                                        number of variable is more than the 
                                        given parameter. Switch to the dynamic 
                                        decomposition otherwise. If 0, this 
                                        option is deactivated.
  --partitioning-heuristic-simplification-equivalence arg (=1)
                                        The graph with be simplified by 
                                        considering literal equivalence.
  --partitioning-heuristic-simplification-hyperedge arg (=1)
                                        The graph with be simplified by 
                                        reducing the hyper edges.
  --cache-reduction-strategy arg (=none)
                                        The strategy used to reduce the cache 
                                        structure [none, expectation, cache or 
                                        sharpSAT].
  --cache-reduction-strategy-cachet-limit arg (=20971520)
                                        The limit in term of number of entries,
                                        the cachet reduction strategy allows.
  --cache-reduction-strategy-expectation-limit arg (=100000)
                                        The frequency in term of number of 
                                        negative hits used for the expectation 
                                        reduction strategy allows.
  --cache-reduction-strategy-expectation-ratio arg (=0.29999999999999999)
                                        The ratio used to decide if a clause 
                                        can be kept or not.
  --cache-size-first-page arg (=4294967296)
                                        The block size of memory allocated for 
                                        the first page of the cache structure.
  --cache-size-additional-page arg (=536870912)
                                        The block size of memory allocated for 
                                        the next page of the cache structure.
  --cache-store-strategy arg (=not-touched)
                                        The strategy used to store the clause 
                                        in a bucket (all, not-binary and 
                                        not-touched).
  --cache-clause-representation arg (=clause)
                                        The way the clause are represented in 
                                        the cache (combi, sym, clause and 
                                        index).
  --cache-clause-representation-combi-limitVar-sym arg (=20)
                                        In the mixed strategy, if we have less 
                                        than a given number of variable then we
                                        use the symmetry caching 
                                        representation.
  --cache-clause-representation-combi-limitVar-index arg (=2000)
                                        In the mixed strategy, if we have more 
                                        than a given number of variable then we
                                        use the index caching representation.
  --cache-limit-number-variable arg (=100000)
                                        The number of variables threshold used 
                                        to decide if the cache is used or not.
  --cache-limit-ratio arg (=0)          For the dynamic limit, posHit/negHit < 
                                        ratio.
  --cache-activated arg (=1)            Activate or not the cache.
  --cache-method arg (=list)            The way the collision are handled 
                                        (no-collision or list).
  --float-precision arg (=128)          The precision for the float.
  -f [ --float ] arg (=0)               If the count is computed as a float or 
                                        not.
  --keyword-output-format-solution arg (=s)
                                        The keyword prints in front of the 
                                        solution when it is printed out.
  --output-format arg (=classic)        The way the solution is printed out 
                                        ('classic' only gives the number of 
                                        solution after printing 's', 
                                        'competition' follows the MC 
                                        competition 2021).
```