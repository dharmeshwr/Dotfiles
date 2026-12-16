# ─── Navigation ───────────────────────────────────────────────────────────────
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias -- -='cd -'
alias dots='cd ~/.dotfiles'
alias conf='cd ~/.config'

# ─── Editor ───────────────────────────────────────────────────────────────────
alias nv='nvim'
alias vn='sudo nvim'
alias reload='exec zsh'
alias clearvim='command rm -rf ~/.local/state/nvim ~/.local/share/nvim ~/.cache/nvim'

# ─── Misc ─────────────────────────────────────────────────────────────────────
alias rm='rm -vrf'
alias cp='cp -rv'
alias mkdir='mkdir -p'
alias du='du -shc'
alias lg='lazygit'
alias secret='openssl rand -hex 32'
alias history='fc -lf 1'
alias grep='grep --color=auto'
alias path='echo; tr ":" "\n" <<< "$PATH"; echo;'
alias glog='git log --oneline --decorate --graph'
alias helium='open -a Helium --args --force_high_performance_gpu'
