# ─── Tiny plugin loader ───────────────────────────────────────────────────────
# plug <github-user/repo> : clone on first use, then source its *.plugin.zsh
# plug-update             : git pull every plugin
ZPLUGDIR=${XDG_DATA_HOME:-$HOME/.local/share}/zsh/plugins

plug() {
    local dir=$ZPLUGDIR/${1:t}
    if [[ ! -d $dir ]]; then
        print -P "%F{blue}plug:%f cloning $1"
        git clone --quiet --depth 1 "https://github.com/$1" "$dir" || return 1
    fi
    local init=( $dir/*.plugin.zsh(N[1]) )
    (( $#init )) && source $init || print -P "%F{red}plug:%f no *.plugin.zsh in $dir"
}

plug-update() {
    local d
    for d in $ZPLUGDIR/*(N/); do
        print -P "%F{blue}${d:t}%f"
        git -C $d pull --ff-only --quiet
    done
    exec zsh
}

# ─── Tools ────────────────────────────────────────────────────────────────────
# fzf: cendre theme
[[ -r ~/.config/fzf/cendre.sh ]] && source ~/.config/fzf/cendre.sh
# fzf key bindings: Ctrl-R history, Ctrl-T files, Alt-C cd
(( $+commands[fzf] )) && source <(fzf --zsh)

# ─── Plugins ──────────────────────────────────────────────────────────────────
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=20
plug zsh-users/zsh-autosuggestions

plug MichaelAquilina/zsh-auto-notify
# auto-notify: use terminal-notifier on macOS (osascript shows the Script Editor icon)
if (( $+commands[terminal-notifier] && $+functions[_auto_notify_message] )); then
    _auto_notify_message() {
        local command="$1" elapsed="$2" exit_code="$3"
        if [[ "$exit_code" -eq 130 ]] && [[ "${AUTO_NOTIFY_CANCEL_ON_SIGINT}" -eq 1 ]]; then
            return
        fi
        local h=$(( elapsed / 3600 )) m=$(( elapsed % 3600 / 60 )) s=$(( elapsed % 60 )) took
        if (( h )); then took="${h}h ${m}m"
        elif (( m )); then took="${m}m ${s}s"
        else took="${s}s"
        fi
        local msg
        if (( exit_code == 0 )); then msg="Finished in $took"
        else msg="Failed (exit $exit_code) after $took"
        fi
        # terminal-notifier drops a title that starts with a ", so keep it plain
        terminal-notifier -title "${command#\"}" -message "$msg" \
            -activate com.mitchellh.ghostty >/dev/null 2>&1 &!
    }
fi

# zoxide: smarter cd
(( $+commands[zoxide] )) && eval "$(zoxide init --cmd cd zsh)"

# must be last: wraps every ZLE widget defined above
plug zsh-users/zsh-syntax-highlighting
