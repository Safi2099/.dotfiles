export FORCE_COLOR=1
export LESS="-R"
# export CFLAGS="-ferror-limit=1 -std=c17 -Wall -Werror -Wextra -Wno-gnu-folding-constant -Wno-sign-compare -Wno-unused-parameter -Wno-unused-variable -Wno-unused-but-set-variable -Wshadow"

# Stop Zsh from hanging on remote git checks
export PURE_GIT_PULL_CHECK=0

export PATH="$HOME/.local/bin:$PATH"

export FZF_ALT_C_COMMAND="fd --type d --hidden --follow --exclude .git --exclude node_modules . $HOME"
