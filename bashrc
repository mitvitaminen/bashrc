
# ~/.bashrc: executed by bash(1) for non-login shells.
# see /usr/share/doc/bash/examples/startup-files (in the package bash-doc)
# for examples

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth

# append to the history file, don't overwrite it
shopt -s histappend

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=1000
HISTFILESIZE=2000

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize

# If set, the pattern "**" used in a pathname expansion context will
# match all files and zero or more directories and subdirectories.
#shopt -s globstar

# make less more friendly for non-text input files, see lesspipe(1)
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

unset color_prompt force_color_prompt

export XTERM=xterm-256color

BLU=$(tput bold setaf 27; tput setab 232)
GRE=$(tput bold setaf 118; tput setab 232)
RED=$(tput bold setaf 160; tput setab 232)
YEL=$(tput bold setaf 178; tput setab 232)
UL=$(tput smul)
NL=$(tput rmul)
RES=$(tput sgr0)
EER=$'\u279F'
GLI=$'\u2600'
LAM=$'\u03BB'
POF=$'\u3011'
PRO=$'\u00A2'
SUF=$'\u3010'
PS1="\[$RED\]$EER$EER$EER\[$GRE\] \A \[$RED\]$EER$EER$EER \[$YEL\]$USER\[$GRE\]@\[$YEL\]$HOSTNAME\n\[$RED\]$EER$EER\[$GRE\]$SUF\[$YEL$UL\]\w\[$NL$GRE\]$POF \[$BLU\]$LAM \[$YEL\]$GLI \[$GRE\]$PRO\[$RES\] "

if [ -f "$HOME/.bash-git-prompt/gitprompt.sh" ]; then
    GIT_PROMPT_ONLY_IN_REPO=1
    source "$HOME/.bash-git-prompt/gitprompt.sh"
fi

# enable color support of ls and also add handy aliases
test -r $dc && eval "$(dircolors  $dc)"
alias ls='ls --color=auto'
alias grep='grep --color=auto'

# colored GCC warnings and errors
export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi


eval "$(mise activate bash)"

export PATH=$PATH:$HOME/Apps/eclipse/:$HOME/Apps/REAPER/
