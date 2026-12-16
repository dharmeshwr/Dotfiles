# ─── History ──────────────────────────────────────────────────────────────────
HISTFILE=$HOME/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt extended_history hist_expire_dups_first hist_ignore_dups \
       hist_ignore_space hist_verify share_history

# ─── Options ──────────────────────────────────────────────────────────────────
setopt auto_cd auto_pushd pushd_ignore_dups pushd_minus
setopt interactive_comments complete_in_word always_to_end
unsetopt flow_control        # frees Ctrl-S / Ctrl-Q

WORDCHARS=${WORDCHARS//[\/.-]}   # Ctrl-W / Alt-B stop at / . -

# ─── Key bindings ─────────────────────────────────────────────────────────────
bindkey -e

autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search   '^[OA' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search '^[OB' down-line-or-beginning-search

bindkey '^[[H' beginning-of-line   '^[OH' beginning-of-line     # Home
bindkey '^[[F' end-of-line         '^[OF' end-of-line           # End
bindkey '^[[3~' delete-char                                     # Delete
bindkey '^[[1;5C' forward-word     '^[[1;3C' forward-word       # Ctrl/Alt-Right
bindkey '^[[1;5D' backward-word    '^[[1;3D' backward-word      # Ctrl/Alt-Left
bindkey '^[[Z' reverse-menu-complete                            # Shift-Tab

# Ctrl-X Ctrl-E: edit the current command in $EDITOR
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^X^E' edit-command-line

# pasted URLs get auto-quoted
autoload -Uz bracketed-paste-magic url-quote-magic
zle -N bracketed-paste bracketed-paste-magic
zle -N self-insert url-quote-magic
