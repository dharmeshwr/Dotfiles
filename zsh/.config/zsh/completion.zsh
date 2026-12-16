# ─── Completion ───────────────────────────────────────────────────────────────
zmodload zsh/complist
autoload -Uz compinit

_zcache=${XDG_CACHE_HOME:-$HOME/.cache}/zsh
[[ -d $_zcache ]] || mkdir -p $_zcache
_zcomp=$_zcache/zcompdump-$ZSH_VERSION
_stale=( $_zcomp(N.mh+24) )
if (( $#_stale )) || [[ ! -s $_zcomp ]]; then
    compinit -d $_zcomp
else
    compinit -C -d $_zcomp
fi
unset _zcomp _stale

zstyle ':completion:*' menu select                                # arrow-key menu
zstyle ':completion:*' matcher-list 'm:{a-zA-Z-_}={A-Za-z_-}' 'r:|=*' 'l:|=* r:|=*'  # case/hyphen-insensitive, fuzzy-ish
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' special-dirs true                          # complete . and ..
zstyle ':completion:*' squeeze-slashes true
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path $_zcache/compcache
zstyle ':completion:*:descriptions' format '%F{yellow}-- %d --%f'
zstyle ':completion:*:warnings' format '%F{red}-- no matches --%f'
zstyle ':completion:*' group-name ''
zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#) ([0-9a-z-]#)*=01;34=0=01'
zstyle ':completion:*:*:*:*:processes' command 'ps -u $USER -o pid,user,comm -w -w'
unset _zcache

bindkey -M menuselect '^[[Z' reverse-menu-complete
