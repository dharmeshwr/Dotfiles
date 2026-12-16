# zmodload zsh/zprof   

ZCONF=$HOME/.config/zsh

# order matters: plugins.zsh must stay last 
for f in env ls options completion aliases functions prompt title plugins; do
    [[ -r $ZCONF/$f.zsh ]] && source $ZCONF/$f.zsh
done
unset f

# machine-local stuff that shouldn't go in git
[[ -r $ZCONF/local.zsh ]] && source $ZCONF/local.zsh

# zprof
