# --- Zsh Initialization ---

# Pure Prompt Setup
fpath+=$HOME/.zsh/pure
autoload -U promptinit; promptinit
zstyle :prompt:pure:path color 51  # Bright cyan
zstyle :prompt:pure:prompt:success color 47  # Bright green
prompt pure

# Stop Zsh from hanging on remote git checks
export PURE_GIT_PULL_CHECK=0

# Syntax Highlighting & Autosuggestions (Must be near the end, but let's prep paths)
# We will source these at the very bottom.

# --- Original Logic ---

# In Zsh, the interactive check is usually handled by the shell itself 
# via .zshrc vs .zprofile, but we can keep it for safety:
[[ -o interactive ]] || return

# Aliases
alias vim='nvim'
alias open='xdg-open'
alias sql='sqlite3'
alias make50='make -f ~/.makefiles/cs50/Makefile'

# Color-specific aliases
# Note: Zsh doesn't need 'ls' aliased as often for basic colors, 
# but keeping your 'always' preference:
alias ls='ls --color=always'
alias grep='grep --color=always'
alias diff='diff --color=always'

# Environment Variables
export FORCE_COLOR=1
export LESS="-R"
# export CC="clang"
# export CFLAGS="-ferror-limit=1 -std=c17 -Wall -Werror -Wextra -Wno-gnu-folding-constant -Wno-sign-compare -Wno-unused-parameter -Wno-unused-variable -Wno-unused-but-set-variable -Wshadow"

# Path/Env source
[[ -f "$HOME/.local/bin/env" ]] && source "$HOME/.local/bin/env"

# --- Zsh Specifics ---

# fzf Setup (Updated for Zsh)
# Arch puts the fzf completion script here:
source /usr/share/fzf/key-bindings.zsh
source /usr/share/fzf/completion.zsh
export FZF_ALT_C_COMMAND='fd --type d'

# History (Zsh requires explicit setup for history to persist)
HISTFILE=~/.zsh_history
HISTSIZE=5000
SAVEHIST=5000
setopt HIST_IGNORE_DUPS
setopt SHARE_HISTORY

# --- Plugins (The "Cool" stuff) ---

# Command syntax highlighting
[[ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] && \
    source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Ghost-text autosuggestions
[[ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && \
    source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

# Ctrl + Backspace
bindkey '^W' backward-kill-word

# Home / End
bindkey "\e[H" beginning-of-line
bindkey "\e[F" end-of-line

# Ctrl + Left / Right
bindkey "\e[1;5D" backward-word
bindkey "\e[1;5C" forward-word

