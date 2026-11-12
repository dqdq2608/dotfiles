# tmux Keybindings

Prefix: **`Ctrl+a`** (written `prefix` below). `Ctrl+b` is unbound.

## Prefix

| Key | Action | Source |
|-----|--------|--------|
| `prefix Ctrl+a` | Send literal `Ctrl+a` to the program | tmux.conf |
| `prefix a` | Last window | tmux-sensible |
| `prefix c` | New window (current path) | tmux.conf |
| `prefix x` | Kill pane | tmux.conf |
| `prefix b` | Break pane into its own window | tmux.conf |
| `prefix \|` | Split left/right (current path) | tmux.conf |
| `prefix -` | Split top/bottom (current path) | tmux.conf |
| `prefix h` / `j` / `k` / `l` | Resize pane 5 cells left/down/up/right (repeatable) | tmux.conf |
| `prefix m` | Zoom / unzoom pane (repeatable) | tmux.conf |
| `prefix r` | Reload config | tmux.conf |
| `prefix R` | Reload config | tmux-sensible |
| `prefix p` / `n` | Previous / next window | tmux default |
| `prefix Ctrl+p` / `Ctrl+n` | Previous / next window | tmux-sensible |
| `prefix 1`…`9` | Go to window N | tmux default |
| `prefix ,` | Rename window | tmux default |
| `prefix $` | Rename session | tmux default |
| `prefix d` | Detach | tmux default |
| `prefix [` | Enter copy mode | tmux default |
| `prefix ]` | Paste buffer | tmux default |
| `prefix :` | Command prompt | tmux default |
| `prefix ?` | List all keys | tmux default |

## Popups

| Key | Action | Source |
|-----|--------|--------|
| `prefix w` | Session/window switcher (fzf with preview) | scripts/tmux-menu.sh |
| `prefix T` | Scratchpad terminal popup | scripts/tmux-scratch.sh |
| `prefix g` | lazygit in current path | tmux.conf |
| `prefix S` | SSH host picker from `~/.ssh/config`, opens a new window | scripts/tmux-ssh.sh |
| `prefix o` | SessionX session manager | tmux-sessionx |
| `prefix F` | tmux-fzf menu | tmux-fzf |
| `prefix u` | Pick a URL from the pane and open it | tmux-fzf-url |
| `prefix Space` | tmux-thumbs: hint-copy text on screen | tmux-thumbs |

> `tmux.conf` binds `prefix Space` to last-window, but tmux-thumbs loads later and takes over the key. Use `prefix a` for last window.

### Inside the scratchpad (`prefix T`)

The scratchpad has no prefix; these keys work directly:

| Key | Action |
|-----|--------|
| `T` | Close (detach) the popup |
| `Ctrl+[` | Copy mode |
| `t`, `q` | Typed as normal characters |

### Inside the switcher (`prefix w`)

| Key | Action |
|-----|--------|
| type | Filter (prompt at the bottom) |
| `Enter` | Switch to selected session/window |
| `Esc` | Close |

### Inside SessionX (`prefix o`)

| Key | Action |
|-----|--------|
| `Enter` | Accept |
| `Ctrl+y` | New window with zoxide |
| `Ctrl+e` | New window |
| `Ctrl+r` | Rename session |
| `Alt+Backspace` | Kill session |
| `Ctrl+t` | Tree mode |
| `Ctrl+w` | Window mode |
| `Ctrl+x` | Browse config path (`~/dotfiles`) |
| `Ctrl+b` | Back |
| `Ctrl+p` / `Ctrl+n` | Select up / down |
| `Ctrl+u` / `Ctrl+d` | Scroll preview up / down |
| `Esc` | Abort |

## No prefix: pane navigation (vim-tmux-navigator)

Works across tmux panes and Neovim splits.

| Key | Action |
|-----|--------|
| `Ctrl+h` / `j` / `k` / `l` | Move to pane left/down/up/right |
| `Ctrl+\` | Previous pane |

## Copy mode (vi keys)

| Key | Action | Source |
|-----|--------|--------|
| `v` | Begin selection | tmux.conf |
| `y` | Copy selection to system clipboard | tmux-yank |
| `Y` | Paste selection at the prompt (no clipboard) | tmux-yank |
| `Alt+y` | Copy selection to clipboard and paste it at the prompt | tmux-yank |
| `!` | Copy selection without the trailing newline | tmux-yank |
| `Ctrl+h/j/k/l` | Move between panes | vim-tmux-navigator |
| Mouse drag | Select (stays in copy mode on release) | tmux.conf |

## Yank (normal mode)

| Key | Action |
|-----|--------|
| `prefix y` | Copy current command line to clipboard |
| `prefix Y` | Copy pane's current directory to clipboard |

## Sessions: save and restore (tmux-resurrect / continuum)

| Key | Action |
|-----|--------|
| `prefix Ctrl+s` | Save sessions |
| `prefix Ctrl+r` | Restore sessions |

Continuum saves automatically every minute and restores when tmux starts.

## Plugin manager (tpm)

| Key | Action |
|-----|--------|
| `prefix I` | Install plugins |
| `prefix U` | Update plugins |
| `prefix Alt+u` | Remove plugins no longer in tmux.conf |
