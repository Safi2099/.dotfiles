# Pure Prompt
fpath+=$HOME/.zsh/pure
autoload -U promptinit; promptinit
zstyle :prompt:pure:path color 51  # Bright cyan
zstyle :prompt:pure:prompt:success color 47  # Bright green
prompt pure

# Aliases
alias vim='nvim'
alias open='xdg-open'
alias sql='sqlite3'
alias make50='make -f ~/.makefiles/cs50/Makefile'
alias ls='ls --color=always'
alias grep='grep --color=always'
alias diff='diff --color=always'

# Setup fzf
source <(fzf --zsh)

# History
HISTFILE=~/.zsh_history
HISTSIZE=5000
SAVEHIST=5000
setopt HIST_IGNORE_DUPS
setopt SHARE_HISTORY

# Syntax highlighting
[[ -f /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] && \
    source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Ghost-text autosuggestions
# [[ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && \
    # source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
