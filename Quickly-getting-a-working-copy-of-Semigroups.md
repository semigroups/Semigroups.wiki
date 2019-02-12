The following script should clone and fully compile GAP, the Semigroups package and all of its dependencies.  It's verified working on Debian Testing, as of 2016-05-29.  It will clone the `unstable-3.0` branch (change `unstable-3.0` to your preferred branch if you want a different one), which contains an interface to the C++ library [libsemigroups](https://github.com/james-d-mitchell/libsemigroups).

Some software is required on the target computer for everything to work.  This includes:
git,
autoconf,
curl,
GMP,
a C/C++ compiler,
graphviz,
LaTeX,
libtool,
and make.

If you're using a Linux distribution with APT (e.g. Debian/Ubuntu/Mint) then the following command should automatically install all the software you need (`texlive-full` might take a while):
```bash
sudo apt-get install autoconf build-essential curl git graphviz libtool libgmp-dev texlive-full
```

If you're using a Mac, and have `brew` installed, then this command should install a lot of what you need (though maybe not everything):
```bash
brew install git autoconf automake curl GMP graphviz libtool
```

Once you have all the right software installed, run [[this script|quick-clone-semigroups.sh]] or copy and paste the following lines into your terminal:
```bash
#!/bin/bash
set -e

GAP_BR=master
LIBSEMIGROUPS_BR=stable-0.6
DIGRAPHS_BR=master
IO=io-4.5.4
GAPDOC=GAPDoc-1.6.2
ORB_BR=master
GENSS=genss-1.6.5
SMALLSEMI=smallsemi-0.6.11
GITHUB=https://github.com/
#GITHUB=git@github.com:

PKG_FLAGS="CFLAGS=-O3 CXXFLAGS=-O3"

git clone "$GITHUB"gap-packages/Semigroups.git semigroups
cd semigroups
git checkout master
if [ -d src ]; then cd src; git clone -b $LIBSEMIGROUPS_BR "$GITHUB"james-d-mitchell/libsemigroups.git; cd ..; fi
cd ..

# Download and compile GAP
git clone -b $GAP_BR "$GITHUB"gap-system/gap.git
cd gap
./autogen.sh
./configure --with-gmp=system
make
mkdir pkg
cd pkg
curl -O http://www.gap-system.org/pub/gap/gap4/tar.gz/packages/$GAPDOC.tar.gz
tar xzf $GAPDOC.tar.gz
rm $GAPDOC.tar.gz
git clone "$GITHUB"gap-packages/primgrp.git
git clone "$GITHUB"gap-packages/smallgrp.git
git clone "$GITHUB"hulpke/transgrp.git
curl -O http://www.gap-system.org/pub/gap/gap4/tar.gz/packages/$IO.tar.gz
tar xzf $IO.tar.gz
rm $IO.tar.gz
cd $IO
./configure $PKG_FLAGS
make
cd ..
git clone -b $ORB_BR "$GITHUB"gap-packages/orb.git
cd orb
./autogen.sh
./configure $PKG_FLAGS
make
cd ..
curl -O http://www.gap-system.org/pub/gap/gap4/tar.gz/packages/$GENSS.tar.gz
tar xzf $GENSS.tar.gz
rm $GENSS.tar.gz
git clone "$GITHUB"gap-packages/profiling.git
cd profiling
./autogen.sh
./configure $PKG_FLAGS
make
cd ..
curl -O http://www-groups.mcs.st-andrews.ac.uk/~jamesm/smallsemi/$SMALLSEMI.tar.gz
tar xzf $SMALLSEMI.tar.gz
rm $SMALLSEMI.tar.gz
git clone -b $DIGRAPHS_BR "$GITHUB"gap-packages/Digraphs.git digraphs
cd digraphs
./autogen.sh
./configure $PKG_FLAGS
make
cd ../../..
mv semigroups gap/pkg
cd gap/pkg/semigroups
if [ -d src ]; then cd src/libsemigroups; ./autogen.sh; ./configure; cd ../..; ./autogen.sh; ./configure; make $PKG_FLAGS; fi
cd ../..

make manuals

echo "LoadPackage(\"digraphs\", false); DigraphsMakeDoc(); quit; quit;" | bin/gap.sh
echo "LoadPackage(\"semigroups\", false); SemigroupsMakeDoc(); quit; quit;" | bin/gap.sh
```
