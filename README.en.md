# umbriel-dotfiles

[English](README.en.md) · [Bahasa Indonesia](README.md)

[![Umbriel v1](https://img.shields.io/badge/Umbriel-v1.0.0-fbf099?logo=linux&logoColor=110f3d)](https://github.com/noctalia-dev/umbriel) [![Arch Linux](https://img.shields.io/badge/Arch%20Linux-rolling-1794d5?logo=archlinux&logoColor=white)](https://archlinux.org/) [![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

**Umbriel v1** desktop config (Noctalia's Wayland compositor) with a flat **orange** theme — a rewrite of [`mango-dotfiles`](https://github.com/rwetyu912-stack/mango-dotfiles).

Clone it, run `install.sh`, then pick Umbriel in your display manager. 🧡

> Umbriel v1.0.0 was released on 8 Dec 2026. Upstream: [`noctalia-dev/umbriel`](https://github.com/noctalia-dev/umbriel). Docs: <https://docs.noctalia.dev/umbriel/>.

## Contents

```
config/
├── umbriel/config.toml      # compositor: colors, layout, 89 keybinds
├── waybar/
│   ├── config.jsonc         # umbriel/workspaces + umbriel/window
│   └── style.css            # flat, short centered │ separators, opacity 1
├── mako/config              # orange notification theme
└── systemd/user/
    ├── waybar.service
    ├── swaybg.service       # orange.png wallpaper
    └── mako.service
bin/                         # waybar-cpu, waybar-notif, shot, rec-toggle, etc.
wallpaper/orange.png
install.sh
```

## Install

Umbriel v1 **is available in the official `extra` repo** (versions at audit time: `umbriel 1.0.0-1`, `xdg-desktop-portal-umbriel 1.0.0-2`, `noctalia 5.7.0-1`). No AUR needed.

```bash
sudo pacman -S --needed umbriel xdg-desktop-portal-umbriel noctalia
```

> `noctalia` is optional, but the `Mod` keybind uses its launcher. Without it, use `Mod+Slash` for fuzzel.

Then:

```bash
git clone https://github.com/rwetyu912-stack/umbriel-dotfiles.git
cd umbriel-dotfiles
./install.sh
```

`install.sh` backs up old configs to `~/.config-backup-umbriel-<timestamp>/`, replaces `/home/topi` with `$HOME`, then runs `daemon-reload` + `enable --now` for `waybar`, `mako`, and `swaybg`.

**Note:** run it inside a Wayland/Umbriel session so `systemctl --user` is available.

## Check first

```bash
umbriel outputs          # check output name (default: DP-1)
umbriel config validate  # should be clean
```

Change `DP-1` in `[output.DP-1]` if your monitor uses a different name (e.g. `eDP-1`).

## Color palette (from `orange.png`)

| Role | Hex |
|---|---|
| Bar background / backdrop | `#2d120a` |
| Primary text (lightened orange) | `#f8d9b6` |
| Waybar accent / kernel | `#e8810c` |
| CPU | `#e37a0d` |
| RAM | `#d8670a` |
| Clock | `#cb5902` |
| Separator | `#b64c03` |
| Urgent / disconnected | `#eea049` |
| Umbriel secondary accent | `#d36207` |
| Umbriel unfocused border | `#6b4a3c` |

Flat look: `corner_radius = 0`, shadows off, blur radius 3 (no glow).

## Key keybinds

| Key | Action |
|---|---|
| `Mod` | Noctalia launcher (requires `noctalia`) |
| `Mod+Slash` | Fuzzel (alternative launcher) |
| `Mod+Return` / `Mod+T` | foot |
| `Mod+Q` | Close window |
| `Mod+Escape` | Quit session |
| `Mod+.` | Emoji picker (rofimoji → fuzzel → clipboard) |
| `Mod+Shift+.` | Consume window to the right |
| `Mod+1..9` | Switch workspace |
| `Mod+Shift+1..9` | Move window to workspace |
| `Mod+Shift+Space` / `Mod+Space` | Scratchpad |
| `Mod+S` / `Mod+Alt+S` / `Mod+Ctrl+S` | Screenshot (grim / window / area) |
| `Mod+Alt+V` | Screen recording |
| `Mod+X` | Power menu |
| `Mod+O` | Overview |
| `Mod+Ctrl+R` | Reload config |
| `Mod+Shift+Slash` | Edit config.toml |

`Mod` = Super on a native session, Alt when Umbriel runs nested.

In Umbriel, `Mod+Period` defaults to *window-consume-right*. This repo moves it to `Mod+Shift+.` so `Mod+.` can be the emoji picker — same as the Mango variant.

## Memory archive

OpenCode memory + chat live in a separate repo: [`opencode-memory`](https://github.com/rwetyu912-stack/opencode-memory). Clone it and run `./restore.sh` on a new machine.

## Notes

- Waybar 0.16.0+ ships the `umbriel/workspaces` and `umbriel/window` modules (no patch needed).
- `enable-bar-scroll = true` → scroll on the bar to switch workspaces.
- Default layout is `dwindle` (like Mango's `tile`). Change `[layout] mode = "scrolling"` for Umbriel/niri-style scrolling.
- Window borders are off (`border_width = 0`) — no ring around programs.
- Wallpaper and notifications stay in sync: `swaybg.service` → `orange.png`, Mako → the same palette.
- Screenshots (`Mod+S`, etc.) are saved to `~/Pictures/Screenshots/` and auto-copied to the clipboard as `image/png` — just press `Ctrl+V`.
- System theme is synced too: fuzzel (also used by rofimoji), foot, GTK3/4, Mako, and Umbriel colors share the same `orange.png` palette.
- Thunar folders (Papirus-Dark) are orange via `bin/papirus-orange` — no sudo.
- Fuzzel hides `qv4l2`, `qvidcap`, `xgps`, `xgpsspeed`, `lstopo`, `Foot`, `Foot Client`, and `Foot Server` via `NoDisplay=true` overrides.
- All helper-script dependencies come from pacman — see [`docs/DEPENDENCIES.en.md`](docs/DEPENDENCIES.en.md).
- `bin/waybar-window` and `bin/waybar-focus` use Mango IPC (`mmsg`) and are **not used** by the Umbriel config (Waybar uses `umbriel/window`). Safe to leave installed.

## Updating later

```bash
cd umbriel-dotfiles && git pull && ./install.sh
```
