# tmux

Session, pane and window management with a Catppuccin status bar, persistent sessions and custom popups.

[Back to dotfiles installation](../../README.md) · [Complete keybindings](KEYBINDINGS.md)

## Prerequisites

Deploy the configuration using the parent guide. Install:

```sh
sudo apt install tmux fzf zoxide openssh-client
tmux -V
fzf --version
fzf --help | grep -- --border-label
```

Use a recent tmux release (3.4+ is recommended) and fzf supporting the options in the custom popup scripts. If your distribution supplies older versions, see [tmux installation](https://github.com/tmux/tmux/wiki/Installing) and [fzf installation](https://github.com/junegunn/fzf#installation).

| Optional tool | Used for |
|---|---|
| lazygit | Prefix g popup |
| xclip (X11) or wl-clipboard (Wayland) | Clipboard integration as applicable |
| Claude Code | Relaunch restored Claude sessions |

Install the Nerd Font from the [kitty guide](../kitty/README.md).

## Configuration location

The configuration uses an XDG location: `~/.config/tmux/tmux.conf`. If your tmux version still reads `~/.tmux.conf` first or does not discover the XDG file, launch explicitly with:

```sh
tmux -f "$HOME/.config/tmux/tmux.conf" new-session
```

## 1. Install TPM

The plugins directory is intentionally gitignored. Install TPM on each new machine:

```sh
mkdir -p "$HOME/.config/tmux/plugins"
if [ ! -d "$HOME/.config/tmux/plugins/tpm" ]; then
    git clone https://github.com/tmux-plugins/tpm "$HOME/.config/tmux/plugins/tpm"
fi
```

## 2. Install plugins

1. Open kitty and run `tmux`.
2. Press `Ctrl+a`, then uppercase `I` (Shift+i).
3. Wait for TPM to finish installing the plugins.
4. Press `Ctrl+a`, then `r` to reload the config.

Installed plugins:

| Plugin | Purpose |
| --- | --- |
| tmux-sensible | Sensible defaults |
| tmux-yank | Clipboard integration |
| tmux-resurrect | Save and restore sessions |
| tmux-continuum | Periodic saves and automatic restore |
| vim-tmux-navigator | Navigation across tmux and compatible Neovim panes |
| tmux-thumbs | Pick text/URLs from the screen |
| tmux-fzf | Fuzzy tmux actions |
| tmux-fzf-url | URL picker |
| omerxx/catppuccin-tmux | Status bar theme |
| omerxx/tmux-sessionx | Session picker using zoxide |

Session snapshots are configured every minute and automatically restored when available. Neovim sessions are configured for restoration; Claude Code is configured to relaunch with `claude --continue` if installed. These are configured behaviors, not a guarantee that every application's state is recoverable.

## 3. Daily tmux usage

Prefix is **Ctrl+a**; Ctrl+b is disabled. The status bar is at the top, panes/windows start at 1, mouse support is enabled, and copy mode uses vi motions.

| Key | Action |
| --- | --- |
| `prefix c` | New window in the current directory |
| `prefix \|` / `prefix -` | Split left-right / top-bottom |
| `prefix h/j/k/l` | Resize pane |
| `prefix m` | Zoom/unzoom pane |
| `prefix x` | Kill pane |
| `prefix b` | Break pane into its own window |
| `prefix Space` | Last window |
| `prefix o` | SessionX session picker |
| `prefix w` | Session/window menu popup |
| `prefix T` | Toggle scratch popup |
| `prefix g` | lazygit popup |
| `prefix S` | SSH host picker |
| `prefix r` | Reload configuration |
| `prefix I` / `prefix U` | Install / update TPM plugins |

See [KEYBINDINGS.md](KEYBINDINGS.md) for the complete reference. For the SSH picker, add named hosts to your own `~/.ssh/config`; the helper reads the first alias on each `Host` line and excludes wildcard entries. Never commit personal SSH credentials or private keys.

Reload from a shell:

```sh
tmux source-file "$HOME/.config/tmux/tmux.conf"
```
## Troubleshooting

| Symptom | Solution |
|---|---|
| Ctrl+a then I does nothing | Verify TPM exists at `~/.config/tmux/plugins/tpm` and reload the config. |
| Unknown tmux option | Check the installed version; update to a recent release. |
| fzf popup fails | Check fzf supports the options in `scripts/tmux-menu.sh` and the plugin settings. |
| Clipboard not working | Verify tmux-yank and the relevant desktop or SSH clipboard integration. |
| Icons are boxes | Select the Nerd Font in the terminal. |
| Incorrect colors | Use a terminal that supports the configured colors; inspect TERM and tmux terminal settings. |
| SSH picker empty | Create named Host entries in your local `~/.ssh/config`. |

Use Ctrl+a then uppercase U to update TPM plugins; reload and validate after changes. Plugin files and session data are intentionally excluded from Git.
