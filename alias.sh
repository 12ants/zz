#!/usr/bin/env bash
# alaaaaais
# [ -z "$PREFIX" ] && sudo=sudo; 
# c2='\e[96m --\e[0m'; re='\e[0m'; gt=""; 
####
####
alias untar='tar -xvf'; 
alias zz='cd $HOME/zz; pwd; ls --color=always -pugl'; 
alias zapi='. "${HOME}/zz/zapi.sh"'; 
alias zz.update_zz='apto'; 
alias tmpcpu='cat ~/logs/t1'; 
####
####
unset -f hh 2>/dev/null; 
alias hh='HISTTIMEFORMAT='%y-%m-%d%t%H:%M:%S%t'; history -as "$(history|tac|fzf --wrap-sign "" --wrap --height "5%" --with-nth "4.." --accept-nth "4.."  --info inline --info-command "echo {3,2,1}")"; unset HISTTIMEFORMAT'; 
# alias kk='fmt -g 66|col -xb|bat -pfljava --theme DarkNeon'; 
# alias note='gh gist edit 8096c8b7823e461d170339f63b611645'; 
alias zztop='ps -aux --sort="%mem"|tail -n12|bat -ppfljs|fzf'; 
alias zzlan='~/zz/s/zz.localan.sh'; 
alias kkkk='col -xb|fmt --split-only --width=$((COLUMNS - 2)) --goal=66 --uniform-spacing --tagged-paragraph|bat -pfljava --theme TwoDark'; 
alias dev='npx vite --host --port 7777'; 
alias psps='ps ao %mem,%cpu,etime,s,tty,user,stat,comm,exe --sort %mem|tail -n5|column --table --table-columns-limit 8 --table-columns %mem,%cpu,etime,s,tty,user,stat,comm|bat -ppflc#'; 
# alias dev='npm run dev'; 
# alias rep="reset -Q; IFS=$'\n\t '; . $PREFIX/share/bash-completion/bash_completion"; 
alias cccc='crontab -e'; 
alias zz.find.phone='ssh -p 8022 aa@192.168.0.19 "mpv $HOME/zz/m/money.mp3"'
alias zz.gh_release_dl='gh release download "$(gh release list --limit 1|tail -n1|tr -s " \t" " "|cut -f1 -d" ")"'; 
alias zz.alias='$EDITOR ~/88/alias.sh'; 
alias zz.disk='$sudo fdisk -lL=always|grep -vwE "sectors|Sector|I/O"|cut -f2- -d'; 
alias env='env|sort|k'; 
alias gh_release_download='mkdir ./rel; ghrel="$(gh release list|sed -n 2p|tr -s " \t" " "|cut -f1 -d" ")"; gh release download $ghrel --dir ./rel'; 
alias antsup='ssh aa@ants.ftp.sh "sudo apt update; sudo apt upgrade; sudo reboot"'; 
# alias ssss='ssss.sh -sl4|grep -vE "UNCONN"|tr -s " " " "|cut -f1,2,5 -d" "|column --table --output-separator " : "|bat -ppfld'; 
alias neew='clear; . crons/hour.sh; printf %b "\e[12B"; new'; 
alias ss='read -eri "sudo $(tail -n1 $HISTFILE)" kk; eval "$kk"'; 
alias ssup='history -s "$(printf %b "sudo "; tail -n1 "$HISTFILE")"; history -w; read -ei "$(tail -n1 "$HISTFILE")" "ssss" && ${ssss} || echo ok; '; 
alias zz.gitstats='[ -e $PWD/.git ] && (printf %b "$(git status --short| bat -ppfld --theme Coldark-Dark)\n");';
alias zz.choose_logins_screen='
printf %b "$re\n\n\n\n\n\e[4A"; 
systemctl get-default; 
printf %b "\n $c2 [\e[94mg\e[0m]raphical / [\e[95mt\e[0m]erminal "; 
read -en1 "gt"; 
case $gt in 
g) sudo systemctl set-default graphical.target;; 
t) sudo systemctl set-default multi-user.target;; 
*) return 1;; esac; 
'
# alias weather='curl -L "wttr.in/stockholm?format=4"'; 
# alias wtr='gum style --border normal --border-foreground "#25554b" --padding "1 2" --margin "1 2" "$(weather -s)"'; 
alias fig='figfonts'; 
alias start='sudo lightdm'; 
alias la='lsd -l --icon never --group-directories-first --classify --total-size -a --blocks user,size,date,name --date +%H:%M:%S'
alias zzpp='
printf %b "updating [$zz] .";	
cd $HOME/zz; 
git add ./ &>/dev/null; 
printf %b ".";	
git pull -q; 
printf %b ".";	
git commit -a -m "${USER}_${modo//\ /}_$(date)" &>/dev/null; 
printf %b ".";	
git pull -q; 
printf %b ".";
git push -q; 
printf %b ".";	
cd $OLDPWD; 
printf %b " done\n";	
'; 
alias bb='if [ "$PREFIX" ]; then \
tmux display-popup -E -w 100% -h 100% -b none "htop"; else \
tmux display-popup -E -w 100% -h 100% -b none "sudo btop"; fi '
alias qb='ssh aa@ants.ftp.sh "qbittorrent-nox -d" && xdg-open https://qb.aeniks.com'; 
alias l='cd $(lf -print-last-dir)'; 
# alias l='lf -last-dir-path $HOME/logs/ll.log; cd $(cat $HOME/logs/ll.log) '
alias jacketts='/home/aa/gh/jackett/jackett &'
#alias uu="tmux split-window -l 44% -e sudo='$sudo' 'hash nala||$sudo apt install nala -y &>/dev/null; $sudo nala update; $sudo nala upgrade -y; '"; 
alias upup='$sudo apt update; $sudo apt upgrade -y; zz.update_zz'; 
# alias u2='tmux split-window -l "44%" -e "sudo=$sudo" -v '$sudo apt update 2>/dev/null|bat -ppflzig --theme=DarkNeon; printf %b "\n\n\n\n\e[96m"; $sudo apt upgrade -y; $sudo apt autoremove -y; printf %b "\n\e[0;46m\n\n\n\n -- done\n\n\n\n\e[0m\n"; read -n1 "kk"; ';'; 
alias terminow='printf %b "\e[2m" && $zz/i/ascii/2a.sh |sed -e "s/[/\()_.·\=\^\x27O~-]/\x1b[2m&\x1b[m/g"'; 
##########
alias ffff='hash fastfetch 2>/dev/null && fastfetch --percent-type 2 --logo-position right --logo-padding 2 --bar-border-right "" --bar-border-left "" --disable-linewrap || neofetch 2>/dev/null || (uname --kernel-name --kernel-release --operating-system --processor; printf %b "$SHELL($-) $TERM_PROGRAM $TERM\n$LOGNAME $HOSTNAME $HOME\n")|column --table|bat -ppfljs'; 
alias mm='micro'; 
alias upwords='rsync aa@ants.ftp.sh:/home/aa/logs/words/up -avP --mkpath ~/'; 
# alias yno='nyo'; 
alias zz='cd $HOME/zz; git status'; 
# alias zz='col -b|tr -s "\n\t " "\n\t "|bat -pfljava --pager "more"'; 
alias f='fzf'; 
#[ -e $PREFIX/bin/fastfetch ] && fastfetch || neofetch || return 0'; 
# alias f='fff; cd $(cat $HOME/.cache/fff/.fff_d)'; 
alias sshaa='mosh -P 2222 aa@ants.ftp.sh||ssh -p 2222 aa@ants.ftp.sh'; 
alias zz.moshants='sshaa'; 
alias zz.path='$EDITOR $HOME/.config/path.sh; '; 
alias path_change='$EDITOR $HOME/.config/path.sh; '; 
alias patchshow='echo $PATH |tr ":" "\n"|batcat -ppf --language perl --theme OneHalfDark'; 
# export LESS='-R --file-size --use-color  --incsearch --prompt="(%T) [/]search [n]ext-match [p]rev-match ?f%f .?n?m(%T %i of %m) ..?lt %lt-%lb?L/%L. :byte %bB?s/%s.  .?e(END)  ?x-  Next\:   %x.:?pB  %pB\%..%t "'; 
alias mmmmmm='printf -b "\n\n\e[A ip: "; read -rp " " -i "192.168.0." ppii;  ssh -p 8022 192.168.0.${ppii} "mpv ~/zz/media/money.mp3"'; 
alias sd='cd /sdcard';
alias mm='$EDITOR '
alias qq='cd .. ';
alias rr='sudo -s';
alias k='col -xb|tr -s "\n" "\n"|bat -pfljava'; 
alias re='reset -Q; exec bash;'; 
# alias ll='ls -l --group-directories-first -tr'; 
# alias ll='lsd -l --extensionsort --group-directories-first -tr'; 
alias ll='ls -hk -Gltr --color=always'; 
alias ipme='wget https://icanhazip.com -qLO-'; 
alias quotesfortune='fortune $s|tr -s "\t" " "'
alias reloadbash='clear; exec bash '; 
alias sd2='cd /storage/B371-E27C'; 
alias figz='figlist=($(figlist|batcat -pp --line-range 4:|head -n-5)) '; 
alias gpg='gpg --pinentry loopback';
# alias ff='[ -e $PREFIX/bin/fastfetch ] && fastfetch || neofetch'
alias ipme4='curl https://icanhazip.com -s4'; 
alias no='printf "\e[?25h\e[0m"; tmux set mouse on 2>/dev/null; reset -I 2>/dev/null;'
alias r='ranger --choosedir=$HOME/logs/path; cd $(cat $HOME/logs/path)'; 
alias l='lf -config $HOME/.config/lf/lfrc -last-dir-path $HOME/logs/ll.log; cd $(cat $HOME/logs/ll.log); '; 
alias kat='bat -pfld|less'; 
# alias kk='bat -pflzig'; 
# alias kk='bat -ppflzig $(tmux set-option mouse off; )|less; tmux set-option mouse on; '; 
alias iiii='$EDITOR $HOME/.inputrc; echo gg; exec bash; '
# alias speed='speedtest --bytes --no-upload 2>/dev/null || speedtest-go --unit=decimal-bits --no-upload || speedtest-cli 2>/dev/null; '
########
# alias zz.setup_nvm='. $start/config/nvm.sh'
# alias zz.nvm_init='export NVM_DIR="$([ -z "${XDG_CONFIG_HOME-}" ] && printf %s "${HOME}/.nvm" \
# || printf %s "${XDG_CONFIG_HOME}/nvm")"; [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"; ';
# alias logs='cd $HOME/logs'; 
# alias zz.nvm_init2='[ -s "$NVM_DIR/nvm.sh" ]&& . "$NVM_DIR/nvm.sh";
# [ -s "$NVM_DIR/bash_completion" ]&& . "$NVM_DIR/bash_completion"'
# NVM_DIR="$HOME/.nvm"; 
#######

# alias dfree2='printf %b "\e[0;2m$(df -h|head -n1|tr -s " " "\t"|batcat --theme=Nord -ppflc++; )\e[0;1m\n"; df="/dev"; [ $PREFIX ]&& df="/dev/fuse"; df -h|tr -s " " "\t"|grep -v "100%"|grep -v "tmpfs"|grep -v "none"|grep -v "run"|grep -v "efivars"|grep -v "boot"|grep -v loop|grep -e "$df"|batcat --theme=Dracula -ppflc++';
########
alias tldr='man -s tldr'; 
# unalias zz.info 2>/dev/null; 

#
# 12info() { local FZF_DEFAULT_OPTS="-m -i --cycle --ansi --inline-info --bind "q:abort" --height "~99%" --color "list-bg:233" --highlight-line"; lsw="$((COLUMNS - $(ls -w2 $HOME/88/i|wc --max-line-length) - 4))";in12=$HOME/88/i/$(ls -w2 $HOME/88/i|fzf --preview "bat -ppfljava $HOME/88/i/{}" --preview-window "noborder,right,${lsw},wrap" --wrap-sign "" --bind "o:execute(tmux display-popup -w 98% -h 98% -E 'micro $HOME/88/i/{}')";) && case ${in12:(-2)} in md) glow $in12;; *) bat -pf $in12;; esac || echo gg; }; 

# fzf --bind 'focus:transform-header:file --brief {}'


# Integration with ripgrep
alias fzfrg='\
RG_PREFIX="rg --column --line-number --no-heading --color=always --smart-case "; 
INITIAL_QUERY="foobar"; 
FZF_DEFAULT_COMMAND="$RG_PREFIX '$INITIAL_QUERY'"; 
fzf --bind "change:reload:$RG_PREFIX {q} || true" --ansi --disabled --query "$INITIAL_QUERY"; '; 


                  



alias zz.info='bbbb="$(ls="$(ls $zz/i -1|col|wc --max-line-length)"; ls -1 $zz/i|fzf --preview "bat -pf $zz/i/{} 2>/dev/null||ls $zz/i/{}" --preview-window "right,$((COLUMNS-ls-8))" --border none --marker="|" -i -m --cycle --ansi --no-unicode --color "bg:0,bg+:12")"; [ $bbbb ]&& bat -pf $zz/i/$bbbb'; 
alias zz.info_tput='batcat -pf "$zz/i/tput.nfo"; ';
alias zz.info_ansi='batcat -pf "$zz/i/ansi.md"; ';
alias zz.info_bash='batcat -pf "$zz/i/bash.md"; '; 
alias zz.tmux_on='chmod 775 $HOME/.config/tmux_state; echo "on!"';
alias zz.tmux_off='chmod 600 $HOME/.config/tmux_state; echo "off!"';
alias zz.edit-alias='$EDITOR ~/start/alias.sh'
alias zz.edit-termux='$EDITOR ~/.termux/termux.properties'
alias zz.edit-input='$EDITOR ~/.inputrc'
alias zz.edit-lf='$EDITOR ~/.config/lf/lfrc'
alias zz.edit-bashrc='$EDITOR ~/.bashrc'
alias zz.edit-tmuxlocal='$EDITOR ~/.tmux.conf.local'
alias zz.edit-anews_start='$EDITOR ~/start/anew.sh'
alias zz.mems='gum style --border normal --border-foreground 24 --padding "0 1" "$(free -h|sed -e "1s/\ \ \ \ \ /RAM: /" -e "2,3s/i/b/g"|column --table --table-right 2-9 --output-separator "   "|batcat -ppflc++ --theme Visual\ Studio\ Dark+ )"'; 

####
alias coolors='echo; for i in $(seq --equal-width 255); do printf "\e[48;5;${i}m ${i} \e[7m\e[30m ${i} \e[0m"; done; '; 
####
alias push='git add --all; git commit --all -m $(id -nu; date +%F_%H_%M); git push -v|batcat -ppflzig'
# alias pp='push'
alias pp='git add ./; git commit -a -m "${USER}_${modo//\ /}_$(date)" -v; git pull --verbose; git push --verbose; ls --color=always -trAp --group-directories-first'; 
alias pull='git pull --verbose'
alias pppp='git pull|batcat -ppflzig'; 
alias uuuu='$sudo apt update 2>/dev/null| \
bat -ppflzig --theme=Nord; $sudo apt upgrade -y; \
$sudo apt autoremove -y 2>/dev/null | \
bat -ppflc --theme=1337; 
sudo apt update &>/dev/null|tail -n1 > $HOME/logs/aptup.log && \
printf %b "\n -- done\n\n"'; 
# alias uu='uuuu'; 
alias rb='$sudo reboot'; 
open() { [ $PREFIX ] && termux-open $@ || xdg-open $@; }; 
alias open-url='termux-open-url'; 
alias path='$EDITOR ~/.config/path.sh'; 
# alias ff='fastfetch -l small --logo-position top --logo-padding-right 1||neofetch';

alias zz.paint='pa=($(pastel list|sed -n $((RANDOM%139))p)); pan=$(pastel format ansi-8bit $pa;); printf %b "\n$pan\n"; figlet -tWXc -f 3d $pa; printf %b "\n  "; ph=$(pastel format hex $pa;); phs=$(pastel format hsl $pa;); pac=$(pastel complement $pa;); 
printf %b "\e[0m\n  $pa \n  $phs \n  $ph \n";printf %q "  $pan"|tr -d "\\\\";printf %b "\n\n"'

# alias zz.install_cloudpanel.io='echo; (echo; curl -sL https://cloudpanel.io/docs/v2/getting-started/other|html2text|grep -e "curl -sS" -A3 -m1; echo; )|tee $HOME/cloudpanel_installer.sh; chmod 775 $HOME/cloudpanel_installer.sh; printf %b "\n\n\n\n\e[2A"; read -e -n1 -sp "continue? [Y/n] " "ny"; [ $ny ]||. $HOME/cloudpanel_installer.sh; echo "gg"; '; 
# alias tmk='tmux display-popup -w 99% -h 99% -E "echo loading; tmux list-keys|grep -v "copy-mode-vi"|col -xb|tr -s "\n" "\n"|tr -s "\t " " "|pr --omit-header|column --table --table-columns-limit 5 --table-hide 1|sed -e "a--------"|bat -pfljs; "'; 
# alias l='cd $(lf -config $HOME/.config/lf/lfrc -print-last-dir); grep -e "/" \
# "$HOME/.local/share/lf/files" 2>/dev/null'; 
alias tmuxkeys='tmux list-keys|grep -v "copy-mode-vi"|col -xb|tr -s "\n" "\n"|tr -s "\t " " "|pr --omit-header --page-width $((COLUMNS))|column --table --table-columns-limit 5 --table-hide 1|sed -e "a\\\x1b[0m-\x1b[222b"'; 
########
alias hellllo='printf %b "\n\n\n\n\n\n\e[6A\e[?25l"; for i in {1..28}; do printf %b "\e[s\e[38;5;$((RANDOM%229))m \e[s\e[98;5;$((RANDOM%22))m\n"; figlet -o -f sub-zero "hello"; sleep .12; printf %b "\e[u"; done; printf %b "\e[?25h"; printf %b "\n\n" '; 
alias toppo="top -b -n1 -s2 -H -o s,%mem,%cpu,args" 
zz.gh.clone() { 
[ -z "$1" ] && echo && read -rep ' -- repo: ' 'ghc' || ghc="$1"; gh repo clone "$ghc" $HOME/gh/"$ghc"; cd "$HOME"/gh/"$ghc"; ls -lGgp --color=always; }; 
alias zz.info.system='fastfetch -c ~/zz/c/fastfetch/fastfetch66.json'; 

nam() { kk=$(for i in $(seq $(stty size|cut -f2 -d" ")); do printf %b "-"; done); man $@|col -xb|sed -e "s/^[ ]*//g" -e "s/^$/$kk/g"|bat -pfljava --theme DarkNeon; }; 

alias serve_folder='miniserve -u -D -R -U -s date -c monokai ./'; 

alias tmux_new_r='$sudo rm -rf $sudo $PREFIX/tmp/tmux.* 2>/dev/new || $sudo rm rf $PREFIX/var/run/tmux.* 2>/dev/null; tmux'; 
alias deply="npm run deploy" 
alias fd=fdfind
alias psa='ps co %mem,%cpu,s,comm --sort %mem'
alias gh_release_download='gh release download "$(gh release list --exclude-drafts --exclude-pre-releases --limit 1|tail -n1|cut -f1 -d$'"'\t'"')" --pattern="*86_64*" --clobber --dir ./rel && cd ./rel && unzip "$(ls -rt1|tail -n1)"'; 
