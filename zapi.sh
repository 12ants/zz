#!/usr/bin/env bash
## load env api keys
gpg -d ${HOME}/zz/zapi.gpg | tee ${HOME}/zapi.env; 
green='\e[92m'; re='\e[0m'; 
grep 'zapi.env' ${HOME}/.bashrc || printf %b "\n. ${HOME}/zapi.env 2>/dev/null && echo -e ${HOME}/zapi.env ${green}loaded${re}\n" >> ${HOME}/.bashrc;  
