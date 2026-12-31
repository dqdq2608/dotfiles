# Zsh + Starship

Modular Zsh configuration with vi mode, automatic plugin loading, fuzzy search, zoxide and a custom Starship prompt.

[Back to dotfiles installation](../../README.md)

## Prerequisites

Complete cloning and symlink deployment in the parent guide before starting the configured shell.

```sh
sudo apt install zsh fzf zoxide eza bat fd-find
```

Install Starship using its [official guide](https://starship.rs/guide/):

```sh
mkdir -p "$HOME/.local/bin"
curl -fsSL https://starship.rs/install.sh -o /tmp/starship-install.sh
# Inspect the downloaded script before executing it.
sh /tmp/starship-install.sh -b "$HOME/.local/bin"
export PATH="$HOME/.local/bin:$PATH"
starship --version
```

If your distribution has no package for a tool, follow its upstream installation instructions. See the [kitty font guide](../kitty/README.md) for Nerd Font installation; Starship and eza use those glyphs.

| File | Purpose |
|---|---|
| `.zshenv` | Environment, XDG paths and editor |
| `.zshrc` | Main interactive setup |
| `aliases.zsh` | Command aliases |
| `bindings.zsh` | Vi-mode hooks and custom keys |
| `fzf.zsh` | Fuzzy file search and previews |
| `plugins.zsh` | Automatic cloning and plugin update command |
| `prompt.zsh`, `starship.toml` | Prompt initialization and appearance |

Optional: `lf` for terminal file browsing, `gammastep` for night/day aliases, and `mpv` for the stream alias (adjust its video device). The `dotfiles` alias assumes a separate bare repository at `~/.dotfiles`; it is not needed for clone-and-symlink installation.

## 1. Create state and cache directories

The config stores history under `$XDG_STATE_HOME/zsh` and completion metadata under `$XDG_CACHE_HOME/zsh`.

```sh
mkdir -p "$HOME/.local/state/zsh" "$HOME/.cache/zsh"
```

## 2. Set ZDOTDIR

Zsh initially looks for `~/.zshenv`. Merely linking `~/.config/zsh` will not make Zsh discover these files.

Back up any existing home-level `.zshenv`, then create a small bootstrap:

```sh
if [ -e "$HOME/.zshenv" ] || [ -L "$HOME/.zshenv" ]; then
    mv "$HOME/.zshenv" "$HOME/.zshenv.bak.$(date +%Y%m%d-%H%M%S)-$$" || exit 1
fi

cat > "$HOME/.zshenv" <<'ZSHENV'
export ZDOTDIR="$HOME/.config/zsh"
export XDG_CACHE_HOME="$HOME/.cache"
source "$ZDOTDIR/.zshenv"
ZSHENV
```

The explicit cache variable is intentional: the repository currently exports `XDG_CONFIG_CACHE`, but `.zshrc` reads `XDG_CACHE_HOME`. This bootstrap supplies the standard variable. The repo's `.zshenv` also sets the other XDG directories, editor, user-local PATH and Starship configuration path.

If your old `.zshenv` contains custom environment variables you still need, merge them into the new bootstrap after reviewing the backup.

## 3. Start Zsh and initialize plugins

```sh
env -u ZDOTDIR zsh
```

On the first interactive launch, `plugins.zsh` clones these plugins automatically into `~/.config/zsh/plugins/`:

- zsh-autosuggestions
- zsh-vi-mode
- fast-syntax-highlighting
- zsh-history-substring-search

No Oh My Zsh or external plugin manager is required. Starship and zoxide are initialized automatically by the config. Wait for the initial plugin installation to finish before testing key bindings.

Verify from Zsh:

```zsh
echo "$ZDOTDIR"
echo "$STARSHIP_CONFIG"
echo "$XDG_CACHE_HOME"
command -v zoxide starship fzf
zsh -n "$ZDOTDIR/.zshrc"
```

Check that the prompt shows the OS/directory/Git information and that aliases such as `ll` work. To use Zsh as your login shell, only after testing:

```sh
chsh -s "$(command -v zsh)"
```

Log out and back in for the login-shell change to take effect.

## 4. Daily shell usage

| Command / key | Action |
| --- | --- |
| `ll`, `la`, `tree` | eza listings and tree view |
| `cat` | batcat |
| `z <directory>` | zoxide directory navigation |
| `Ctrl+T` | Custom fzf file picker, excluding hidden files |
| `Ctrl+R` | fzf history search (if its widget is loaded) |
| `Ctrl+Left` / `Ctrl+Right` | Move by word |
| `Ctrl+\\` | Toggle autosuggestions |
| Up / Down | History substring search |
| `zplugin-update` | Update the four Zsh plugins |
| `exec zsh` | Start a fresh shell after config changes |

The config sources Debian/Ubuntu's fzf integration from `/usr/share/doc/fzf/examples/` when present. If a newer upstream fzf is installed without those scripts, add its supported shell integration (for modern versions, `source <(fzf --zsh)`) to `.zshrc` before the custom bindings, avoiding duplicate initialization. See [fzf shell integration](https://github.com/junegunn/fzf#setting-up-shell-integration).

## Troubleshooting and maintenance

| Symptom | Solution |
|---|---|
| Config ignored | Check the home-level `.zshenv`, ZDOTDIR and linked directory. |
| Completion cache error | Create `~/.cache/zsh` and export `XDG_CACHE_HOME`. |
| zoxide or starship missing | Install them and confirm they are on PATH. |
| `ls` or `cat` fails | Ensure eza and batcat exist; change `aliases.zsh` and `fzf.zsh` if your system uses `bat` instead. |
| fzf history unavailable | Check that the shell integration is loaded and compatible with the installed fzf version. |

Run `zplugin-update` to update the four Zsh plugins, then `exec zsh` to start a new shell. The plugin directory is gitignored. If undoing the setup, restore your backed-up home-level `.zshenv` and previous login shell before unlinking the config.
