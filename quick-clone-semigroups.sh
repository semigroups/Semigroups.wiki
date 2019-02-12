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
