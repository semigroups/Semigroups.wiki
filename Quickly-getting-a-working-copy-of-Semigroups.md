# Quickly getting a working copy of Semigroups

The following script should clone and fully compile GAP, the Semigroups package and all of its dependencies.  It's verified working on Debian Testing, as of 2016-02-02.  It will clone the `unstable-3.0` branch (change `unstable-3.0` to your preferred branch if you want a different one), which contains an interface to the C++ library [SemigroupPlusPlus](https://github.com/james-d-mitchell/semigroupsplusplus).

Copy and paste the lines below into your terminal:
```gap
git clone https://github.com/gap-packages/Semigroups.git
cd semigroups
git checkout unstable-3.0
if [ -d src ]; then cd src; git clone https://github.com/james-d-mitchell/semigroupsplusplus.git; mv semigroupsplusplus semigroups++; cd ..; fi
cd ..
# Download and compile GAP
git clone https://github.com/gap-system/gap.git
cd gap
git remote add james https://github.com/james-d-mitchell/gap.git
git fetch james
git checkout fix-semi-iso
./configure --with-gmp=system
make
mkdir pkg
cd pkg
curl -O http://www.gap-system.org/pub/gap/gap4/tar.gz/packages/GAPDoc-1.5.1.tar.gz
tar xzf GAPDoc-1.5.1.tar.gz
rm GAPDoc-1.5.1.tar.gz
curl -O http://www.gap-system.org/pub/gap/gap4/tar.gz/packages/io-4.4.5.tar.gz
tar xzf io-4.4.5.tar.gz
rm io-4.4.5.tar.gz
cd io-4.4.5
./configure
make
cd ..
curl -O http://www.gap-system.org/pub/gap/gap4/tar.gz/packages/orb-4.7.5.tar.gz
tar xzf orb-4.7.5.tar.gz
rm orb-4.7.5.tar.gz
cd orb-4.7.5
./configure
make
cd ..
curl -O http://www.gap-system.org/pub/gap/gap4/tar.gz/packages/genss-1.6.3.tar.gz
tar xzf genss-1.6.3.tar.gz
rm genss-1.6.3.tar.gz
curl -O http://www.gap-system.org/pub/gap/gap4/tar.gz/packages/grape4r7.tar.gz
tar xzf grape4r7.tar.gz
rm grape4r7.tar.gz
cd grape
./configure
make
cd ..
git clone https://github.com/gap-packages/profiling.git
cd profiling
./autogen.sh
./configure
make
cd ..
hg clone https://bitbucket.org/james-d-mitchell/digraphs
cd digraphs
hg up 0.5-release
./autogen.sh
./configure
make
cd ../../..
mv semigroups gap/pkg
cd gap/pkg/semigroups
if [ -d src ]; then ./autogen.sh; ./configure; make; fi
cd ../..
make manuals
```

Some software is required on the target computer for everything to start work.  These include:

 *  git
 *  mercurial
 *  autoconf
 *  curl
 *  GMP
 *  C/C++ compiler
 *  graphviz
 *  LaTeX
 *  libtool
 *  make