# kitty + tmux + zsh + nvim setup

English | [Tiếng Việt](README.vi.md)

Catppuccin Mocha terminal. kitty is the terminal, tmux runs inside it, zsh is the shell and nvim is the editor.
Every config lives in this repo and gets symlinked into `$HOME`, so nothing is copied. To update a machine, run `git pull` in `~/dotfiles`.

```
dotfiles/.config/
├── kitty/        -> ~/.config/kitty
├── tmux/         -> ~/.config/tmux     (KEYBINDINGS.md, scripts/)
├── zsh/          -> ~/.config/zsh      (.zshenv, .zshrc, aliases, fzf, bindings, plugins, starship)
└── nvim/         -> ~/.config/nvim     (git submodule: dqdq2608/nvim)
```

## Step 0: get the files and link everything

```sh
git clone --recurse-submodules git@github.com:dqdq2608/dotfiles.git ~/dotfiles
mkdir -p ~/.config
```

If you cloned without `--recurse-submodules`, the `nvim` folder is empty. Fix it with:

```sh
git -C ~/dotfiles submodule update --init
```

Back up anything that already exists, because `ln -sfn` won't replace a real folder:

```sh
for p in kitty tmux zsh nvim; do
  [ -e ~/.config/$p ] && [ ! -L ~/.config/$p ] && mv ~/.config/$p ~/.config/$p.old
done
```

Then link all four:

```sh
for p in kitty tmux zsh nvim; do ln -sfn ~/dotfiles/.config/$p ~/.config/$p; done
```

zsh needs one more file, so it knows where its config is (see the zsh section). The sections below only cover installing each program.

### Update later

```sh
cd ~/dotfiles && git pull --recurse-submodules
git submodule update --init
```

The first command pulls this repo. The second moves `nvim` to the commit this repo points at.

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

### 3. Config

Already linked in Step 0.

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

### 2. Config

Already linked in Step 0.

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

---

## zsh

### 1. Install

```sh
sudo apt install zsh git fzf fd-find bat eza zoxide
curl -sS https://starship.rs/install.sh | sh
zsh --version
```

`eza`, `bat`, `zoxide`, `fzf`, `fd-find` and `starship` are used by the aliases, prompt and fuzzy finder. `gammastep` is optional, for the `night` and `day` aliases. Use a Nerd Font in kitty so prompt icons render.

If `eza` is not in your `apt` sources, install it from <https://github.com/eza-community/eza>.

### 2. Tell zsh where the config is

The config lives in `~/.config/zsh`, so zsh needs `ZDOTDIR`. Create one file in `$HOME`:

```sh
echo 'export ZDOTDIR="$HOME/.config/zsh"' > ~/.zshenv
```

This file is not in the repo, because it sits outside `.config`.

### 3. Make it the default shell

```sh
chsh -s "$(command -v zsh)"
```

Log out and back in. Check with `echo $SHELL`.

### 4. First start

Open a new kitty window. On the first start, `plugins.zsh` clones the plugins (`zsh-autosuggestions`, `zsh-vi-mode`, `fast-syntax-highlighting`, `zsh-history-substring-search`) into `~/.config/zsh/plugins`. This needs internet and takes a few seconds. That folder is gitignored.

Update the plugins later with `zplugin-update`.

### Files

| File             | Purpose                                      |
| ---------------- | -------------------------------------------- |
| `.zshenv`        | `PATH`, `EDITOR`, XDG folders, pager, starship config |
| `.zshrc`         | history, options, completion, loads the files below |
| `aliases.zsh`    | `ls`/`ll`/`la`/`tree` via eza, `cat` via bat, `night`/`day` |
| `fzf.zsh`        | fzf look and `Ctrl+T` / `Ctrl+F` file pickers |
| `bindings.zsh`   | custom keybindings                           |
| `plugins.zsh`    | plugin loader                                |
| `prompt.zsh`, `starship.toml` | starship prompt                 |

### Troubleshooting

- **Prompt looks like plain zsh and `.zshrc` is ignored:** `~/.zshenv` is missing or `ZDOTDIR` is wrong.
- **`$SHELL` still says bash:** log out fully after `chsh`.
- **`command not found: starship`, `zoxide` or `eza`:** install it (step 1).
- **`cat` fails:** the alias uses `batcat`. On systems where the binary is `bat`, edit `aliases.zsh`.
- **Plugins did not install:** check internet, then run `rm -rf ~/.config/zsh/plugins` and open a new shell.
- **Icons show as boxes:** install a Nerd Font.

---

## nvim

`~/.config/nvim` is a git submodule of this repo, pointing at [`dqdq2608/nvim`](https://github.com/dqdq2608/nvim). Step 0 already fetched and linked it.

### 1. Install

Neovim **0.11 or newer**. `apt` is often too old, so use the release tarball if `nvim --version` is lower:

```sh
curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
sudo rm -rf /opt/nvim-linux-x86_64
sudo tar -C /opt -xzf nvim-linux-x86_64.tar.gz
sudo ln -sf /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim
```

Tools the plugins call:

```sh
sudo apt install git ripgrep fd-find build-essential nodejs npm unzip
```

`ripgrep` is for Telescope search, `build-essential` for Treesitter parsers, `nodejs` and `npm` for Mason language servers and Copilot. Use a Nerd Font in kitty so icons render.

### 2. First start

1. Run `nvim`. lazy.nvim installs all plugins by itself. Wait until it finishes, then restart.
2. Mason installs the language servers. Check with `:Mason`.
3. Check everything with `:checkhealth`.
4. For Copilot, run `:Copilot auth` and follow the browser prompt.

Plugin versions are pinned in `lazy-lock.json`. Restore them with `:Lazy restore`.

### Changing the nvim config

The nvim files belong to the other repo. Commit and push inside `~/dotfiles/.config/nvim`, then commit the new submodule pointer in `~/dotfiles` so other machines get it on `git pull`:

```sh
cd ~/dotfiles/.config/nvim && git add -A && git commit -m "..." && git push
cd ~/dotfiles && git add .config/nvim && git commit -m "chore(nvim): update submodule" && git push
```

### Troubleshooting

- **`~/.config/nvim` is empty:** run `git -C ~/dotfiles submodule update --init`.
- **Errors on start about the Neovim version:** upgrade to 0.11+.
- **Treesitter build fails:** `build-essential` is missing.
- **Telescope live grep finds nothing:** `ripgrep` is missing.
- **`fd` not found:** Ubuntu names it `fdfind`. Run `ln -s "$(command -v fdfind)" ~/.local/bin/fd`.
- **Icons show as boxes:** install a Nerd Font.

---

## Quick order

1. Install kitty (0.49.2+), a Nerd Font, tmux, git, zsh and its tools, nvim (0.11+).
2. Clone with `--recurse-submodules` and run the Step 0 links.
3. Create `~/.zshenv`, run `chsh`, log out and in.
4. Clone TPM, then open kitty, run `tmux`, press `Ctrl+a` `Shift+I`.
5. Run `nvim` once and let it install plugins.
