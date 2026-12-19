#!/bin/bash
#
#  Install h5fortran library
#
################################################################################
#
export OPERATING="DISCUS_LINUX"
#
mkdir -p develop
cd develop
rm -rf h5fortran
rm -rf H5FORTRAN.tar.gz
mkdir -p DiffuseCode
mkdir -p DiffuseCode/cmake
#
export GITHUB_SITE="github.com"
export H5FORTRAN_RAW_SITE="https://"$GITHUB_SITE"/geospace-code/h5fortran/releases/latest"
#
if [[ "$OPERATING" == "DISCUS_LINUX" ]] || [[ "$OPERATING" == "DISCUS_WSL_LINUX" ]]; then
  export H5FORTRAN_VERSION=$(curl -k --silent --location $H5FORTRAN_RAW_SITE | grep "Release " | grep -m 1 -Poe '[0-9]*\.[0-9]*\.[0-9]*')
elif [[ "$OPERATING" == "DISCUS_MACOS" ]]; then
  export H5FORTRAN_VERSION=$(curl -k --silent --location $H5FORTRAN_RAW_SITE | grep "Release " | grep -m 1 -oe '[0-9]*\.[0-9]*\.[0-9]*')
fi
#
export H5FORTRAN_CODE_URL='https://'$GITHUB_SITE'/geospace-code/h5fortran/archive/refs/tags/v'${H5FORTRAN_VERSION}'.tar.gz'
curl -k -o H5FORTRAN.tar.gz -fsSL ${H5FORTRAN_CODE_URL}
tar -zxf H5FORTRAN.tar.gz
export H5FORTRAN_DIR='h5fortran-'${H5FORTRAN_VERSION}
cp -r $H5FORTRAN_DIR DiffuseCode/h5fortran
cd DiffuseCode
echo SHOULD BE develop/DiffuseCode
pwd
cp h5fortran/cmake/FindHDF5.cmake cmake/
cd h5fortran
cmake -B build
cmake --build build
cd ..
echo SHOULD BE develop/DiffuseCode
pwd
mkdir -p ../DiffuseBuild/h5fortran/lib
mkdir -p ../DiffuseBuild/h5fortran/include
cp h5fortran/build/libh5fortran.a        ../DiffuseBuild/h5fortran/lib
cp h5fortran/build/include/h5fortran.mod ../DiffuseBuild/h5fortran/include
#
cd ..
ls DiffuseBuild
cd ..      # Back to DIFFUSE_INSTALL

