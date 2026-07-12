# QBF counter

## How to compile

Clone the repository:
```
git clone git@github.com:mahi045/d4-ASP.git
cd d4-ASP
git submodule init
git submodule update
````

Works only on Linux, as it requires `glibc` https://www.gnu.org/software/libc/

Requires the Boost library https://www.boost.org/

On Ubuntu it can be installed with

```
sudo apt-get install libboost-all-dev
```
On Copernico you need to prepare the environment with:
```
module load miniconda3/24.4.0
conda activate potassco
module load boost/1.88.0-gcc-11.3.1-dbmjikr gcc/13.2.0-gcc-11.3.1-4pfh4cu  gmp/6.2.1-gcc-11.3.1-hphd2vf
```
You need to install rust. It can be installed as follows:
```
$ curl https://sh.rustup.rs -sSf | sh
```

Then
```
$ cd qbfCounter/
$ ./build.sh 
$ cp build/counter $HOME/local/bin
```
supposing `$HOME/local/bin` is in your path.

It requires clingo https://github.com/potassco/clingo/releases/ and pasta:

```
$ pip install git+https://github.com/damianoazzolini/pasta
````

And https://github.com/mahi045/cmodels

```
$ git clone git@github.com:mahi045/cmodels.git
$ cd cmodels
$ git checkout qbf
$ make
$ cp cmodels $HOME/local/bin
```
## Testing the installation
```
python test.py
```
to test the algorithm as a module and as a standalone program or
```
python test.py -nc
```
in case you don't need to test the standalone program.
## How to use

```
usage: d4_ASP.py [-h] -i I [-c {pasp,mc,pmc}] [-q Q] [-e E] [-t T]

options:
  -h, --help            show this help message and exit
  -i, --i I             input ASP program
  -c, --c {pasp,mc,pmc}
                        counting AS
  -q, --q Q             query
  -e, --e E             external model counter
  -t, --t T             timeout
  -l, --lp              computing lower probability only, consider only consistent worlds unless -incons is specified
  -u, --up              computing upper probability only
  -incons, --incons     consider also inconsistent worlds for the lower probability
```

When computing the projected model count (`pmc`), the set of atoms in
the projection set must be specified in the input file with
`#project`directives.

To compute the probabilities from a PASP

```
$ python d4_ASP.py -i file -q query
```

E.g.


```
$ python d4_ASP.py -i ex1pc.lp -q "q0"
```

To compute the number of AS from an ASP

```
$ python d4_ASP.py -i file -c mc
```

E.g.
```
$ python d4_ASP.py -i ex1.lp -c mc
```

To compute the projected number of AS from an ASP
```
$ python d4_ASP.py -i file -c pmc
```

E.g.
```
$ python d4_ASP.py -i ex1.lp -c pmc
```