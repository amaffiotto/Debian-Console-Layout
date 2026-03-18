#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SESSION="debian-dashboard"

# Reattach if session already exists
if tmux has-session -t "$SESSION" 2>/dev/null; then
    echo "Session '$SESSION' already exists. Attaching..."
    tmux attach -t "$SESSION"
    exit 0
fi

# Detect system monitor (prefer btop, fallback to htop, then top)
if command -v btop &>/dev/null; then
    MONITOR="btop"
elif command -v htop &>/dev/null; then
    MONITOR="htop"
else
    MONITOR="top"
fi

# Ensure btop uses a transparent background
ensure_btop_transparency() {
    local conf_dir="$HOME/.config/btop"
    local conf_file="$conf_dir/btop.conf"
    mkdir -p "$conf_dir"
    if [[ -f "$conf_file" ]]; then
        if grep -q '^#\?\s*theme_background' "$conf_file"; then
            sed -i 's/^#\?\s*theme_background.*/theme_background = False/' "$conf_file"
        else
            echo 'theme_background = False' >> "$conf_file"
        fi
    else
        echo 'theme_background = False' > "$conf_file"
    fi
}

if [[ "$MONITOR" == "btop" ]]; then
    ensure_btop_transparency
fi

# Create a new detached session (initial window, pane 0)
tmux new-session -d -s "$SESSION"

# Load project-local tmux config
tmux source-file "$SCRIPT_DIR/tmux.conf"

# --- Build the layout ---

# Pane 0 (left, full height): fastfetch + interactive shell
tmux send-keys -t "$SESSION:0.0" "clear; fastfetch --logo Kali; exec \$SHELL" Enter

# Split left pane horizontally → creates pane 1 on the right
tmux split-window -h -t "$SESSION:0.0"

# Pane 1 (right-top): ollama model selector
tmux send-keys -t "$SESSION:0.1" "bash '$SCRIPT_DIR/ollama_selector.sh'" Enter

# Split right pane vertically → creates pane 2 on the bottom-right
# -p 45 gives the monitor 45% of the right column height
tmux split-window -v -t "$SESSION:0.1" -p 45

# Pane 2 (right-bottom): system monitor
tmux send-keys -t "$SESSION:0.2" "$MONITOR" Enter

# Focus the ollama selector pane
tmux select-pane -t "$SESSION:0.1"

# Attach to the session
tmux attach -t "$SESSION"
