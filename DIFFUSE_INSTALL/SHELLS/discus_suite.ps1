#REM DISCUS_SUITE VIA UBUNTU; Powershell version for Windows 10/11
#
#
cd "$HOME"
cd DISCUS_INSTALLATION
$dis_inst = get-Location | Select-Object Path -ExpandProperty Path
cd DiscusWSL
$cwd = get-Location | Select-Object Path -ExpandProperty Path
#
$wsl_use = & "$dis_inst\get_wsl_ver.ps1"
$win_ver = & "$dis_inst\get_win_ver.ps1"
$UBUNTU_EXE = & "$dis_inst\get_ubuntu.ps1"
#
if( -not ($wsl_use -eq "2" -And $win_ver -eq "11")) {
  & "$dis_inst\xlaunch.ps1"
}
#
cd "$HOME"
#
#
write-host "UBUNTU $UBUNTU_EXE " 
#
# Start discus_suite either through ubunut or wsl
if( $UBUNTU_EXE.contains("ubuntu") ) {
#  Start-Process "$UBUNTU_EXE" -WindowStyle Hidden -ArgumentList "-c `"cd ; source .profile.local; discus_suite_ubuntu.sh $wsl_use $win_ver`" "
 &"$UBUNTU_EXE" run "cd ; source .profile.local; discus_suite_ubuntu.sh $wsl_use $win_ver"
  }
elseif( $UBUNTU_EXE.contains("wsl.exe")) {
 &"$UBUNTU_EXE" --exec bash -c "cd ; source .profile.local; discus_suite_ubuntu.sh $wsl_use $win_ver"
 }

#$done = (Read-Host 'Type enter to finish POWERSHELL')
