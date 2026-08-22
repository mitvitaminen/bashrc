# custom bash prompt including unicode characters (depending of course on the font) 
# with colors and no ghost prompt jumping all over the place 
# when backspacing or repeat command arrow up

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
POF=$'\u2992'
PRO=$'\u00A2'
SUF=$'\u2991'
PS1="\[$RED\]$EER$EER$EER\[$GRE\] \A \[$RED\]$EER$EER$EER \[$YEL\]$USER\[$GRE\]@\[$YEL\]$HOSTNAME\n\[$RED\]$EER$EER\[$GRE\]$SUF\[$YEL$UL\] \w \[$NL$GRE\]$POF \[$BLU\]$LAM \[$YEL\]$GLI \[$GRE\]$PRO\[$RES\] "
