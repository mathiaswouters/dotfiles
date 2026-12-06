
# ==========================================
# Homebrew
# ==========================================

if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
    eval "$(/usr/local/bin/brew shellenv)"
fi

# ==========================================
# Environment
# ==========================================

export LANG="en_US.UTF-8"
export EDITOR="nvim"
export VISUAL="nvim"

export XDG_CONFIG_HOME="$HOME/.config"

# Go
export GOPATH="$HOME/go"

# Kubernetes
export KUBECONFIG="$HOME/.kube/config"

# Ripgrep
export RIPGREP_CONFIG_PATH="$HOME/.config/ripgreprc"

# ==========================================
# PATH
# ==========================================

# Ensure PATH entries are unique
typeset -U PATH path

# Homebrew
path=(
    /opt/homebrew/bin
    /opt/homebrew/sbin
    $path
)

# Personal binaries
path=(
    "$HOME/.local/bin"
    "$HOME/.vimpkg/bin"
    "$GOPATH/bin"
    $path
)

export PATH
