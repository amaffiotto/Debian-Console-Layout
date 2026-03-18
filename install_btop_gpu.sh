#!/usr/bin/env bash
set -euo pipefail

wget -q https://github.com/aristocratos/btop/releases/latest/download/btop-x86_64-linux-musl.tbz
tar -xjf btop-x86_64-linux-musl.tbz
sudo ./btop/install.sh
rm -rf btop btop-x86_64-linux-musl.tbz
echo "Done! btop with GPU support installed."
