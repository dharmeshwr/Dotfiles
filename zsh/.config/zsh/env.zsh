# ─── Environment ──────────────────────────────────────────────────────────────
export EDITOR='nvim'
export VISUAL=$EDITOR
export PAGER='less'
export LESS='-R --mouse'
export LANG=en_US.UTF-8
export GPG_TTY=$TTY
export CLICOLOR=1            # colored BSD ls on macOS
export PNPM_HOME="$HOME/.local/share/pnpm"

typeset -U path fpath        # drop duplicate entries
path=(/opt/nvim/bin $HOME/.local/bin $PNPM_HOME/bin $path)

# MacPorts-installed completions (zsh doesn't look there by default)
fpath=(/opt/local/share/zsh/site-functions $fpath)
