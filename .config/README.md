# kitty + tmux setup

Catppuccin Mocha terminal. kitty is the terminal, tmux runs inside it.
Both configs live in this repo and get symlinked into `~/.config`.

```
.config/
├── kitty/kitty.conf
└── tmux/
    ├── tmux.conf
    ├── KEYBINDINGS.md     # full key reference
    └── scripts/           # popup helpers: menu, scratch, ssh
```

## Step 0: get the files

```sh
git clone <your-repo-url> ~/dotfiles
mkdir -p ~/.config
```

If `~/.config/kitty` or `~/.config/tmux` already exist as real folders, move them aside first, because `ln -sfn` won't replace a folder.

---

## kitty

### 1. Install

```sh
curl -L https://sw.kovidgoyal.net/kitty/installer.sh | sh /dev/stdin
ln -sf ~/.local/kitty.app/bin/kitty ~/.local/bin/kitty
kitty --version
```

The version must be **0.49.2 or newer**. The cursor trail shader needs it.

### 2. Install the font

The config uses JetBrains Mono. The tmux status bar uses Nerd Font icons, so a Nerd Font build is best.

```sh
sudo apt install fonts-jetbrains-mono
fc-list | grep -i "JetBrains Mono"
```

### 3. Link the config

```sh
ln -sfn ~/dotfiles/.config/kitty ~/.config/kitty
```

### 4. Start and check

1. Open kitty. It starts fullscreen.
2. Move the cursor. A motion-blur trail should follow it.

### 5. Keys

| Key                      | Action              |
| ------------------------ | ------------------- |
| `Ctrl+Shift+F5`          | Reload `kitty.conf` |
| `Ctrl+Shift+A`, then `m` | Opacity down 0.05   |
| `Ctrl+Shift+A`, then `l` | Opacity up 0.05     |
| `Ctrl+Shift+A`, then `1` | Opacity back to 1   |

### Troubleshooting

- **No cursor trail:** kitty is older than 0.49.2.
- **Opacity keys change nothing:** opacity starts at 1.0, so press `m` first. Blur only shows below 1.0.
- **Don't want fullscreen:** delete `start_as_fullscreen yes`.
- **Only one shader runs:** only one `custom_shaders` line takes effect. Swap which one is uncommented.

---

## tmux

### 1. Install

```sh
sudo apt install tmux git fzf
tmux -V
```

Optional, for specific popups:

| Tool      | Needed for                        |
| --------- | --------------------------------- |
| `lazygit` | `prefix g`                        |
| `zoxide`  | SessionX zoxide mode (`prefix o`) |
| `ssh`     | `prefix S` host picker            |

### 2. Link the config

```sh
ln -sfn ~/dotfiles/.config/tmux ~/.config/tmux
```

### 3. Install the plugin manager (TPM)

The `plugins/` folder is gitignored, so do this on every new machine:

```sh
git clone https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm
```

### 4. Install the plugins

1. Run `tmux` (inside kitty).
2. Press `Ctrl+a`, then `Shift+I`.
3. Wait for the "installed" message.

This installs sensible defaults, yank, resurrect, continuum, vim-tmux-navigator, thumbs, fzf, fzf-url, the Catppuccin theme and SessionX.

If something is missing, press `Ctrl+a` `Shift+I` again. To update, use `Ctrl+a` `Shift+U`.

### 5. Reload after edits

Press `Ctrl+a`, then `r`. Or from a shell:

```sh
tmux source-file ~/.config/tmux/tmux.conf
```

### 6. Know the basics

- Prefix is **`Ctrl+a`**. `Ctrl+b` is off.
- Windows and panes start at 1, and windows renumber when one closes.
- Mouse is on. Copy mode uses vi keys (`v` to select).
- Sessions auto-save every minute and restore on the next `tmux` start. `nvim` and `claude --continue` are relaunched.

### 7. Daily keys

`prefix` means `Ctrl+a`. Full list: [`tmux/KEYBINDINGS.md`](tmux/KEYBINDINGS.md).

| Key                      | Action                               |
| ------------------------ | ------------------------------------ |
| `prefix c`               | New window (same folder)             |
| `prefix \|` / `prefix -` | Split left-right / top-bottom        |
| `prefix h` `j` `k` `l`   | Resize pane (repeatable)             |
| `prefix m`               | Zoom pane                            |
| `prefix x`               | Kill pane                            |
| `prefix b`               | Pane to its own window               |
| `prefix Space`           | Last window                          |
| `prefix o`               | SessionX session picker              |
| `prefix w`               | Menu popup                           |
| `prefix T`               | Scratch popup (press again to close) |
| `prefix g`               | lazygit popup                        |
| `prefix S`               | SSH host picker                      |

### Troubleshooting

- **`Shift+I` does nothing:** TPM isn't cloned. Redo step 3.
- **Icons show as boxes:** install a Nerd Font.
- **Colors look wrong:** make sure tmux runs inside kitty.
- **Clipboard doesn't copy:** check that the `tmux-yank` plugin installed.

---

## Quick order

1. Install kitty (0.49.2+), a font, tmux, git, fzf.
2. Clone the repo and symlink `kitty` and `tmux`.
3. Clone TPM.
4. Open kitty, run `tmux`, press `Ctrl+a` `Shift+I`.
