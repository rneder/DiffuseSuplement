#!/bin/bash
#
#echo "ARGUMENT x> $1 <"
#export DISPLAY=$(awk '/nameserver / {print $2; exit}' /etc/resolv.conf 2>/dev/null):0
if [[ "$1" == "1" ]]; then
# FIRST is WSL 1
  export DISPLAY=:0
else
# Second is WSL 2
  if [[ "$2" == "11" ]]; then
    export DISPLAY=:0
  else
#    export DISPLAY=:0
#   Apparently even at Windows10 the Display can be set with =:0 2024-06-30
    export DISPLAY=$(awk '/nameserver / { print $2; exit}' /etc/resolv.conf 2>/dev/null):0
  fi
fi
#echo $DISPLAY

PGXSRV_ACT=$(ps aux | fgrep -v grep | fgrep pgxwin_server | grep -oE '[^ ]+$')
if [[ "$PGXSRV_ACT" == "pgxwin_server" ]]; then
  echo
else
   pgxwin_server &
  sleep 2
fi
cd /mnt/c/Users
#xterm -fa "DejaVu Sans Mono" -fs 12 -rightbar -sb -pob -title "DISCUS_SUITE"  -e discus_suite_run_ubuntu.sh
#konsole --profile $HOME/.DISCUS/DISCUS.profile --hold -e discus_suite_noparallel
#gnome-terminal -- terminal_wrapper.sh discus_suite_noparallel
#terminator --execute terminal_wrapper.sh discus_suite_noparallel
terminator --execute terminal_wrapper.sh discus_suite
#read ENTER
