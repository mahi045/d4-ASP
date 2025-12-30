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

