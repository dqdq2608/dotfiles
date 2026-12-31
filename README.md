# Dotfiles

A modular Linux development environment built around Zsh, kitty, tmux and Neovim. The terminal and tmux use Catppuccin Mocha; Zsh uses a custom Starship prompt.

This guide targets Ubuntu/Debian. Install only the components you need.

## Components

| Component | Documentation |
|---|---|
| Zsh + Starship | [Shell setup](.config/zsh/README.md) |
| kitty | [Terminal setup and fonts](.config/kitty/README.md) |
| tmux | [Session manager setup](.config/tmux/README.md), [keybindings](.config/tmux/KEYBINDINGS.md) |
| Neovim | [Editor setup](.config/nvim/README.md) (separate Git submodule) |

```text
dotfiles/
├── README.md
├── .gitmodules
└── .config/
    ├── zsh/README.md
    ├── kitty/README.md
    ├── tmux/README.md
    ├── tmux/KEYBINDINGS.md
    └── nvim/          # Git submodule: dqdq2608/nvim
        └── README.md
```

## 1. Install shared prerequisites

```sh
sudo apt update
sudo apt install git curl ca-certificates
mkdir -p "$HOME/.local/bin" "$HOME/.config"
export PATH="$HOME/.local/bin:$PATH"
```

Install additional dependencies using each component's guide. In particular, install a Nerd Font from the kitty guide before testing the shell prompt or tmux icons.

## 2. Clone the repository

```sh
git clone https://github.com/dqdq2608/dotfiles.git "$HOME/dotfiles"
cd "$HOME/dotfiles"
```

The Neovim submodule is optional. It tracks a commit in the separate [Neovim repository](https://github.com/dqdq2608/nvim). Its committed remote uses SSH, so initialize it with a GitHub-authorized SSH key:

```sh
git submodule update --init --recursive
git submodule status
```

If you have HTTPS access but no SSH key, use a local URL override instead:

```sh
git submodule init
git config submodule..config/nvim.url https://github.com/dqdq2608/nvim.git
git submodule update --init --recursive
```

This does not change the tracked `.gitmodules`. If the separate repository is inaccessible, skip Neovim; the other components still work.

## 3. Deploy configurations

Run this block in Bash or sh after closing affected applications. Change the list of components if you only want a subset. Existing destinations are moved into a timestamped backup, not deleted.

```sh
(
    repo="$HOME/dotfiles"
    config="$HOME/.config"
    backup="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)-$$"
    mkdir -p "$config" "$backup" || exit 1

    for name in zsh kitty tmux nvim; do
        src="$repo/.config/$name"
        dst="$config/$name"
        if [ "$name" = nvim ] && [ ! -f "$src/init.lua" ] &&
           [ ! -f "$src/init.vim" ]; then
            printf 'Skipping nvim: submodule not ready\n'
            continue
        fi
        [ -d "$src" ] || continue
        if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
            continue
        fi
        if [ -e "$dst" ] || [ -L "$dst" ]; then
            mv -- "$dst" "$backup/$name" || exit 1
        fi
        ln -s -- "$src" "$dst" || exit 1
    done
    printf 'Backup directory: %s\n' "$backup"
)
```

Verify the links:

```sh
ls -ld "$HOME/.config/zsh" "$HOME/.config/kitty" \
    "$HOME/.config/tmux" "$HOME/.config/nvim"
```

An omitted component may be reported as missing. The Neovim link points to the initialized checkout, not to a GitHub URL. The symlink itself belongs to the local machine; do not commit the home-directory symlinks into Git.

## 4. Initialize each component

1. Follow [Zsh](.config/zsh/README.md) to install its tools, set ZDOTDIR and initialize plugins.
2. Follow [kitty](.config/kitty/README.md) to install the terminal and font.
3. Follow [tmux](.config/tmux/README.md) to install TPM and plugins.
4. Follow [Neovim](.config/nvim/README.md) to install editor prerequisites, initialize plugins and run health checks.

See each guide for its verification, everyday usage and troubleshooting.

## 5. Update and maintain

Review local changes in both repositories before pulling:

```sh
cd "$HOME/dotfiles"
git status --short
git submodule status
git pull --ff-only
# Only if the submodule is in use and its working tree is clean:
git submodule update --init --recursive
```

The last command checks out the submodule commit recorded by the parent, not the newest upstream commit automatically. Changes inside `.config/nvim` belong to the Neovim repository: commit/push them there, then update and commit the parent gitlink.

## 6. Roll back

Stop the affected application. Inspect the destination symlink and timestamped backup first. Example for kitty:

```sh
# Replace YOUR-BACKUP with the path printed in step 3.
backup="$HOME/.dotfiles-backup/YOUR-BACKUP"
dst="$HOME/.config/kitty"
if [ -L "$dst" ] &&
   [ "$(readlink "$dst")" = "$HOME/dotfiles/.config/kitty" ]; then
    rm "$dst"
fi
if [ -e "$backup/kitty" ] || [ -L "$backup/kitty" ]; then
    [ ! -e "$dst" ] && [ ! -L "$dst" ] && mv "$backup/kitty" "$dst"
fi
```

Repeat for the selected components. For Zsh, also restore the saved home-level `.zshenv` and revert the login shell if changed (see its guide). Do not remove the clone while active symlinks point into it.
