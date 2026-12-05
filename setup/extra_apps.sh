#!/usr/bin/env bash
## install extra basic apts etc
clear; 
printf %b "\e[4H\e[J\e[0m -- \e[48;5;${rr}m updating \e[0m --\n\e[38;5;${rr}m "; 
sleep 1; rr="$((RANDOM%222))"; echo; 
printf %b "\e[4H\e[J\e[0m -- \e[48;5;${rr}m updating \e[0m --\n\e[38;5;${rr}m "; 
[ -z "$start" ] && start="${HOME}/zz"; 
##
rr='$((RANDOM%222))'; 
IFS=$' \t\n'; 
if [ ${UID} = 0 ]; then unset sudo 2>/dev/null; fi; 
printf %b "\e[4H\e[0m -- \e[48;5;${rr}m updating \e[0m --\n\e[38;5;${rr}m "; echo; 
printf %b "\e[H\e[J\e[38;5;$((RANDOM%255))m\nok\n"; $sudo apt update; 
printf %b "\e[H\e[J\e[38;5;$((RANDOM%255))m\nok\n"; $sudo apt upgrade -y; 
printf %b "\e[H\e[J\e[38;5;$((RANDOM%255))m\nok\n"; $sudo apt full-upgrade; 
printf %b "\e[H\e[J\e[38;5;$((RANDOM%255))m\nok\n"; $sudo apt dist-upgrade; 
printf %b "\e[H\e[J\e[38;5;$((RANDOM%255))m\nok\n"; $sudo apt install -f; 
printf %b "\e[H\e[J\e[38;5;$((RANDOM%255))m\nok\n"; $sudo apt --fix-broken install; 
printf %b "\e[H\e[J\e[38;5;$((RANDOM%255))m\nok\n"; $sudo dpkg --configure -a; 
printf %b "\e[H\e[J\e[38;5;$((RANDOM%255))m\nok\n"; $sudo apt clean; 
printf %b "\e[H\e[J\e[38;5;$((RANDOM%255))m\nok\n"; $sudo apt autoclean; 
printf %b "\e[H\e[J\e[38;5;$((RANDOM%255))m\nok\n"; $sudo apt remove; 
printf %b "\e[H\e[J\e[38;5;$((RANDOM%255))m\nok\n"; $sudo apt autoremove; 
printf %b "\e[H\e[J\e[38;5;$((RANDOM%255))m\nok\n"; $sudo apt purge; 
clean; 
[ -z "${PREFIX}" ] && hash sudo 2>/dev/null && sudo="sudo"; 
rr='$((RANDOM%222))'; 
printf %b "\e[H\e[J "; 
# unset IFS; 
# unset appa apap; 
# declare -a appa=($(command ls -p1 $start/install/ap|grep -v "*/")); declare -a apap; 
# $sudo apt install -y openssh-server; 
# $sudo apt install -y micro;  
# $sudo apt install -y cron; 
# $sudo apt install -y cronie; 
# $sudo apt install -y gnupg; 
# $sudo apt install -y gh; 
# $sudo apt install -y git; 
# $sudo apt install -y fzf; 
# $sudo apt install -y bat; 
# $sudo apt install -y batcat; 
# $sudo apt install -y bsdmainutils; 
# $sudo apt install -y mediainfo
# $sudo apt install -y chafa; 
# $sudo apt install -y lsb-release; 
# $sudo apt install -y btop; 
# unset appa done; appa=($(ls -1p $HOME/zz/setup/ap|grep -v '/'|fzf -m -i --cycle --bind 'q:abort' --preview '$sudo apt show {} 2>/dev/null' --preview-window 'right,60%,noborder')); 
####
. $HOME/zz/setup/fzf.sh; 
unset appa done; appa=($(ls -1p $HOME/zz/setup/ap|grep -v '/'|fzf -m -i --cycle --preview 'printf %b "\e[1;90m"; $sudo apt show {} 2>/dev/null | sed -e "s/Installed-Size.*/\x1b[4;95m&\x1b[0;190m/" -e "s/Depends/\x1b[4;94m&\x1b[0;1;90m/"' --preview-window "right,$((COLUMNS-28)),noborder" --border 'none' --bind 'q:abort,a:toggle-all' --info 'inline' --header 'kk' --color 'preview-bg:0,bg:234' --wrap word --no-unicode)); 
####
for i in ${appa[*]}; do rr="\e[38;5;$((RANDOM%222+22))m"; hash $i && printf %b "\n$i -- installed \n" || $sudo apt install -y $i && done+=("$rr$i"); printf %b "\ec\e[0m\e[96m --\e[0m installed: ${done[*]} \n\n"; done; printf %b "\ec\n\n\e[0m\e[96m --\e[0m installed: \n\e[7m${done[*]}\e[0m\n\n";
#$

# printf %b "\ec\e[H${apap[*]}\e[0m -- Installing \n\e[J"; 
# printf %b "\e[4H\e[J\e[0m -- \e[48;5;${rr}m ${appa[i]} \e[0m -\e[555b\b\n\e[38;5;${rr}m "; 

# for i in ${appa[*]}; do rr="$((RANDOM%222))"; $sudo apt install -y $i --assume-yes && apap+=(\e[38;5;${rr}m$i}); printf %b "\e[H${apap[*]}\e[0m installed\e[J"; sleep .1; done; $sudo apt -y autoremove; 
# printf %b "\e[4H\e[0m -- \e[48;5;${rr}m installed \e[0m --\n\e[38;5;${rr}m \n\e[0m"; 
# printf %b "${apap[*]}\n\n\e[0m -- \e[48;5;82m\e[1;90m DONE \e[0m --\n\n"; 
sleep 1; 
####
## apt install -y autoconf libevent ncurses pkg-config automake; 
## mkdir $HOME/gh 2>/dev/null; cd $HOME/gh; gh repo clone tmux/tmux
####
