#!/usr/bin/env bash
aa() { 
##########
##########
local IFS=$' \n\t' ap="${HOME}/logs/ap" c2='\e[0m\e[96m --\x1b[0m'; 
##########
##########
##########
##########
printf %b "\n\n\n\n\n\n\n\e[6A $c2 \e[2mtime since updated filelist: \e[0m"
stat -c %y ${ap}.log | cut -f1 -d"."; 
printf %b " ${c2} dl\e[2m? \e[0;96m"; 
read -sn1 "ny"; 
if [ -z "${ny}" ]; then printf %b "\e[92m ok\e[0;2m \n"; 
$sudo apt list --verbose | tail -n+2 > ${ap}.raw; 
##########
##########
cat ${ap}.raw|sed -e "1~3s/\/.*\w/ =/g" -e "2~3s/$/_._/g"|tr -d "\n"|sed -e "s/_._/\n/g" -e "s/\ \=\]/ \x1b[41m[i]\x1b[0m =/g"|sed -E "/^(lib|golang).*/d"|sed -e "s/\ \=\ /\x1b[2m/g" -e "s/$/\x1b[0m/g" > ${ap}.log; fi; echo; 
##########
##########
##########
apap=($(cat ${ap}.log|fzf --bind "change:first" --preview '$sudo apt show {1} 2>/dev/null|grep -vE "(Version|Source|Maintainer|Pre-Depends|Tag|Suggests|Download-Size|Depends|Recommends|::|Breaks|Replaces|Provides|APT-Manual|Conflicts|Section|Priority)"|bat -ppfljs' --preview-window 'top,40%' --tiebreak=begin,end --accept-nth '{1}' || echo && echo && return 5)) || return 6; 
##########
printf %b "\e[0m\n\n\n\n\e[4A"; 
##########
for i in ${apap[*]}; do printf %b "\e[0m${i}\n"; 
# $sudo apt show ${i} 2>/dev/null|grep -e 'Installed-Size'|cut -f2- -d' '; 
done; echo; 
##########
##########
printf %b "\e[0m\n\n\n\n\e[4A"; 
##########
##########
printf %b " $c2 [\e[2mi\e[0m]nstall / [\e[2mr\e[0m]emove / [\e[2mq\e[0m]uit  "; 
##########
##########
read -sn1 -p ' ' "aa"; 
##########
##########
case $aa in 
i) $sudo apt install ${apap[*]};; 
r) $sudo apt remove -y ${apap[*]};; 
esac; 
##########
##########
printf %b "\n\n\e[A $c2 ok \n\n"; 
##########
##########
}; 
