  export JMOL_PATH=$(curl -qsL "https://sourceforge.net/projects/jmol/best_release.json" | sed -rn "s/.zip.*/.zip/ p" | sed -rn "s/^.*\/Jmol\//\/Jmol\// p")
  echo ${JMOL_PATH}
#
  export JMOL_VERSION_NO=$(echo $JMOL_PATH | sed -rn "s/\/Jmol-.*// p" | sed -rn "s/^.*Version/on/ p" | sed -rn "s/^.*Jmol // p")
  export JMOL_CURRENT="${HOME}/JMOL/jmol-${JMOL_VERSION_NO}"
#
#echo version nummer
#echo ${JMOL_VERSION_NO} 
#echo ${JMOL_CURRENT} 
#echo Version nummer ?
  if [ ! -d ${JMOL_CURRENT} ]; then
#  echo ${JMOL_CURRENT} fehlt Going to download
#  echo                                        https://sourceforge.net/projects/jmol/files${JMOL_PATH}
#   curl -k --location -o JmolLatest.zip -fSL "https://sourceforge.net/projects/jmol/files${JMOL_PATH}/download"
#  if [ ! -e JmolLatest.zip ]; then
     curl -k --location -o JmolLatest.zip -fSL https://sourceforge.net/projects/jmol/files/latest/download
#  fi
    unzip -oq JmolLatest.zip
    export VERSION=$(ls | grep "jmol-")
    rm -rf $HOME/Downloads/$VERSION
    cp -r $VERSION $HOME/Downloads
    rm -rf $VERSION
    source ./jmol_prepare.sh $VERSION
    rm -f JmolLatest.zip
    rm -rf $HOME/Downloads/$VERSION
  else
    echo ${JMOL_CURRENT} is up to date
  fi
