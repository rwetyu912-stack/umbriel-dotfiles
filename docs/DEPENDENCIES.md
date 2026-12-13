# Dependensi & cara pasang

[English](DEPENDENCIES.en.md) · [Bahasa Indonesia](DEPENDENCIES.md)

Hasil audit: **semua dependensi inti tersedia di repo official `extra`**. AUR hanya diperlukan kalau mau `rembg` (bisa juga pakai pipx).

## 1. Umbriel stack — dari pacman ✅

```bash
sudo pacman -S --needed \
  umbriel xdg-desktop-portal-umbriel noctalia
```

Versi saat audit:

| Paket | Versi | Repo |
|---|---|---|
| `umbriel` | 1.0.0-1 | `extra` |
| `xdg-desktop-portal-umbriel` | 1.0.0-2 | `extra` |
| `noctalia` | 5.7.0-1 | `extra` |

> `noctalia` opsional. Keybind `Mod` memakai launcher Noctalia; kalau nggak dipasang, pakai `Mod+Slash` (fuzzel).

## 2. Waybar, notifikasi, wallpaper — dari pacman ✅

```bash
sudo pacman -S --needed \
  waybar mako swaybg swaylock
```

Waybar **0.16.0+** sudah punya module `umbriel/workspaces` dan `umbriel/window` — tidak perlu patch/fork.

## 3. Aplikasi & font — dari pacman ✅

```bash
sudo pacman -S --needed \
  foot fuzzel thunar librewolf \
  ttf-jetbrains-mono-nerd fish micro python jq
```

> Di Arch nama paketnya `python` (menyediakan `python3`), bukan `python3`.

## 4. Screenshot, rekam, clipboard — dari pacman ✅

```bash
sudo pacman -S --needed \
  grim slurp wl-clipboard wf-recorder rofimoji libnotify
```

| Command | Paket |
|---|---|
| `grim` | `grim` |
| `slurp` | `slurp` |
| `wl-copy`, `wl-paste` | `wl-clipboard` |
| `wf-recorder` | `wf-recorder` |
| `notify-send` | `libnotify` |
| `rofimoji` | `rofimoji` |

## 5. Audio, media, jaringan — dari pacman ✅

```bash
sudo pacman -S --needed \
  wireplumber pipewire pipewire-pulse playerctl networkmanager sddm
```

| Command | Paket |
|---|---|
| `wpctl` | `wireplumber` |
| `makoctl` | `mako` |
| `nmcli` | `networkmanager` |

## 6. Opsional — dari pacman ✅

```bash
sudo pacman -S --needed \
  socat yazi qt6-5compat
```

- `socat` — debug IPC Umbriel lewat socket (`$XDG_RUNTIME_DIR/umbriel-$WAYLAND_DISPLAY.sock`)
- `yazi` — file manager terminal (wrapper `y` di fish)
- `qt6-5compat` — dependensi tema SDDM `qylock` (`bin/setup-qylock`)

## 7. AUR / pipx — hanya kalau mau `rembg` ⚠️

`bin/rmbg` tidak ikut di-`install.sh` (masuk `extras` di repo Mango). Kalau mau:

```bash
# Opsi A — AUR
paru -S python-rembg

# Opsi B — pipx (yang dipakai di mesin audit)
pipx install rembg
```

## Semua sekaligus (tanpa AUR)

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

## Verifikasi

```bash
umbriel --version            # atau: pacman -Q umbriel
umbriel config validate
waybar --version             # cek modul umbriel didukung
pacman -Q grim slurp wl-clipboard wf-recorder
fc-match "JetBrainsMono Nerd Font"
```
