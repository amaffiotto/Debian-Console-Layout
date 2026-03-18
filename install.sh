#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "╔══════════════════════════════════════════╗"
echo "║  Debian Console Layout - Installer       ║"
echo "╚══════════════════════════════════════════╝"
echo ""

check_or_install() {
    local cmd="$1"
    local pkg="${2:-$1}"
    if command -v "$cmd" &>/dev/null; then
        echo "[+] $cmd is already installed."
    else
        echo "[*] Installing $pkg..."
        sudo apt-get install -y "$pkg"
        echo "[+] $pkg installed."
    fi
}

# Update package lists
echo "[*] Updating package lists..."
sudo apt-get update -qq || true

echo ""
echo "--- Checking dependencies ---"
echo ""

# tmux
check_or_install tmux

# fastfetch (available in Kali and recent Debian/Ubuntu)
check_or_install fastfetch

# btop (available in Debian 12+, Ubuntu 22.04+, Kali)
check_or_install btop

# ollama - has its own installer, just warn if missing
if ! command -v ollama &>/dev/null; then
    echo "[!] ollama not found."
    echo "    Install it with:"
    echo "      curl -fsSL https://ollama.com/install.sh | sh"
    echo "    Then pull a model:"
    echo "      ollama pull llama3"
else
    echo "[+] ollama is already installed ($(ollama --version 2>/dev/null || echo 'version unknown'))."
fi

echo ""
echo "--- Making scripts executable ---"
chmod +x "$SCRIPT_DIR/launcher.sh"
chmod +x "$SCRIPT_DIR/ollama_selector.sh"
echo "[+] Done."

echo ""
echo "╔══════════════════════════════════════════╗"
echo "║  Setup complete! Run: ./launcher.sh      ║"
echo "╚══════════════════════════════════════════╝"
echo ""
echo "Keyboard shortcuts inside the dashboard:"
echo "  Ctrl+B + arrow keys  — switch between panes"
echo "  Ctrl+B + z           — zoom/unzoom current pane"
echo "  Ctrl+B + d           — detach session"
echo "  Ctrl+B + x           — close current pane"
