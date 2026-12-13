# Dependencies & install steps

[English](DEPENDENCIES.en.md) · [Bahasa Indonesia](DEPENDENCIES.md)

Audit result: **all core dependencies are in the official `extra` repo**. AUR is only needed for `rembg` (or use pipx instead).

## 1. Umbriel stack — from pacman ✅

```bash
sudo pacman -S --needed \
  umbriel xdg-desktop-portal-umbriel noctalia
```

Versions at audit time:

| Package | Version | Repo |
|---|---|---|
| `umbriel` | 1.0.0-1 | `extra` |
| `xdg-desktop-portal-umbriel` | 1.0.0-2 | `extra` |
| `noctalia` | 5.7.0-1 | `extra` |

> `noctalia` is optional. The `Mod` keybind uses its launcher; without it, use `Mod+Slash` (fuzzel).

## 2. Waybar, notifications, wallpaper — from pacman ✅

```bash
sudo pacman -S --needed \
  waybar mako swaybg swaylock
```

Waybar **0.16.0+** ships the `umbriel/workspaces` and `umbriel/window` modules — no patch or fork needed.

## 3. Apps & fonts — from pacman ✅

```bash
sudo pacman -S --needed \
  foot fuzzel thunar librewolf \
  ttf-jetbrains-mono-nerd fish micro python jq
```

> On Arch the package is `python` (provides `python3`), not `python3`.

## 4. Screenshots, recording, clipboard — from pacman ✅

```bash
sudo pacman -S --needed \
  grim slurp wl-clipboard wf-recorder rofimoji libnotify
```

| Command | Package |
|---|---|
| `grim` | `grim` |
| `slurp` | `slurp` |
| `wl-copy`, `wl-paste` | `wl-clipboard` |
| `wf-recorder` | `wf-recorder` |
| `notify-send` | `libnotify` |
| `rofimoji` | `rofimoji` |

## 5. Audio, media, network — from pacman ✅

```bash
sudo pacman -S --needed \
  wireplumber pipewire pipewire-pulse playerctl networkmanager sddm
```

| Command | Package |
|---|---|
| `wpctl` | `wireplumber` |
| `makoctl` | `mako` |
| `nmcli` | `networkmanager` |

## 6. Optional — from pacman ✅

```bash
sudo pacman -S --needed \
  socat yazi qt6-5compat
```

- `socat` — debug Umbriel IPC via `$XDG_RUNTIME_DIR/umbriel-$WAYLAND_DISPLAY.sock`
- `yazi` — terminal file manager (fish wrapper `y`)
- `qt6-5compat` — dependency of the `qylock` SDDM theme (`bin/setup-qylock`)

## 7. AUR / pipx — only if you want `rembg` ⚠️

`bin/rmbg` is not installed by `install.sh`. If you want it:

```bash
# Option A — AUR
paru -S python-rembg

# Option B — pipx (used on the audit machine)
pipx install rembg
```

## All at once (no AUR)

```bash
sudo pacman -S --needed \
  umbriel xdg-desktop-portal-umbriel noctalia \
  waybar mako swaybg swaylock \
  foot fuzzel thunar librewolf \
  ttf-jetbrains-mono-nerd fish micro python jq \
  grim slurp wl-clipboard wf-recorder rofimoji libnotify \
  wireplumber pipewire pipewire-pulse playerctl networkmanager sddm \
  socat yazi qt6-5compat
```

## Verification

```bash
umbriel --version            # or: pacman -Q umbriel
umbriel config validate
waybar --version             # check Umbriel module support
pacman -Q grim slurp wl-clipboard wf-recorder
fc-match "JetBrainsMono Nerd Font"
```
