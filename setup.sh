#!/usr/bin/env bash
set -euo pipefail

mkdir -p ~/.local/bin

cp ~/Documents/Debian-Console-Layout/launcher.sh ~/.local/bin/debian-console
cp ~/Documents/Debian-Console-Layout/ollama_selector.sh ~/.local/bin/ollama_selector.sh
cp ~/Documents/Debian-Console-Layout/tmux.conf ~/.local/bin/tmux.conf
chmod +x ~/.local/bin/debian-console ~/.local/bin/ollama_selector.sh

gsettings set org.gnome.settings-daemon.plugins.media-keys custom-keybindings "['/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/', '/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1/', '/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom2/']"

gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom2/ name 'Debian Console'

gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom2/ command 'gnome-terminal --maximize -- bash /home/amaffiotto/.local/bin/debian-console'

gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom2/ binding '<Super>Return'

echo "Done! Press Super+Enter to launch."
