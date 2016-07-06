#!/bin/sh

# -- specify installer architecture (x64 or x86)
arch="x64"
adonthell_exe="adonthell-0.3.exe"

# -- check arg
if test "x$1" = "x" ; then
  echo "Usage: $0 <path/to/Adonthell>"
  exit 1
fi

if test ! -f $1"/bin/$adonthell_exe" ; then
  echo "Error: $1 is not the expected adonthell package"
  exit 1
fi

# -- check working directory
if [ ! -f "wastesedge.wxs" ]; then
  echo "This script must be run in the wastesedge-0.3.x/win32 directory"
  exit 1
fi

# -- get adonthell version
adonthell_ver=`$1/bin/$adonthell_exe -v`

# -- clean up any __pycache__ directories before collecting package contents
find ../../adonthell-0.3/Adonthell/ -name __pycache__ -execdir rm -rf __pycache__ \;
 
# -- collect package contents
heat dir "$1" -cg WastesedgePackage -dr INSTALLDIR -gg -sfrag -srd -sw5150 -template fragment -out package.wxs
if [ $? -ne 0 ]; then
   exit 1
fi

# -- compile
candle -arch $arch -dVersion="$adonthell_ver" wastesedge-$arch.wxs package.wxs
if [ $? -ne 0 ]; then
   exit 1
fi

# -- linl
light -b $1 -sw1076 wastesedge-$arch.wixobj package.wixobj -o wastesedge-$adonthell_ver-$arch.msi
if [ $? -ne 0 ]; then
   exit 1
fi

# -- cleanup
rm wastesedge-$adonthell_ver-$arch.wixpdb
rm wastesedge-$arch.wixobj
rm package.wixobj
rm package.wxs