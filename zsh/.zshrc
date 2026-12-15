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
export GOPATH="$HOME/go"
export KUBECONFIG="$HOME/.kube/config"
export RIPGREP_CONFIG_PATH="$HOME/.config/ripgreprc"
export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"

# ==========================================
# PATH
# ==========================================

typeset -U PATH path

path=(
    "$HOME/.local/bin"
    "$HOME/.vimpkg/bin"
    "$GOPATH/bin"
    /opt/homebrew/bin
    /opt/homebrew/sbin
    $path
)

export PATH

# ==========================================
# Zsh Configuration
# ==========================================

# Reevaluate prompt variables every time the prompt is displayed
setopt prompt_subst

# Case-insensitive completion
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# Completion system
autoload -Uz compinit
compinit

# Bash-style completion support (required by some tools)
autoload -Uz bashcompinit
bashcompinit

# ==========================================
# Completions
# ==========================================

# Kubernetes
if command -v kubectl >/dev/null 2>&1; then
    source <(kubectl completion zsh)
fi

# AWS CLI
if command -v aws_completer >/dev/null 2>&1; then
    complete -C "$(command -v aws_completer)" aws
fi

# ==========================================
# Environment
# ==========================================

# Starship
export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"

# ==========================================
# Aliases
# ==========================================

# Git
alias gc="git commit -m"
alias gca="git commit -a -m"
alias gp="git push origin HEAD"
alias gpu="git pull origin"
alias gst="git status"
alias glog="git log --graph --topo-order --pretty='%w(100,0,6)%C(yellow)%h%C(bold)%C(black)%d %C(cyan)%ar %C(green)%an%n%C(bold)%C(white)%s %N' --abbrev-commit"
alias gdiff="git diff"
alias gco="git checkout"
alias gb='git branch'
alias gba='git branch -a'
alias gadd='git add'
alias ga='git add -p'
alias gcoall='git checkout -- .'
alias gr='git remote'
alias gre='git reset'

# Docker
alias dco="docker compose"
alias dps="docker ps"
alias dpa="docker ps -a"
alias dl="docker ps -l -q"
alias dx="docker exec -it"

# Eza
alias ls="eza"
alias ll="eza -l"
alias tree="eza --tree"

# ==========================================
# SSH
# ==========================================

# Use xterm-256color for SSH connections
# Keep xterm-ghostty for local terminal sessions
ssh() {
    TERM=xterm-256color command ssh "$@"
}

# ==========================================
# FZF
# ==========================================

if command -v fzf >/dev/null 2>&1; then
    export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
    export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
    export FZF_ALT_C_COMMAND='fd --type d --hidden --exclude .git'

    export FZF_DEFAULT_OPTS="
        --height 50%
        --layout=reverse
        --border
    "

    # File preview
    export FZF_CTRL_T_OPTS="--preview 'bat --color=always --line-range :500 {}'"

    # Directory preview
    export FZF_ALT_C_OPTS="--preview 'eza --tree --color=always {} | head -200'"

    source <(fzf --zsh)
fi

# ==========================================
# Tool Initializations
# ==========================================

# mise - Runtime version management
if command -v mise >/dev/null 2>&1; then
    eval "$(mise activate zsh)"
fi

# zoxide - Smarter directory navigation
if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init zsh)"
fi

# atuin - Shell history
if command -v atuin >/dev/null 2>&1; then
    export ATUIN_HOME="$HOME/.config/atuin"
    eval "$(atuin init zsh)"
fi

# Starship - Shell prompt
if command -v starship >/dev/null 2>&1; then
    eval "$(starship init zsh)"
fi

# ==========================================
# Zsh Plugins
# ==========================================

if command -v brew >/dev/null 2>&1; then

    # Autosuggestions
    [[ -f "$(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]] &&
        source "$(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh"

    # Syntax highlighting (load LAST)
    [[ -f "$(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]] &&
        source "$(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
fi

# ==========================================
# AZSUB - Interactive Azure subscription picker
# ==========================================

azsub() {
    local subscription
    subscription=$(az account list --query "[].{Name:name, ID:id}" -o tsv | fzf)
    [[ -z "$subscription" ]] && return

    az account set --subscription "$(echo "$subscription" | awk '{print $NF}')"
    az account show --query name -o tsv
}

