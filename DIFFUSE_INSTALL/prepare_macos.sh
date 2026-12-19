#!/bin/bash
#
# Turn off exit upo error as which relies on this 
#
#set +e   
#
# Start with XCode and Comand Line Tools if not installed already
#
if [ ! -d /Library/Developer ]; then
  sudo mkdir -p /Library/Developer
  if [ ! -d /Library/Developer/CommandLineTools]; then
    sudo mkdir -p /Library/Developer/CommandLineTools
  fi
fi
#
if [ $(xcode-select -p >/dev/null;echo $?) != 0 ]; then
  xcode-select --install
  echo An interactive window to install "xcode-select" has been opened.
  echo You might have to minimize the current terminal to see the interactive xcode window
  echo Pleaase continue with the interactive window.
  echo Once you are done with the interactive xcode-select installation, type
  echo Return/Enter in this terminal to proceed with the DISCUS installation
  read keepgoing
#  xcode-select --install
fi
#
# Install homebrew
#
which -s brew
if [[ $? != 0 ]] ; then
  echo 
  echo  "Homebrew"  will be installed, please accept the default settings with Return/Enter 
  echo  to proceed with the installation.
  echo
  /bin/bash -c "$(curl -k -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  if [ ! -d /opt/homebrew ]; then
    echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> $HOME/.zprofile
    eval "$(/opt/homebrew/bin/brew shellenv)"
  elif [ ! -d /usr/local/homebrew ]; then
    echo 'eval "$(/user/local/homebrew/bin/brew shellenv)"' >> $HOME/.zprofile
    eval "$(/opt/homebrew/bin/brew shellenv)"
  elif [ ! -d /usr/local/Homebrew ]; then
    echo 'eval "$(/user/local/Homebrew/bin/brew shellenv)"' >> $HOME/.zprofile
    eval "$(/opt/Homebrew/bin/brew shellenv)"
  fi
fi
#
# Install XQuartz
#
which -s xquartz
if [[ $? != 0 ]] ; then
  brew install --cask xquartz
  echo
  echo "XQUARTZ" has been installed. I strongly recommend to restart you computer to 
  echo ensure proper settings. 
  echo After the restart, open the terminal again and run this script with identical parameters
  echo
  echo Gentle reminder, you can use the command history within the terminal to run a previous command.
  echo Hit the "UP arrow" key to browse through previous commands.
  echo
  exit 1
fi
#
# Install GCC
#
which -s gfortran
if [[ $? != 0 ]] ; then
  brew install gcc
else
  if [[ $DISCUS_OPERATING_NEW == "TRUE" ]]; then
    brew reinstall gcc
  fi
fi
#
# Install CMAKE
#
which -s cmake
if [[ $? != 0 ]] ; then
  brew install cmake
fi
#
# Install libpng
#if [[ ! -e /usr/local/lib/libpng.a ]] ; then
if [[ -z $(brew list libpng | fgrep "/libpng/") ]]; then
  brew install libpng
fi
#
# Install hdf5
if [[ -z $(brew list | fgrep hdf5) ]]; then
  brew install hdf5
fi
#
# Install GHOSTSCRIPT
#
which -s ps2pdf14
if [[ $? != 0 ]] ; then
  brew install ghostscript
fi
#
# Install IMAGEMAGICK
#
which -s convert
if [[ $? != 0 ]] ; then
  brew install imagemagick
fi
#
# Install OPENMPI
#
if [[ $(brew list --formula | grep open-mpi) != 'open-mpi' ]]; then
  brew install openmpi
fi
#
# Install FFTW3
#
if [[ $(brew list --formula | grep fftw) != 'fftw' ]]; then
  brew install fftw
fi
#
# Install PSTREE
#
which -s pstree
if [[ $? != 0 ]] ; then
  brew install pstree
fi
#
set -e
