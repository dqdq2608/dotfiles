#!/bin/bash

# Define session name for scratchpad
session="_popup_scratchpad"

# Create session if it doesn't exist
if ! tmux has -t "$session" 2>/dev/null; then
	tmux new-session -d -s "$session"
fi

# Set every time: resurrect can recreate this session without its options
tmux set-option -t "$session" status off
# drop leftovers from the old no-prefix setup on restored/existing sessions
tmux set-option -u -t "$session" key-table
tmux set-option -u -t "$session" prefix

# Attach to the scratchpad session inside the popup
exec tmux attach -t "$session" >/dev/null
