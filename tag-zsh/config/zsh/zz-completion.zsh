# Point fpath to our own completion scripts directory

fpath=(~/.config/zsh/completion $fpath)

autoload -U compinit
compinit

# pgchief completions (must come after compinit)
(( $+commands[pgchief] )) && source <(pgchief completion zsh)

# matches case insensitive for lowercase
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

# pasting with tabs doesn't perform completion
zstyle ':completion:*' insert-tab pending
