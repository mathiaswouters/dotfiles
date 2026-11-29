# Maintaining this dotfiles repository

## 1. Layout

```text
dotfiles/
├── aerospace/    # Stow package (macOS)
├── atuin/        # Stow package
├── ghostty/      # Stow package
├── hammerspoon/  # Stow package (macOS)
├── starship/     # Stow package
├── zsh/          # Stow package
├── docs/         # Runbooks; not a Stow package
└── README.md
```

Installing software (Homebrew, runbook sections 1.1 to 1.4) and linking configuration (GNU Stow, section 1.5) are separate steps. Homebrew installs Ghostty; the `ghostty/` package manages its configuration.

## 2. How Stow packages work

Each top-level configuration directory is a package. Its internal structure mirrors the paths under your home directory:

```text
ghostty/.config/ghostty/config   ->   ~/.config/ghostty/config
zsh/.zshrc                       ->   ~/.zshrc
```

Do not put a literal home path (such as `home/username`) inside a package.

## 3. Add a file to an existing package

1. Recreate the file's path relative to `~` inside the package.
2. Add the file.
3. Re-stow the package: `stow --dir="$PWD" --target="$HOME" --restow <package>`.

If a real file already exists at the target, Stow reports a conflict. Move it to a backup (runbook section 1.5, step 2) instead of deleting it.

## 4. Add a new package

1. Create the folder with the home-relative layout, for example `git/.gitconfig`.
2. Add it to the package list in `docs/macos-setup.md` section 1.5 (preview, backup, and stow commands, plus the table).
3. Preview with `--simulate`, then stow.

A new top-level folder is not a package until it is listed there, so folders like `docs/` are never stowed by accident.

## 5. Add or remove apps and CLI tools

Edit the install commands in `docs/macos-setup.md` section 1.2. Check the current name on [Homebrew Formulae](https://formulae.brew.sh/) and whether it is a formula or a cask (`brew install --cask`). Third-party taps need `brew tap` first, or the full `tap/name` form.

Removing a line from the runbook does not uninstall anything on a machine that already has it.

## 6. Existing links

Editing a stowed file changes the repo file directly, so there is no need to stow again. After adding, moving, or removing files in a package, run `--restow`. To remove a package's links, use `--delete`:

```bash
stow --dir="$PWD" --target="$HOME" --delete zsh
```

## 7. Keep secrets and machine state out of Git

Do not commit API keys, tokens, private keys, cloud credentials, kubeconfigs with credentials, caches, logs, or generated state. Use environment variables, the OS keychain, or an untracked local override file.

If a secret is committed by accident, rotate it and clean the history; deleting it from the latest commit is not enough.
