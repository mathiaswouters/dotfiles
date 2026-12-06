# tmux Keyboard Shortcuts

**Prefix: `Ctrl+A`** — press the prefix first, then the shortcut.

## Sessions

| Shortcut | Action |
|---|---|
| `Ctrl+A d` | Detach from session |
| `Ctrl+A s` | List sessions |
| `Ctrl+A $` | Rename session |
| `Ctrl+A Shift+Tab` | Switch sessions (tmux 3.8+) |

## Windows

| Shortcut | Action |
|---|---|
| `Ctrl+A c` | New window (current directory) |
| `Ctrl+A n` | Next window |
| `Ctrl+A p` | Previous window |
| `Ctrl+A 1–9` | Select window |
| `Ctrl+A ,` | Rename window |
| `Ctrl+A w` | List windows |
| `Ctrl+A &` | Close window |

## Panes

| Shortcut | Action |
|---|---|
| `Ctrl+A |` | Split side-by-side |
| `Ctrl+A -` | Split top/bottom |
| `Ctrl+A h` / `←` | Move left |
| `Ctrl+A j` / `↓` | Move down |
| `Ctrl+A k` / `↑` | Move up |
| `Ctrl+A l` / `→` | Move right |
| `Ctrl+A m` / `z` | Toggle pane zoom |
| `Ctrl+A x` | Close pane |

## Resize Panes

*All resize shortcuts adjust by 5 cells.*

| Shortcut | Action |
|---|---|
| `Ctrl+A H` / `Shift+←` | Resize left |
| `Ctrl+A J` / `Shift+↓` | Resize down |
| `Ctrl+A K` / `Shift+↑` | Resize up |
| `Ctrl+A L` / `Shift+→` | Resize right |

## Copy Mode

| Shortcut | Action |
|---|---|
| `Ctrl+A [` / `Ctrl+A v` | Enter copy mode |
| `v` | Start selection |
| `y` | Copy selection and exit |
| `q` | Exit copy mode |
| `Ctrl+A ]` | Paste buffer |

## General

| Shortcut | Action |
|---|---|
| `Ctrl+A :` | Open command prompt |
| `Ctrl+A ?` | List keybindings |
| `Ctrl+A r` | Reload configuration |
| `Ctrl+A Ctrl+A` | Send literal `Ctrl+A` to application |

## Notes

- Window and pane numbering starts at `1`.
- New windows and split panes inherit the current directory.
- Mouse support is enabled.
- Default split shortcuts `Ctrl+A %` and `Ctrl+A "` are unbound.
- `Ctrl+A z` is the tmux default zoom binding; `Ctrl+A m` is your additional binding.