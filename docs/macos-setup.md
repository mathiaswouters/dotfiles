# macOS Setup

## 1. Installation

### 1.1 Bootstrap

```bash
# Install command-line tools
xcode-select --install || true

# Install Homebrew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Add Homebrew to PATH
echo >> /Users/$USER/.zprofile
echo 'eval "$(/opt/homebrew/bin/brew shellenv zsh)"' >> /Users/$USER/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv zsh)"

# Disable analytics and update
brew analytics off
brew update
```

### 1.2 Install apps and packages

```bash
# GUI Apps
brew install --cask brave-browser
brew install --cask firefox
brew install --cask ghostty
brew install --cask rex-app
brew install --cask tailscale-app
brew install --cask bitwarden
brew install --cask obsidian
brew install --cask nordvpn
brew install --cask cap
brew install --cask iina
brew install --cask logi-options+
brew install --cask raycast
brew install --cask vorssaint
brew install --cask macshot
brew install --cask spotify
brew install --cask visual-studio-code
brew install --cask sublime-text
brew install --cask zed
brew install --cask font-jetbrains-mono-nerd-font
brew install --cask nikitabobko/tap/aerospace
brew install --cask karabiner-elements
brew install --cask hammerspoon
brew install --cask claude
brew install --cask claude-code
brew install --cask netbirdio/tap/netbird-ui
brew install --cask freelens
brew install skyhook-io/tap/radar
brew install --cask postman
brew install --cask rectangle

# Terminal - CLI utilities
brew install wget
brew install tree
brew install tmux
brew install starship
brew install neovim
brew install fastfetch
brew install stow
brew install jq
brew install yq
brew install ripgrep
brew install fd
brew install fzf
brew install atuin
brew install eza
brew install bat
brew install zoxide
brew install superfile
brew install zsh-syntax-highlighting

# Dev tools
brew install mise
brew install docker
brew install docker-compose
brew install podman
brew install podman-compose
brew install colima
brew install kubernetes-cli
brew install helm
brew install talosctl

# IaC
brew tap hashicorp/tap && brew install hashicorp/tap/terraform
brew install opentofu
brew install ansible

# Cloud CLIs
brew install awscli
brew install --cask azure-cli
brew install --cask gcloud-cli
```

```
jq        # JSON processor
yq        # YAML processor
ripgrep   # Grep alternative
fd        # Find alternative
fzf       # Fuzzy finder
atuin     # Shell history
eza       # ls replacement
bat       # cat replacement
zoxide    # cd replacement
superfile # Terminal file manager
```

<!-- ### 1.3 Language runtimes (mise)

```bash
mise use --global node@lts
mise use --global python@latest
mise use --global go@latest
```

`latest` is convenient but not reproducible. Pin a version if you need the same environment later. -->

### 1.4 Default shell (Homebrew zsh)

```bash
BREW_ZSH="$(brew --prefix)/bin/zsh"

# Allow the Homebrew zsh as a login shell (once)
grep -Fqx "$BREW_ZSH" /etc/shells || echo "$BREW_ZSH" | sudo tee -a /etc/shells

# Make it the login shell
sudo chsh -s "$BREW_ZSH" "$(id -un)"
```

Optional: the system zsh also works fine with the `.zshrc` in this repo.

### 1.5 Hammerspoon

```bash
defaults write org.hammerspoon.Hammerspoon MJConfigFile "~/.config/hammerspoon/init.lua"
```

---

## 2. Dotfiles

```bash
# AeroSpace
stow -v --adopt aerospace

# Atuin
stow -v --adopt atuin # !!!!!!!!!!!!!!!!!!!!!!!!!!!!

# Ghostty
stow -v --adopt ghostty

# Rex
stow -v --adopt rex

# Hammerspoon
stow -v --adopt hammerspoon

# Karabiner
stow -v --adopt karabiner # !!!!!!!!!!!!!!!!!!!!!!!!!!!!

# nvim
stow -v --adopt nvim

# scripts
# stow -v --adopt scripts

# Starship
stow -v --adopt starship

# Tmux
stow -v --adopt tmux

# Zsh
stow -v --adopt zsh
```

**Atuin and Karabiner stow doesnt work because there is already a config file by default --> maybe look at order of doing dotfiles and installs and ...**

---

## 3. Configuration

- Cleanup dock
- Open all apps and set everything up (like logging in) + customize dock

### 3.1 System Settings:

#### 3.1.1 General
- `AutoFill & Passwords` --> Disable `AutoFill from Passwords`

- `Login Items` --> `Open at Login`:
  - AeroSpace
  - Hammerspoon
  - macshot
  - Raycast
  - Vorssaint

- `Login Items` --> `Open at Login`:
  - Ghostty
  - Hammerspoon
  - Karabiner-Elements Non-Privileged Agents v2
  - Karabiner-Elements Privileged Agents v2
  - Logi Options+
  - Logitech
  - macshot
  - Nordvpn
  - Obsidian
  - Raycast
  - Spotify
  - Visual Studion Code
  - Vorssaint

- `Login Items` --> `Extensions` --> `.Karabiner-VirtualHIDDevice-Manager`: allow Driver Extension

#### 3.1.2 Desktop & Dock
- Make Dock size smaller
- Enable: `Minimize windows into application icon`
- Enable: `Automatically hide and show the Dock`
- Disable: `Animate opening applications`
- Disable: `Show suggested and recent apps in Dock`
- Disable: `Show items On Desktop`
- Change: `Click wallpaper to show desktop` to `Only in Stage Manager`
- Disable: `Show recent apps in Stage Manager`
- Disable: `Show Widgets On Desktop` & `Show Widgets In Stage Manager`
- Change: `Default web browser to Brave`

#### 3.1.3 Menu Bar
- Customize Menu Bar
- ...
- Battery -> Show percentage ???

#### 3.1.4 Wallpaper
- Change wallpaper

#### 3.1.5 Notifications
- Configure everything

#### 3.1.6 Mouse
- Disable `Natural scrolling`

### 3.2 Finder
- Top bar --> View --> Show Path Bar + Show Status Bar
- Create `Developer` folder

Open finder settings: `COMMAND + ,`
- Show these items on the desktop: `none`
- New Finder windows show: `mathias`
- Turn off all tags
- Customize sidebar
- Enable following advanced setting: `Show all filename extensions`
- Keep folders on top: `In windows when sorting by name`
- When performing a search: `Search the Current Folder`

### 3.3 Development Environment

#### 3.3.1 SSH

- GitHub:
  - Generate SSH key: `ssh-keygen -t ed25519 -C "your_email@example.com" -f ~/.ssh/id_ed25519_github`
  - Add SSH key to GitHub
  - Test connection: `ssh -T git@github.com`

- Homelab:
  - Generate SSH key: `ssh-keygen -t ed25519 -C "your_email@example.com" -f ~/.ssh/id_ed25519_homelab`

- Configure `~/.ssh/config`:
  ```
  # Personal GitHub
  Host github.com
    HostName github.com
    User git
    IdentityFile ~/.ssh/id_ed25519_github
    IdentitiesOnly yes

  # Homelab Server
  Host homelab
    HostName 192.168.1.50          # Replace with your homelab IP or domain
    User your_username             # Replace with your homelab username
    IdentityFile ~/.ssh/id_ed25519_homelab
    IdentitiesOnly yes
  ```

#### 3.3.2 Git

```bash
git config --global user.name "Your Name"
git config --global user.email "your@email.com"
git config --global init.defaultBranch main
git config --global core.editor nvim
git config --global pull.rebase false
```

### 3.3.3 Start Colima & Docker
```bash
colima start
```

### 3.3.4 Start the Podman machine
```bash
podman machine init
podman machine start

# verify podman
podman info
```

### 3.4 App configuration
- **Brave**: make brave default browser
- **VS Code**:
  - use JetBrains mono as font
  - ...
- **Hammerspoon**: enable accessibility
- **Karabiner**: enable accessibility
