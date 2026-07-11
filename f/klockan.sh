#!/usr/bin/env bash
klockan() { 
local PATH="${PATH}:/usr/games"; 
printf %b "\e[?25l"; while :; do printf %b "\ec\e[$((LINES/2-18))B"; ok "$(date +%A)"; printf %b "\e[4A"; ok "$(date +%R)"; gum style --border none --width $((COLUMNS)) --align center --padding "0" --border-foreground 8 "$(gum style --border normal --padding "1 2" --border-foreground 8 "$(\
kolor="$(shuf -en1 31 32 33 34 35 36 91 92 93 95 96)"; while :; do ff="$(fortune)"; [ ${#ff} -lt 155 ] && printf %b "${ff}"|col|fmt -w $((COLUMNS-8)) --split-only|sed -e "s/[\"\'-:.,;?\!]/\x1b[${kolor}m&\x1b[0\;1m/g" && break; done)")"||break; printf %b "\e[?25l"; gum style --align center --width $COLUMNS --border none  "$(gum style --border hidden --border-foreground 0  --padding "1 2" --align center "$([ -d "$HOME/logs/words/w" ] && cat $(shuf -en1 $HOME/logs/words/w/*)|fmt -g 26 --split-only|sed -e "2c\\\x1b[91m--\x1b[0m\x1b[2m" -e "3d" -e "4s/^/\x1b[2m/g" -e "1s/.*/\x1b[44m     &    \x1b[0m/g")")"; 
read -sen1 -t12 kkkk && [ $kkkk ] && printf %b "\e[?25h\ec" && break; done; }; 
#cat $(shuf -en1 $HOME/logs/word/w/*)|sed  
