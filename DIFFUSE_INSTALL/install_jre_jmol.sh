#!/bin/bash
#
#  Installs open jave run time environment and JMOL from the 
#  scripts provided in the DISCUS_SUITE package
#
########################################################################
#
export JRE_DONE=0
export JRE_INST=0
if [ -e "/Library/Java" ]; then
  if [ -e "/Library/Java/JavaVirtualMachines" ]; then
    LENGTH=$(ls /Library/Java/JavaVirtualMachines | wc -l | sed 's: ::g')
    if [[ ! "$LENGTH" == "0" ]]; then
      DD=$(/usr/libexec/java_home)
      export JRE_DONE=1
      if [[ "${DD}" == "/Library/Java/JavaVirtualMachines/adoptopenjdk-11.jre/Contents/Home" ]]; then
        echo "JAVA is openjdk ${DD}"
      else
        echo "JAVA is ${DD}"
      fi
    fi
  fi
fi
#
#  Java exists 
#
if [[ "$JRE_DONE" == "1" ]]; then 
  echo " JAVA is installed "
  export JRE_DONE=1
else
  echo " JMOL requires a JAVA Run Time Environment"
  while true; do
    read -p " Install OpenJava yes/no ?" yn
  case $yn in
    [Yy]* ) JRE_INST=1; export JRE_INST; break;;
    [Nn]* ) JRE_INST=0; export JRE_INST; break;;
  esac
  done
fi
if [[ $JRE_INST == 1 ]]; then
  echo
  echo In your browser, please visit "www.oracle.com/java/technologies/download/#jdk25-mac"
  echo Please ensure that version 25 is the latest.
  echo at "Java SE development Kit 25.0.1 downloads" choose macOS and download the
  echo the installer package for your chip set:
  echo " APPLE M chips  :" ARM64 DMG installer
  echo " Intel chips    :" x64 DMG installer
  echo
  echo Within the Downloads folder, double click on the crorrespnding "dmg" file to open 
  echo the installer. Double click the "JDK 25.0.1.pkg" icon to install.
  echo Please follow the default settings.
  echo
  echo Once you are done with the installation hit Enter/Retrun in this terminal to proceed
  echo
  read jrewait
#  export JDK_SITE="https://"$GITHUB_SITE"/AdoptOpenJDK/openjdk11-binaries/releases/latest"
#  export JDK_VERSION=$(curl -k --silent --location $JDK_SITE | grep "Release" | grep -m 1 -oe '11.[0-9].[0-9].[0-9]+[0-9]')
#   echo " JDK VERS $JDK_VERSION" 
#  export JDK_BASE="$(cut -d'+' -f1 <<<"$JDK_VERSION")"
#  export JDK_EXTE="$(cut -d'+' -f2 <<<"$JDK_VERSION")"
#   echo " JDK BASE $JDK_BASE"
#   echo " JDK EXTE $JDK_EXTE"
#  export JDK_URL='https://'$GITHUB_SITE'/AdoptOpenJDK/openjdk11-binaries/releases/tag/jdk-'${JDK_BASE}'%2B'${JDK_EXTE}/'OpenJDK11U-jdk_x64_mac_hotspot_'${JDK_BASE}'_'${JDK_EXTE}'.pkg'
#   echo " JDK URL  $JDK_URL "
#  curl -k -o OpenJDK.pkg -fsSL ${JDK_URL}
#  echo
#  pwd
#  sudo installer -package ./OpenJava.pkg -target /
  export JRE_DONE=1
fi
#
#
if [[ $JRE_DONE == 1 ]]; then
  source do_jmol.sh
fi
#
