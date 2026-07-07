#!/usr/bin/env bash
##### battery_stats 
mkdir -pm 775 "$HOME/logs/zz/b" 2>/dev/null; 
[ -n "$PREFIX" ] && termux-battery-status > "$HOME/logs/zz/b/braw.log"; 
[ -z "$PREFIX" ] && cat "$HOME/logs/zz/b/battery.log" > "$HOME/logs/zz/b/braw.log"; 
####
cat ~/logs/zz/b/braw.log|grep -e "percentage"|tr -d 'A-z ,\":' > "$HOME/logs/zz/b/bp.log"; 
cat ~/logs/zz/b/braw.log|grep -e "CAPACITY"|tr -d '=A-z ,\":' >> "$HOME/logs/zz/b/bp.log"; 
####
dk=(028 114 151 152 247 143 220 209 200 196);
# o="$(cat $HOME/logs/zz/b/bp.log)"; 
# printf %b "${oc}" > "$HOME/logs/zz/b/bcolor.log"; 
####
####
# bcolor="$(cat ~/logs/zz/b/bp.log)"; 
####
case ${bcolor} in 0) oc=28;; 1) oc=196;; 2) oc=196;; 3) oc=166;; 4) oc=130;; 5) oc=130;; 6) oc=94;; 7) oc=100;; 8) oc=64;; 9) oc=64;; esac; 
####
bcolor="$(($(cat ~/logs/zz/b/bp.log)/10*4+124-4)) | tee ~/logs/zz/b/bcolor.log)"; 
####
###
# bcharge='\e[1;92m'; cat $HOME/logs/b/battery.log|grep -qe "DISCHARGING" 2>/dev/null && bcharge='\e[0;97m'; 
####
# printf %b '${bcharge}[\e[0m\e[${bcolor}m${bat}${bcharge}]\e[0m ' > $HOME/logs/b/bat.log; 



if [ 0"$(cat $HOME/logs/zz/b/bp.log)" -lt 12 ]; then [ "$PREFIX" ] && termux-tts-speak -s SYSTEM "battery at $(cat $HOME/logs/zz/b/bp.log)%"; fi; 
