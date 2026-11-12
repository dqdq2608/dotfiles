#!/bin/bash
# Session/window switcher. Each line: <target>\t<display>; fzf shows only the display.

current=$(tmux display -p '#S')
mauve=$'\e[38;2;203;166;247m' blue=$'\e[38;2;137;180;250m' green=$'\e[38;2;166;227;161m'
grey=$'\e[38;2;108;112;134m' text=$'\e[38;2;205;214;244m' bold=$'\e[1m' reset=$'\e[0m'

target=$(
	tmux list-sessions -F '#S' | grep -v '^_popup_' | while IFS= read -r s; do
		n=$(tmux display -p -t "$s" '#{session_windows}')
		mark=" "; [ "$s" = "$current" ] && mark="${green}●"
		printf '%s\t%s %s%s  %s%s %s(%s)%s\n' "$s" "$mark" "$mauve$bold" "" "$s" "$reset" "$grey" "$n" "$reset"
		tmux list-windows -t "$s" -F "#S:#I	#I	#W	#{?window_active,*,}" |
			while IFS=$'\t' read -r t i w a; do
				printf '%s\t    %s%s%s  %s%s%s %s%s\n' "$t" "$blue" "$i" "$reset" "$text" "$w" "$reset" "$green$a" "$reset"
			done
	done |
		fzf --ansi --layout=reverse-list --delimiter='\t' --with-nth=2 \
			--border=rounded --border-label=' 󰖯 Sessions ' --border-label-pos=3 \
			--prompt='  ' --pointer='▌' --marker='+' \
			--header=' enter switch · esc close' --header-first \
			--preview='tmux capture-pane -ep -t {1}' \
			--preview-window='right,60%,border-left' \
			--color='bg+:#313244,fg+:#cdd6f4,hl:#f38ba8,hl+:#f38ba8,pointer:#cba6f7,prompt:#cba6f7,header:#6c7086,border:#cba6f7,label:#cba6f7,info:#6c7086,separator:#45475a' |
		cut -f1
)

[ -n "$target" ] && tmux switch-client -t "$target"
