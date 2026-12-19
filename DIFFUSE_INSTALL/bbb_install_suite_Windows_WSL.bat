REM  Run with original powershell.
REM  Powershell 7 has an issue with the get-WindowsOptionalFeature cmdlet
REM
REM  Some DISCUS users do not have the PATH set up all that well
REM  BAT does not have an "elseif"
REM  
if not exist "%USERPROFILE%\DISCUS_INSTALLATION\" (
  mkdir "%USERPROFILE%\DISCUS_INSTALLATION\"
)
REM
copy "bbb_install_suite_Windows_WSL.ps1"  "%USERPROFILE%\DISCUS_INSTALLATION\"
copy "bbb_install_suite_Windows_WSL.bat"  "%USERPROFILE%\DISCUS_INSTALLATION\"
REM
cd %USERPROFILE%\DISCUS_INSTALLATION\  
REM Default if no pwsh.exe is detected 
C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe -ExecutionPolicy Bypass -File "bbb_install_suite_Windows_WSL.ps1"
