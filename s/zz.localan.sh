#!/bin/bash
## discover lan w ping & ssh 
localan() { 
local IFS=$' \n\t' ipf="${HOME}/logs/zz/iplocal" c6='\e[96m--\e[0m' c5='    \e[96m--\e[0m'; 
mkdir -p "${ipf}" 2>/dev/null; rm -rf "${ipf}"/* 2>/dev/null;  
####
[ -s "${HOME}/logs/zz/wlan.log" ] && iploc="$(cat ${HOME}/logs/zz/wlan.log)" || iploc="192.168.0.0"; 
# printf %b "\n\n\n\n\e[4A\n\e[96m --\n\e[0m "; 
# read -ep '> ' -i "${wlan[*]}" "iploc"; 
printf %b "\e[96m-\e[${COLUMNS}b\e[0m\n"; 
printf %b "\e[?25l\n\tchecking ips \e[2m\e[28G [\e[mq\e[2m]\e[muit\n"; 
printf %b "\n\n\n\n\e[4A\n"; 
printf %b "\e[?25h\n\n\e[2A$c5 localip::"; read -rep ' ' -i "$iploc" "iploc"; 
# ip -4 n
maxip="${1:-66}"; 
for ip in $(seq 1 ${maxip}); do 
# printf %b "\e[K"; 
if ping -c1 ${iploc%.*}.${ip} &>/dev/null; then 
printf %b "\e[2K\n\e[2K\e[A\e[28G \e[38;5;${ip}m\e[7m ${ip} \e[0m\n\e[K"; 
local ipp="${iploc%.*}.${ip}"; 
touch "${HOME}/logs/zz/iplocal/$ipp"; 
# printf %b "\e[K\n\n$ipp\e[K\e[A\[K|tee $ipfo"; 
nmap ${ipp} --system-dns --open -p 22,8022 2>/dev/null|grep -e "open"|cut -f1 -d"/"|tr -s "\n" " " > "${HOME}/logs/zz/iplocal/${ipp}"; fi & disown; 
printf %b "\e[A\e[K    "; 
# printf %b "\e[K${iploc%.*}.$i";
printf %b "\e[38;5;$((255 - $ip / 2 * $ip / $ip / 2))m${iploc%.*}.${ip}\e[0m\e[K"; 
read -t 0.1 -sen1 "ny"; 
 # && printf %b "\e[K\n"; 
[ $ny ] && printf %b "\n\n\e[?25h" && return 0 && break; 
done; 
# printf %b "${iploc%.*}.$i\n" >> "$ipt"& disown; \
printf %b "\e[?25h";  
# printf %b "\e[0m\e[K\n\n----------------\n\n"; 
# ipends=($(cat $ipt|cut -f4 -d"."; ));
rm ${HOME}/logs/zz/iplocal/$iploc 2>/dev/null; 
iplocal=($(command ls ${HOME}/logs/zz/iplocal; )); 
# iplocall=-($iploc);
# command ls "${HOME}/logs/zz/iplocal"; echo; 
# for ip in ${iplocal[*]}; do (nmap --open $ipp -p 22,8022 --system-dns 2>/dev/null|grep -e "open"|cut -f1 -d"/"|tr -s "\n" " ") > ${HOME}/logs/zz/iplocal/$ipp; done; 
printf %b "\e[?25h"; 

## selection menu 
lomenu() { 
# local IFS=$'\n\t '; 
iplogs=${HOME}/logs/zz/iplocal;
ops=($2); [ "$2" ] || \
ops=($(for i in  $(command ls -1 $iplogs); do [ "$(command ls ${iplogs}/${i} -s|cut -c1-2)" -gt 0 ] && printf %b "$i:$(cat $iplogs/$i)\n"; done));
local prompt="$1" index="0" cur="0" count="${#ops[@]}";  
# ops=($(command ls -1 ${HOME}/logs/zz/iplocal)); 
# local desc=()
for i in "${!ops[*]}"; do echo;echo;echo; done; 
printf %b "\e[${#ops[*]}A"; 
printf "\e[?25l    $c6 \e[4m$prompt\e[0m \n"; ## print prompt
while true; 
do local index="0"; 
for o in ${ops[*]}; ## print option
do if [ "$index" = "$cur" ]; 
then printf %b " \e[96m>\e[0m \e[7m ${o} \e[0m\n"; ## mark & highlight the current option
else printf %b "    ${o} \e[0m\n"; fi; 
(( index++ )); 
done; ## list all options (option list is zero-based)
####
####
read -s -r -n1 key; read -s -n1 -t.0005 bb; read -sr -t.0005 cc; 
[ $cc ] && case $cc in A)key=up;;B)key=down;;C)key=right;;D)key=left;; esac; 
####
case $key in 
up) (( cur-- )); (( cur < 0 ))&& (( cur = 0 ));; 
down) (( cur++ )); (( cur >= count ))&& (( cur = count - 1 ));; 
q) printf %b "\n\n\e[?25h"; return 0; break;; 
*) break;; esac; 
printf %b "\e[2K\e[${count}A"; 
done; 
# go up to the beginning to re-render
printf -v sel "${ops[$cur]}"; 
printf %b "\e[?25h\n\n\e[2A$c5 user:"; read -rep ' ' -i "aa" "user"; 
printf %b "\e[?25h\n\n\e[2A$c5 port:"; read -erp ' ' -i "22" "port"; 
####
printf %b "\e[?25h$c5 connecting to: \e[7m ${user}@${sel} \e[0m\n\n"; 
#### -p $(cat $logs/$o) 
echo; 
sshlatest="${sel/:*/} -l ${user} -p ${port}"; 
# ${sel/*:/}
printf %b "${sshlatest}"|tr -s "\n" " " > $logs/$sel; 
sleep .05; 
# printf %b "ssh ${sshlatest[*]}" >> ~/.bash_history; 
printf %b "\nssh ${sshlatest[@]}";
history -s "ssh ${sshlatest}";
ssh ${sshlatest}; 
}; 
lomenu "open lan ips" && printf %b "\e[96m-\e[${COLUMNS}b\e[0m\n"; 
}; 
# localan; 
# history -a; history -n; 
# history -s "ssh ${sshlatest}"; 
 

# zz.localan; 
