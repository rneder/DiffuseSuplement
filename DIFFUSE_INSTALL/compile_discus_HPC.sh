#
# Minimal version to compile DISCUS_SUITE at a High Performance Compute  cluster
# 
# DISCUS SUITE needs the following libraries, please contact your local support if any of these are missing.
# I would expect that these should all be present
#
# ' build-essential '
# ' libreadline-dev '
# ' libopenmpi-dev '
# ' openmpi-bin '
# ' libhdf5-dev '  ! Including fortran bindings!
# ' cmake '
# ' libfftw3-dev '
#
# Check lines 25 to 27 if you do not want to use the GNU compiler suite
#
set -e
#
export DISCUS_DEVELOP=${HOME}/discus_compilation
mkdir -p ${HOME}/bin
mkdir -p ${HOME}/share
mkdir -p ${DISCUS_DEVELOP}/DiffuseBuild
cd ${DISCUS_DEVELOP} 
mv ${HOME}/DIFFUSE_CODE.tar.gz .
tar -zxf DIFFUSE_CODE.tar.gz
#
cd $DISCUS_DEVELOP/DiffuseBuild
export FC=$(which gfortran)
export CC=$(which gcc)
export CXX=$(which g++)

export DIFFEV_MPI_FLAG=ON
export DISCUS_DEBUG=OFF
export DIFFUSE_GRAPHICS=OFF
export DISCUS_BIN_PREFIX=${HOME}
export INSTALL_PGPLOT=OFF

#
#
cmake -DDIFFEV_MPI=$DIFFEV_MPI_FLAG  -DDEBUG=$DISCUS_DEBUG -DDIFFUSE_PYTHON=OFF -DDISCUS_CUDA=OFF -DDISCUS_OMP=ON -DDIFFUSE_SHARED_LIB=OFF -DDIFFUSE_GRAPHICS=$DIFFUSE_GRAPHICS -DINSTALL_PGPLOT=${INSTALL_PGPLOT} -DCMAKE_INSTALL_PREFIX=$DISCUS_BIN_PREFIX ../DiffuseCode
# 
#
#
if [[ "$1" == "clean" ]]; then
  make clean
fi
#
#
  make -j install
  cp suite/prog/discus_suite $DISCUS_BIN_PREFIX/bin

####make clean
#
cd ${HOME}

echo finished compilation
