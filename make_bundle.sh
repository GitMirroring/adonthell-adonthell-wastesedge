#!/bin/sh

cwd=`pwd`

# -- check arg
if test "x$1" = "x" ; then
  echo "Usage: $0 <path/to/Adonthell.app>"
  exit 1
fi

if test ! -f $1"/Contents/MacOS/adonthell-0.3" ; then
  echo "Error: $1 is not the expected Adonthell.app"
  exit 1
fi

# -- we need absolute path to Adonthell.app
cd $1
prefix=`pwd`/Contents
APP=$prefix/MacOS/adonthell-0.3
cd $cwd

# -- build wastesedge
if [ ! -f "configure" ]; then
  if [ ! -f "autogen.sh" ]; then
    echo "This script must be run in the wastesedge-0.3.x directory"
    exit 1
  fi
  ./autogen.sh
fi

# -- strip path from application name
appname="adonthell-wastesedge"

echo "Configuring $appname. This may take a while ..."
./configure --with-adonthell-binary=$APP --disable-pyc --bindir=$prefix/MacOS --datadir=/tmp > /dev/null
if [ $? -ne 0 ]; then
   exit 1
fi

# -- compile wastesedge
make V=0 -j 2
if [ $? -ne 0 ]; then
   exit 1
fi


# -- install wastesedge
make V=0 install
if [ $? -ne 0 ]; then
   exit 1
fi

# -- copy icon
cp osx/adonthell.icns $prefix/Resources

# -- update executable
sed -i '' 's/adonthell-0.3/adonthell-wastesedge/' $prefix/Info.plist