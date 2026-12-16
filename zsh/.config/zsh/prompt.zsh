# ─── Prompt ───────────────────────────────────────────────────────────────────
# Pure-zsh prompt. Git + language versions are computed in a
# background subshell (zle -F), so the prompt draws instantly and fills in.
#
#   (blank line)
#   user at host in repo/src on 󰘬 main !? ⇡1 +12 -3       󰎙 v20.1.0  03:14 PM
#                                                         ✦1 took 4s
#
# Icons are written as \u escapes so they can't get lost when editing.

zmodload zsh/datetime
autoload -Uz add-zsh-hook

# cendre palette
typeset -gA _pc=(
    fg     '#e6d5c2'
    muted  '#73665b'
    orange '#ea9875'
    yellow '#fcba81'
    blue   '#a09384'
    red    '#d1766e'
    amber  '#f4a21c'
    green  '#99af6b'
    aqua   '#4e89a2'
    add    '#b8bb26'
    del    '#ea6962'
)

# nerd font icons
typeset -gA _pi=(
    arrow   $'\uf432'
    branch  $'\U000f062c'
    node    $'\U000f0399'
    python  $'\ue235'
    rust    $'\ue7a8'
    go      $'\ue627'
    php     $'\ue608'
    java    $'\ue256'
    c       $'\ue61e'
)

typeset -g  _p_git= _p_lang= _p_fd= _p_start= _p_took=
typeset -gA _p_vcache   # "<binary>:<dir>" -> version, so tools run once per dir

# ─── Git (background) ─────────────────────────────────────────────────────────
_p_git_info() {
    REPLY=
    local gitdir
    gitdir=$(git rev-parse --git-dir 2>/dev/null) || return

    local line head oid ab xy state
    local -i ahead=0 behind=0 staged=0 modified=0 deleted=0 renamed=0 \
             untracked=0 conflicted=0 stashed=0

    while IFS= read -r line; do
        case $line in
            '# branch.head '*) head=${line#\# branch.head } ;;
            '# branch.oid '*)  oid=${line#\# branch.oid } ;;
            '# branch.ab '*)   ab=${line#\# branch.ab }
                               ahead=${${ab%% *}#+}; behind=${${ab##* }#-} ;;
            '# stash '*)       stashed=1 ;;
            '? '*)             untracked=1 ;;
            'u '*)             conflicted=1 ;;
            [12]' '*)
                xy=${line[3,4]}
                [[ $line == 2* ]] && renamed=1
                [[ ${xy[1]} != . ]] && staged=1
                [[ ${xy[2]} == M ]] && modified=1
                [[ ${xy[2]} == D || ${xy[1]} == D ]] && deleted=1
                ;;
        esac
    done < <(git status --porcelain=v2 --branch --show-stash 2>/dev/null)

    [[ $head == '(detached)' ]] && head=${oid[1,7]}

    if   [[ -d $gitdir/rebase-merge || -d $gitdir/rebase-apply ]]; then state=REBASING
    elif [[ -f $gitdir/MERGE_HEAD ]];       then state=MERGING
    elif [[ -f $gitdir/CHERRY_PICK_HEAD ]]; then state=CHERRY-PICKING
    elif [[ -f $gitdir/REVERT_HEAD ]];      then state=REVERTING
    elif [[ -f $gitdir/BISECT_LOG ]];       then state=BISECTING
    fi

    local st=
    (( conflicted )) && st+='='
    (( stashed ))    && st+='#'
    (( deleted ))    && st+='✘'
    (( renamed ))    && st+='»'
    (( modified ))   && st+='!'
    (( staged ))     && st+='+'
    (( untracked ))  && st+='?'
    if   (( ahead && behind )); then st+=' ⇕'
    elif (( ahead ));           then st+=" ⇡$ahead"
    elif (( behind ));          then st+=" ⇣$behind"
    fi

    local stat add= del=
    stat=$(git diff --shortstat HEAD 2>/dev/null)
    [[ $stat =~ '([0-9]+) insertion' ]] && add=$match[1]
    [[ $stat =~ '([0-9]+) deletion' ]]  && del=$match[1]

    REPLY="%F{${_pc[muted]}} on %F{${_pc[green]}}${_pi[branch]} ${head//\%/%%}"
    [[ -n $state ]] && REPLY+=" %F{${_pc[red]}}($state)"
    [[ -n $st ]]    && REPLY+=" %F{${_pc[amber]}}$st"
    [[ -n $add ]]   && REPLY+=" %F{${_pc[add]}}+$add"
    [[ -n $del ]]   && REPLY+=" %F{${_pc[del]}}-$del"
    REPLY+='%f'
}

# ─── Languages (background) ───────────────────────────────────────────────────
# _p_has <files/globs...> : true if any exists in the current directory
_p_has() {
    local f m
    for f; do
        m=( ${~f}(N[1]) )
        (( $#m )) && return 0
    done
    return 1
}

# _p_version <tool> <cmd...> : REPLY = version (cached per binary + dir)
typeset -ga _p_newv
_p_version() {
    setopt localoptions extendedglob
    local bin=${commands[$1]}; shift
    REPLY=
    [[ -n $bin ]] || return 1
    local key="$bin:$PWD"
    if (( ${+_p_vcache[$key]} )); then
        REPLY=${_p_vcache[$key]}
    else
        local out=$("$@" 2>&1)
        [[ $out =~ '([0-9]+\.[0-9]+(\.[0-9]+)?)' ]] && REPLY="v$match[1]"
        _p_newv+=("V"$'\t'"$key"$'\t'"$REPLY")
    fi
    [[ -n $REPLY ]]
}

_p_lang_info() {
    setopt localoptions extendedglob
    local out= f
    _p_seg() { out+=" %F{$1}$2 $3%f" }

    if _p_has '*.c' '*.h'; then
        _p_version cc cc --version && _p_seg ${_pc[blue]} ${_pi[c]} $REPLY
    fi
    if _p_has Cargo.toml '*.rs'; then
        _p_version rustc rustc --version && _p_seg ${_pc[orange]} ${_pi[rust]} $REPLY
    fi
    if _p_has go.mod go.work '*.go'; then
        _p_version go go version && _p_seg ${_pc[aqua]} ${_pi[go]} $REPLY
    fi
    if _p_has package.json .nvmrc .node-version node_modules '*.(js|mjs|cjs|ts|mts|cts)'; then
        _p_version node node --version && _p_seg ${_pc[green]} ${_pi[node]} $REPLY
    fi
    if _p_has composer.json '*.php'; then
        _p_version php php -r 'echo PHP_VERSION;' && _p_seg ${_pc[amber]} ${_pi[php]} $REPLY
    fi
    if _p_has pom.xml build.gradle build.gradle.kts '*.java'; then
        _p_version java java -version && _p_seg ${_pc[red]} ${_pi[java]} $REPLY
    fi
    if [[ -n $VIRTUAL_ENV ]] || _p_has pyproject.toml requirements.txt setup.py Pipfile .python-version '*.py'; then
        local py=python; (( $+commands[python] )) || py=python3
        if _p_version $py $py --version; then
            [[ -n $VIRTUAL_ENV ]] && REPLY+=" (${VIRTUAL_ENV:t})"
            _p_seg ${_pc[blue]} ${_pi[python]} $REPLY
        fi
    fi

    REPLY=$out
}

# ─── Async plumbing ───────────────────────────────────────────────────────────
_p_worker() {
    _p_newv=()
    _p_git_info;  print -r -- "G"$'\t'"$REPLY"
    _p_lang_info; print -r -- "L"$'\t'"$REPLY"
    (( $#_p_newv )) && print -rl -- $_p_newv
}

_p_async_done() {
    local fd=$1 line rest
    while IFS= read -r -u $fd line; do
        case $line in
            G$'\t'*) _p_git=${line#G$'\t'} ;;
            L$'\t'*) _p_lang=${line#L$'\t'} ;;
            V$'\t'*) rest=${line#V$'\t'}; _p_vcache[${rest%%$'\t'*}]=${rest#*$'\t'} ;;
        esac
    done
    zle -F $fd
    exec {fd}<&-
    _p_fd=
    _p_render
    zle reset-prompt
}

_p_async_start() {
    if [[ -n $_p_fd ]]; then
        zle -F $_p_fd 2>/dev/null
        exec {_p_fd}<&-
    fi
    exec {_p_fd}< <(_p_worker)
    zle -F $_p_fd _p_async_done
}

# ─── Rendering ────────────────────────────────────────────────────────────────
# _p_dir : REPLY = path for the prompt. Inside a git repo: the repo folder and
#   its children (~/code/app/src/lib -> app/src/lib). Elsewhere: last 3 parts.
#   Walks up looking for .git, so no subprocess.
_p_dir() {
    local real=${PWD:A} d=${PWD:A}   # resolve symlinks, like git does
    while [[ $d != / && -n $d ]]; do
        if [[ -e $d/.git ]]; then
            REPLY=${d:t}${real#$d}
            REPLY=${REPLY//\%/%%}
            return
        fi
        d=${d:h}
    done
    REPLY='%3~'
}

_p_render() {
    setopt localoptions extendedglob
    _p_dir
    local left="%F{${_pc[yellow]}}%n%F{${_pc[muted]}} at %F{${_pc[fg]}}%m%F{${_pc[muted]}} in %F{${_pc[orange]}}${REPLY}${_p_git}%f"
    local right="${_p_lang}"$'%{\e[2m%}'"%F{${_pc[fg]}} %D{%I:%M %p}%f"$'%{\e[22m%}'

    # visible width = expanded prompt minus ANSI escapes
    local l=${(%)left} r=${(%)right}
    l=${l//$'\e'\[[0-9;]#m/}
    r=${r//$'\e'\[[0-9;]#m/}
    local -i pad=$(( COLUMNS - ${(m)#l} - ${(m)#r} ))
    (( pad < 1 )) && { pad=0; right= }

    PROMPT=$'\n'"${left}${(l:$pad:: :)}${right}"$'\n'"%B%(?.%F{${_pc[fg]}}.%F{${_pc[red]}})${_pi[arrow]}%f%b "
    RPROMPT="%(1j.%F{${_pc[fg]}}✦%j%f .)${_p_took}"
}

# ─── Hooks ────────────────────────────────────────────────────────────────────
_p_preexec() { _p_start=$EPOCHREALTIME }

_p_precmd() {
    _p_took=
    if [[ -n $_p_start ]]; then
        local -i ms=$(( (EPOCHREALTIME - _p_start) * 1000 ))
        _p_start=
        if (( ms >= 2000 )); then
            local -i s=$(( ms / 1000 )) h m
            h=$(( s / 3600 )); m=$(( s % 3600 / 60 )); s=$(( s % 60 ))
            local d
            if   (( h )); then d="${h}h ${m}m ${s}s"
            elif (( m )); then d="${m}m ${s}s"
            else               d="${s}s"
            fi
            _p_took="%F{${_pc[muted]}}took %F{${_pc[blue]}}$d%f"
        fi
    fi
    _p_render
    _p_async_start
}

_p_chpwd() { _p_git= _p_lang= }   # don't show the old dir's info after cd

add-zsh-hook preexec _p_preexec
add-zsh-hook precmd  _p_precmd
add-zsh-hook chpwd   _p_chpwd

# recompute the right-aligned part when the window is resized
TRAPWINCH() { _p_render; zle && zle reset-prompt }

PROMPT2="%F{${_pc[muted]}}∙%f "
ZLE_RPROMPT_INDENT=0
