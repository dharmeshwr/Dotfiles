# ─── Window title ─────────────────────────────────────────────────────────────
#   idle:     repo › sub/dir · branch      (outside git: last 2 parts of the path)
#   running:  ✎ file — repo   ⎇ git … — repo   ⇄ host   ▸ cmd — repo
#   failed:   ✗ in front until a command succeeds
# No subprocesses: the repo and branch are read straight from .git.

autoload -Uz add-zsh-hook

typeset -g _t_failed=0 _t_ran=0

_t_set() { print -rn -- $'\e]0;'"$1"$'\a' }

# _t_where : REPLY=(project place branch) for $PWD
_t_where() {
    local real=${PWD:A} d=${PWD:A} gd head
    while [[ $d != / && -n $d ]]; do
        if [[ -e $d/.git ]]; then
            gd=$d/.git
            if [[ -f $gd ]]; then          # worktree / submodule: "gitdir: <path>"
                IFS= read -r gd < $gd; gd=${gd#gitdir: }
                [[ $gd = /* ]] || gd=$d/$gd
            fi
            IFS= read -r head < $gd/HEAD 2>/dev/null
            if [[ $head = 'ref: refs/heads/'* ]]; then head=${head#ref: refs/heads/}
            else                                       head=${head[1,7]}
            fi
            local sub=${real#$d}; sub=${sub#/}
            [[ $sub = */*/* ]] && sub=${sub:h:t}/${sub:t}    # keep last 2 parts
            reply=("${d:t}" "${d:t}${sub:+ › $sub}" "$head")
            return
        fi
        d=${d:h}
    done
    reply=("${PWD:t}" "${(%):-%2~}" "")
    [[ $PWD = $HOME ]] && reply[1]='~'
}

_t_precmd() {
    local ex=$?
    (( _t_ran )) && _t_failed=$(( ex != 0 && ex != 130 ))   # ^C isn't a failure
    _t_ran=0
    _t_where
    local t=$reply[2]
    [[ -n $reply[3] ]] && t+=" · $reply[3]"
    (( _t_failed )) && t="✗ $t"
    _t_set "$t"
}

_t_preexec() {
    _t_ran=1
    local -a w=(${(z)2})                    # alias-expanded, so nv -> nvim
    while [[ $w[1] = (sudo|command|builtin|nocorrect|noglob|time|*=*) ]]; do shift w; done
    local cmd=${1%%$'\n'*} t
    (( ${#cmd} > 30 )) && cmd="${cmd[1,29]}…"
    _t_where
    case ${w[1]:t} in
        nvim|vim|vi|nano|hx|code|micro)
            local f=${w[-1]:t}; (( $#w > 1 )) || f=${w[1]}
            t="✎ $f - $reply[1]" ;;
        git|lazygit|tig|gh)  t="⎇ $cmd - $reply[1]" ;;
        ssh|mosh)            t="⇄ ${w[-1]}" ;;
        *)                   t="▸ $cmd — $reply[1]" ;;
    esac
    _t_set "$t"
}

# run first, so $? is still the last command's status
precmd_functions=(_t_precmd ${precmd_functions:#_t_precmd})
add-zsh-hook preexec _t_preexec
