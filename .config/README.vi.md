# Cài đặt kitty + tmux + zsh + nvim

[English](README.md) | Tiếng Việt

Terminal theme Catppuccin Mocha. kitty là terminal, tmux chạy bên trong, zsh là shell và nvim là editor.
Mọi config đều nằm trong repo này và được symlink vào `$HOME`, nên không copy file. Để cập nhật một máy, chạy `git pull` trong `~/dotfiles`.

```
dotfiles/.config/
├── kitty/        -> ~/.config/kitty
├── tmux/         -> ~/.config/tmux     (KEYBINDINGS.md, scripts/)
├── zsh/          -> ~/.config/zsh      (.zshenv, .zshrc, aliases, fzf, bindings, plugins, starship)
└── nvim/         -> ~/.config/nvim     (git submodule: dqdq2608/nvim)
```

## Bước 0: lấy file và tạo symlink

```sh
git clone --recurse-submodules git@github.com:dqdq2608/dotfiles.git ~/dotfiles
mkdir -p ~/.config
```

Nếu bạn clone mà không có `--recurse-submodules`, thư mục `nvim` sẽ rỗng. Sửa bằng:

```sh
git -C ~/dotfiles submodule update --init
```

Sao lưu những gì đã có, vì `ln -sfn` không thay thế được thư mục thật:

```sh
for p in kitty tmux zsh nvim; do
  [ -e ~/.config/$p ] && [ ! -L ~/.config/$p ] && mv ~/.config/$p ~/.config/$p.old
done
```

Sau đó link cả bốn:

```sh
for p in kitty tmux zsh nvim; do ln -sfn ~/dotfiles/.config/$p ~/.config/$p; done
```

zsh cần thêm một file nữa để biết config nằm ở đâu (xem phần zsh). Các phần bên dưới chỉ hướng dẫn cài từng chương trình.

### Cập nhật về sau

```sh
cd ~/dotfiles && git pull --recurse-submodules
git submodule update --init
```

Lệnh đầu kéo repo này về. Lệnh thứ hai đưa `nvim` tới đúng commit mà repo này đang trỏ tới.

---

## kitty

### 1. Cài đặt

```sh
curl -L https://sw.kovidgoyal.net/kitty/installer.sh | sh /dev/stdin
ln -sf ~/.local/kitty.app/bin/kitty ~/.local/bin/kitty
kitty --version
```

Phiên bản phải là **0.49.2 trở lên**, vì shader cursor trail cần bản này.

### 2. Cài font

Config dùng JetBrains Mono. Thanh trạng thái của tmux dùng icon Nerd Font, nên tốt nhất là bản Nerd Font.

```sh
sudo apt install fonts-jetbrains-mono
fc-list | grep -i "JetBrains Mono"
```

### 3. Config

Đã link ở Bước 0.

### 4. Chạy và kiểm tra

1. Mở kitty. Nó khởi động ở chế độ toàn màn hình.
2. Di chuyển con trỏ. Phải có vệt mờ chuyển động đi theo.

### 5. Phím tắt

| Phím                     | Tác dụng                  |
| ------------------------ | ------------------------- |
| `Ctrl+Shift+F5`          | Tải lại `kitty.conf`      |
| `Ctrl+Shift+A`, rồi `m`  | Giảm độ mờ 0.05           |
| `Ctrl+Shift+A`, rồi `l`  | Tăng độ mờ 0.05           |
| `Ctrl+Shift+A`, rồi `1`  | Đặt độ mờ về 1            |

### Xử lý sự cố

- **Không có vệt con trỏ:** kitty cũ hơn 0.49.2.
- **Phím độ mờ không có tác dụng:** độ mờ mặc định là 1.0, hãy nhấn `m` trước. Hiệu ứng blur chỉ hiện khi dưới 1.0.
- **Không muốn toàn màn hình:** xóa dòng `start_as_fullscreen yes`.
- **Chỉ một shader chạy:** chỉ một dòng `custom_shaders` có hiệu lực. Hãy đổi dòng nào được bỏ comment.

---

## tmux

### 1. Cài đặt

```sh
sudo apt install tmux git fzf
tmux -V
```

Tùy chọn, cho một số popup:

| Công cụ   | Dùng cho                          |
| --------- | --------------------------------- |
| `lazygit` | `prefix g`                        |
| `zoxide`  | Chế độ zoxide của SessionX (`prefix o`) |
| `ssh`     | Chọn host SSH bằng `prefix S`     |

### 2. Config

Đã link ở Bước 0.

### 3. Cài trình quản lý plugin (TPM)

Thư mục `plugins/` bị gitignore, nên phải làm bước này trên mỗi máy mới:

```sh
git clone https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm
```

### 4. Cài plugin

1. Chạy `tmux` (bên trong kitty).
2. Nhấn `Ctrl+a`, rồi `Shift+I`.
3. Chờ thông báo "installed".

Bước này cài sensible, yank, resurrect, continuum, vim-tmux-navigator, thumbs, fzf, fzf-url, theme Catppuccin và SessionX.

Nếu còn thiếu, nhấn lại `Ctrl+a` `Shift+I`. Để cập nhật, dùng `Ctrl+a` `Shift+U`.

### 5. Tải lại sau khi sửa

Nhấn `Ctrl+a`, rồi `r`. Hoặc từ shell:

```sh
tmux source-file ~/.config/tmux/tmux.conf
```

### 6. Kiến thức cơ bản

- Prefix là **`Ctrl+a`**. `Ctrl+b` đã tắt.
- Window và pane đánh số từ 1, và window tự đánh số lại khi đóng một cái.
- Chuột đã bật. Copy mode dùng phím vi (`v` để chọn).
- Session tự lưu mỗi phút và khôi phục ở lần chạy `tmux` kế tiếp. `nvim` và `claude --continue` được mở lại.

### 7. Phím dùng hằng ngày

`prefix` nghĩa là `Ctrl+a`. Danh sách đầy đủ: [`tmux/KEYBINDINGS.md`](tmux/KEYBINDINGS.md).

| Phím                     | Tác dụng                               |
| ------------------------ | -------------------------------------- |
| `prefix c`               | Window mới (cùng thư mục)              |
| `prefix \|` / `prefix -` | Chia trái-phải / trên-dưới             |
| `prefix h` `j` `k` `l`   | Đổi cỡ pane (giữ để lặp)               |
| `prefix m`               | Phóng to pane                          |
| `prefix x`               | Đóng pane                              |
| `prefix b`               | Tách pane thành window riêng           |
| `prefix Space`           | Window trước đó                        |
| `prefix o`               | Chọn session bằng SessionX             |
| `prefix w`               | Popup menu                             |
| `prefix T`               | Popup scratch (nhấn lại để đóng)       |
| `prefix g`               | Popup lazygit                          |
| `prefix S`               | Chọn host SSH                          |

### Xử lý sự cố

- **`Shift+I` không làm gì:** chưa clone TPM. Làm lại bước 3.
- **Icon hiện thành ô vuông:** cài Nerd Font.
- **Màu sai:** hãy chạy tmux bên trong kitty.
- **Không copy được vào clipboard:** kiểm tra plugin `tmux-yank` đã cài chưa.

---

---

## zsh

### 1. Cài đặt

```sh
sudo apt install zsh git fzf fd-find bat eza zoxide
curl -sS https://starship.rs/install.sh | sh
zsh --version
```

`eza`, `bat`, `zoxide`, `fzf`, `fd-find` và `starship` được dùng bởi alias, prompt và fuzzy finder. `gammastep` là tùy chọn, cho alias `night` và `day`. Dùng Nerd Font trong kitty để icon của prompt hiển thị đúng.

Nếu `eza` không có trong nguồn `apt` của bạn, cài từ <https://github.com/eza-community/eza>.

### 2. Cho zsh biết config nằm ở đâu

Config nằm trong `~/.config/zsh`, nên zsh cần biến `ZDOTDIR`. Tạo một file trong `$HOME`:

```sh
echo 'export ZDOTDIR="$HOME/.config/zsh"' > ~/.zshenv
```

File này không có trong repo, vì nó nằm ngoài `.config`.

### 3. Đặt làm shell mặc định

```sh
chsh -s "$(command -v zsh)"
```

Đăng xuất rồi đăng nhập lại. Kiểm tra bằng `echo $SHELL`.

### 4. Lần chạy đầu tiên

Mở cửa sổ kitty mới. Ở lần đầu, `plugins.zsh` tự clone các plugin (`zsh-autosuggestions`, `zsh-vi-mode`, `fast-syntax-highlighting`, `zsh-history-substring-search`) vào `~/.config/zsh/plugins`. Bước này cần internet và mất vài giây. Thư mục đó đã nằm trong gitignore.

Cập nhật plugin về sau bằng lệnh `zplugin-update`.

### Các file

| File             | Công dụng                                    |
| ---------------- | -------------------------------------------- |
| `.zshenv`        | `PATH`, `EDITOR`, thư mục XDG, pager, config starship |
| `.zshrc`         | lịch sử, option, completion, nạp các file bên dưới |
| `aliases.zsh`    | `ls`/`ll`/`la`/`tree` qua eza, `cat` qua bat, `night`/`day` |
| `fzf.zsh`        | giao diện fzf và bộ chọn file `Ctrl+T` / `Ctrl+F` |
| `bindings.zsh`   | phím tắt tự định nghĩa                       |
| `plugins.zsh`    | trình nạp plugin                             |
| `prompt.zsh`, `starship.toml` | prompt starship                 |

### Xử lý sự cố

- **Prompt như zsh trơn và `.zshrc` bị bỏ qua:** thiếu `~/.zshenv` hoặc `ZDOTDIR` sai.
- **`$SHELL` vẫn là bash:** hãy đăng xuất hẳn sau khi `chsh`.
- **`command not found: starship`, `zoxide` hoặc `eza`:** cài chúng (bước 1).
- **`cat` lỗi:** alias dùng `batcat`. Trên hệ thống mà file chạy tên là `bat`, hãy sửa `aliases.zsh`.
- **Plugin không cài được:** kiểm tra internet, rồi chạy `rm -rf ~/.config/zsh/plugins` và mở shell mới.
- **Icon hiện thành ô vuông:** cài Nerd Font.

---

## nvim

`~/.config/nvim` là một git submodule của repo này, trỏ tới [`dqdq2608/nvim`](https://github.com/dqdq2608/nvim). Bước 0 đã tải và link nó rồi.

### 1. Cài đặt

Neovim **0.11 trở lên**. `apt` thường quá cũ, nên nếu `nvim --version` thấp hơn thì dùng bản tarball:

```sh
curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
sudo rm -rf /opt/nvim-linux-x86_64
sudo tar -C /opt -xzf nvim-linux-x86_64.tar.gz
sudo ln -sf /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim
```

Các công cụ mà plugin gọi tới:

```sh
sudo apt install git ripgrep fd-find build-essential nodejs npm unzip
```

`ripgrep` dùng cho tìm kiếm của Telescope, `build-essential` để build parser Treesitter, `nodejs` và `npm` cho language server của Mason và Copilot. Dùng Nerd Font trong kitty để icon hiển thị đúng.

### 2. Lần chạy đầu tiên

1. Chạy `nvim`. lazy.nvim tự cài toàn bộ plugin. Chờ xong rồi khởi động lại.
2. Mason cài các language server. Kiểm tra bằng `:Mason`.
3. Kiểm tra tổng thể bằng `:checkhealth`.
4. Với Copilot, chạy `:Copilot auth` và làm theo hướng dẫn trên trình duyệt.

Phiên bản plugin được khóa trong `lazy-lock.json`. Khôi phục bằng `:Lazy restore`.

### Khi sửa config nvim

File nvim thuộc về repo kia. Commit và push bên trong `~/dotfiles/.config/nvim`, rồi commit con trỏ submodule mới trong `~/dotfiles` để các máy khác nhận được khi `git pull`:

```sh
cd ~/dotfiles/.config/nvim && git add -A && git commit -m "..." && git push
cd ~/dotfiles && git add .config/nvim && git commit -m "chore(nvim): update submodule" && git push
```

### Xử lý sự cố

- **`~/.config/nvim` rỗng:** chạy `git -C ~/dotfiles submodule update --init`.
- **Lỗi khi khởi động về phiên bản Neovim:** nâng cấp lên 0.11+.
- **Build Treesitter thất bại:** thiếu `build-essential`.
- **Telescope live grep không tìm ra gì:** thiếu `ripgrep`.
- **Không thấy `fd`:** Ubuntu đặt tên là `fdfind`. Chạy `ln -s "$(command -v fdfind)" ~/.local/bin/fd`.
- **Icon hiện thành ô vuông:** cài Nerd Font.

---

## Thứ tự nhanh

1. Cài kitty (0.49.2+), Nerd Font, tmux, git, zsh cùng các công cụ của nó, nvim (0.11+).
2. Clone với `--recurse-submodules` và chạy các lệnh link ở Bước 0.
3. Tạo `~/.zshenv`, chạy `chsh`, đăng xuất rồi đăng nhập lại.
4. Clone TPM, rồi mở kitty, chạy `tmux`, nhấn `Ctrl+a` `Shift+I`.
5. Chạy `nvim` một lần để nó cài plugin.
