# ─── Functions ────────────────────────────────────────────────────────────────

dev() {
    local session_name=${PWD:t}
    if tmux has-session -t "$session_name" 2>/dev/null; then
        tmux attach-session -t "$session_name"
    else
        tmux new-session -d -s "$session_name" -n 'nvim'
        tmux send-keys -t "$session_name:nvim" 'nvim' C-m
        tmux new-window -t "$session_name" -n 'server'
        tmux send-keys -t "$session_name:server" 'pnpm dev' C-m
        tmux select-window -t "$session_name:nvim"
        tmux attach-session -t "$session_name"
    fi
}

gacp() {
    if [[ $# -ne 1 ]]; then
        echo "Error: Commit message is required."
        return 1
    fi
    git add --all
    if git diff --cached --quiet; then
        echo "No changes to commit."
        return 1
    fi
    echo "==== Staged Files ===="
    git diff --name-only --cached
    git commit -m "$1" && git push
}

restart() {
    if [[ $# -ne 1 ]]; then
        echo "Error: process name required"
        return 1
    fi
    pkill "$1"
    "$1" &!
}

mkcd() { mkdir -p -- "$1" && cd -- "$1" }
