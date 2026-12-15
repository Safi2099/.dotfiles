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
alias cat="bat"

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
bindkey "\e[H" beginning-of-line
bindkey "\eOH" beginning-of-line
bindkey "\e[1~" beginning-of-line

bindkey "\e[F" end-of-line
bindkey "\eOF" end-of-line
bindkey "\e[4~" end-of-line

bindkey "^H" backward-kill-word

bindkey "\e[1;5D" backward-word
bindkey "\e[1;5C" forward-word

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

# EMSDK
source "$HOME/Projects/clones/emsdk/emsdk_env.sh" > /dev/null 2>&1

# For OpenBangla Keyboard
export GTK_IM_MODULE=ibus
export QT_IM_MODULE=ibus
export XMODIFIERS=@im=ibus

# SLSsteam: Add wrapper to PATH
export PATH="$HOME/.local/share/SLSsteam/path:$PATH"

# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
