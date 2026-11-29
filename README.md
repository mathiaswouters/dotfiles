# dotfiles

Document what I use each app for. Because some apps can do the same thing.

## Inspiration

- [omerxx dotfiles](https://github.com/omerxx/dotfiles)
- [Sin-cy dotfiles](https://github.com/Sin-cy/dotfiles)

## Setup

Setup is currently done by hand, following the runbooks in `docs/`:

- [docs/macos-setup.md](docs/macos-setup.md): Homebrew, apps and CLI tools, language runtimes, default shell, dotfile deployment with GNU Stow, and system/app configuration.

Once a runbook is final, it can be turned into scripts.

## Repository layout

- `aerospace/`, `atuin/`, `ghostty/`, `hammerspoon/`, `starship/`, `zsh/`: GNU Stow packages. Each mirrors the home directory.
- `docs/`: setup runbooks and maintenance notes (not Stow packages).

AeroSpace and Hammerspoon are macOS only; the other packages are cross-platform.

## Maintenance

See [docs/MAINTAINING.md](docs/MAINTAINING.md).

## Notes

- Existing, unmanaged files that conflict with Stow links must be moved or backed up first; the macOS runbook (section 1.5) shows how.
