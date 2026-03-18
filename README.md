# Debian Console Layout

A tmux-based terminal dashboard for Kali/Debian Linux — featuring system info, an Ollama AI model selector, and live system monitoring.

![How It Looks](HowItLooks.png)

---

## What's Inside

| Pane | Content |
|------|---------|
| Left | `fastfetch` system info + interactive shell |
| Top-right | Ollama AI model selector |
| Bottom-right | `btop` — CPU, RAM & GPU monitor |

---

## Requirements

- `tmux`
- `fastfetch`
- `btop` (with GPU support — installer included)
- `ollama` (optional, needed for the model selector)
- `xclip` (for clipboard copy support)

---

## Installation

**1. Install dependencies:**
```bash
bash install.sh
```

**2. (Optional) Install btop with GPU support:**
```bash
bash install_btop_gpu.sh
```

**3. Deploy to system + register keyboard shortcut:**
```bash
bash setup.sh
```

> Default shortcut: `Super + Enter`
> Edit `setup.sh` to change it before running.

---

## Usage

Press **Super + Enter** to launch the dashboard, or run directly:

```bash
bash ~/.local/bin/debian-console
```

### Keyboard shortcuts inside the dashboard

| Shortcut | Action |
|----------|--------|
| `Ctrl+B` + arrow keys | Switch between panes |
| `Ctrl+B` + `z` | Zoom / unzoom current pane |
| `Ctrl+B` + `d` | Detach session |
| `Ctrl+B` + `x` | Close current pane |
| Click + drag | Select & copy text to clipboard |

---

## Customization

- **Layout:** edit `launcher.sh`
- **Colors / status bar:** edit `tmux.conf`
- **Fastfetch logo:** change `--logo Kali` in `launcher.sh` to any logo from `fastfetch --list-logos`

---

## Inspired by

[Cool Konsole Layout for Fedora](https://github.com/amaffiotto/Cool-Konsole-Layout-for-fedora) — a KDE Plasma terminal layout for Fedora.
