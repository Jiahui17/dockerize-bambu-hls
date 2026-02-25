# Remark: run this script only inside the container
set -e
make -f Makefile.init

mkdir -p obj && cd obj

# if we set CXX=g++, it complains that c++17 is not supported.
CXX=/usr/bin/clang++ ../configure --prefix=/opt/panda 
make
