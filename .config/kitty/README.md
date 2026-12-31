# kitty

GPU-accelerated terminal with Catppuccin Mocha, a motion-blur cursor trail and fullscreen startup.

[Back to dotfiles installation](../../README.md)

Deploy the config using the parent guide, then install kitty and the font.

```sh
sudo apt install fontconfig unzip
```

The font also supplies glyphs for Starship, eza and tmux.

## 1. Install kitty

The checked-in config declares **kitty 0.49.2 or newer** to support its motion-blur cursor shader. Check the version rather than assuming the system package is recent enough.

Follow the [official kitty installation guide](https://sw.kovidgoyal.net/kitty/binary/). For the user-local installer (inspect the downloaded script first):

```sh
curl -fsSL https://sw.kovidgoyal.net/kitty/installer.sh -o /tmp/kitty-installer.sh
sh /tmp/kitty-installer.sh
mkdir -p "$HOME/.local/bin"
ln -sfn "$HOME/.local/kitty.app/bin/kitty" "$HOME/.local/bin/kitty"
ln -sfn "$HOME/.local/kitty.app/bin/kitten" "$HOME/.local/bin/kitten"
kitty --version
```

If kitty is not found, verify that `~/.local/bin` is in PATH. For application launchers, follow the desktop integration section of the official installation guide.

## 2. Install JetBrains Mono Nerd Font

The current `kitty.conf` requests `JetBrains Mono`. Plain JetBrains Mono alone does not guarantee the icons used by Starship, eza and the tmux theme.

Download **JetBrainsMono.zip** from the [Nerd Fonts releases](https://github.com/ryanoasis/nerd-fonts/releases/latest) and extract it to `~/.local/share/fonts`:

```sh
mkdir -p "$HOME/.local/share/fonts/JetBrainsMono"
unzip "$HOME/Downloads/JetBrainsMono.zip" -d "$HOME/.local/share/fonts/JetBrainsMono"
fc-cache -f
fc-list | grep -i 'JetBrains.*Nerd'
```

Use the exact installed font family in `~/.config/kitty/kitty.conf`, for example:

```conf
font_family JetBrainsMono Nerd Font Mono
```

Verify the family name with `fc-list` or `kitten choose-fonts`. If you change the linked config, the change appears in your Git working tree.

## 3. Start and verify kitty

Open kitty. Its startup session is defined in `session.conf`, which contains `os_window_state fullscreen`. Cursor movement should display a motion-blur trail. kitty starts the configured/login shell; it does not automatically start tmux in the current session file.

| Key | Action |
| --- | --- |
| `Ctrl+Shift+F5` | Reload kitty configuration |
| `Ctrl+Shift+A`, then `m` | Decrease opacity by 0.05 |
| `Ctrl+Shift+A`, then `l` | Increase opacity by 0.05 |
| `Ctrl+Shift+A`, then `1` | Restore full opacity |

To disable fullscreen, remove or change the fullscreen state in `session.conf`, or disable the `startup_session` setting in `kitty.conf`. Blurring is compositor-dependent and visible only below full opacity.
## Troubleshooting

| Symptom | Solution |
|---|---|
| kitty not found | Verify `~/.local/bin` is on PATH and the binary symlinks resolve. |
| No cursor trail | Check kitty version, shader support and `cursor_trail`. |
| Icons are boxes | Select the exact installed Nerd Font family. |
| Opacity seems unchanged | Opacity starts at 1.0; decrease it first. Blur depends on the compositor. |
| Fullscreen is unwanted | Change `session.conf` or disable the startup session in `kitty.conf`. |

Reload with Ctrl+Shift+F5 after editing. Update kitty using the official installer or your chosen package manager.
