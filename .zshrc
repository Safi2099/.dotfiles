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
alias makeme='make -f ~/.makefiles/me/Makefile'
alias ls='ls --color=always'
alias grep='grep --color=always'
alias diff='diff --color=always'

# Setup fzf
export FZF_ALT_C_COMMAND='fd --type d'  # Needs to be here because of load order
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

# Keybinds
bindkey "^[[H" beginning-of-line
bindkey "^[[F" end-of-line
bindkey '^H' backward-kill-word
bindkey "^[[1;5D" backward-word
bindkey "^[[1;5C" forward-word

# Treat / and . as word boundaries
autoload -U select-word-style
select-word-style bash

# Remove package install suggestions after typing invalid command
if (( $+functions[command_not_found_handler] )); then
    unfunction command_not_found_handler
fi

# Make autocompletion case insensitive
autoload -Uz compinit && compinit
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
