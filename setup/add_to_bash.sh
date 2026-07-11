#!/bin/bash
## install tmux config 
grep -qm1 "~/zz/new.sh" ~/zz/new.sh||printf %b "\n. ~/zz/new.sh; \n" >> ~/.bashrc; 
