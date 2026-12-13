# umbriel-dotfiles

[English](README.en.md) · [Bahasa Indonesia](README.md)

[![Umbriel v1](https://img.shields.io/badge/Umbriel-v1.0.0-fbf099?logo=linux&logoColor=110f3d)](https://github.com/noctalia-dev/umbriel) [![Arch Linux](https://img.shields.io/badge/Arch%20Linux-rolling-1794d5?logo=archlinux&logoColor=white)](https://archlinux.org/) [![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Config desktop **Umbriel v1** (Wayland compositor dari Noctalia) dengan tema flat **orange** — versi rewrite dari [`mango-dotfiles`](https://github.com/rwetyu912-stack/mango-dotfiles).

Tinggal clone, jalankan `install.sh`, lalu pilih Umbriel di display manager. 🧡

> Umbriel v1.0.0 rilis 8 Des 2026. Repo resmi: [`noctalia-dev/umbriel`](https://github.com/noctalia-dev/umbriel). Dokumentasi: <https://docs.noctalia.dev/umbriel/>.

## Isi

```
config/
├── umbriel/config.toml      # compositor: warna, layout, 89 keybind
├── waybar/
│   ├── config.jsonc         # umbriel/workspaces + umbriel/window
│   └── style.css            # flat, separator │ pendek di tengah, opacity 1
├── mako/config              # notifikasi warna orange
└── systemd/user/
    ├── waybar.service
    ├── swaybg.service       # wallpaper orange.png
    └── mako.service
bin/                         # waybar-cpu, waybar-notif, shot, rec-toggle, dll
wallpaper/orange.png
install.sh
```

## Pasang

Umbriel v1 **sudah tersedia di repo official `extra`** (versi audit: `umbriel 1.0.0-1`, `xdg-desktop-portal-umbriel 1.0.0-2`, `noctalia 5.7.0-1`). Nggak perlu AUR.

```bash
sudo pacman -S --needed umbriel xdg-desktop-portal-umbriel noctalia
```

> `noctalia` opsional, tapi keybind `Mod` (launcher) memakainya. Tanpa Noctalia, pakai `Mod+Slash` untuk fuzzel.

Lalu:

```bash
git clone https://github.com/rwetyu912-stack/umbriel-dotfiles.git
cd umbriel-dotfiles
./install.sh
```

`install.sh` akan backup config lama ke `~/.config-backup-umbriel-<timestamp>/`, mengganti path `/home/topi` ke `$HOME`, lalu `daemon-reload` + `enable --now` service `waybar`, `mako`, `swaybg`.

**Catatan:** jalankan dari session Wayland/Umbriel supaya `systemctl --user` aktif.

## Cek dulu

```bash
umbriel outputs          # cek nama output (default: DP-1)
umbriel config validate  # harus bersih
```

Ganti `DP-1` di `[output.DP-1]` kalau monitor kamu beda (mis. `eDP-1`).

## Palet warna (dari `orange.png`)

| Peran | Hex |
|---|---|
| Background bar / backdrop | `#2d120a` |
| Teks utama (orange di-lighten) | `#f8d9b6` |
| Aksen Waybar / kernel | `#e8810c` |
| CPU | `#e37a0d` |
| RAM | `#d8670a` |
| Clock | `#cb5902` |
| Separator | `#b64c03` |
| Urgent / disconnected | `#eea049` |
| Aksen sekunder Umbriel | `#d36207` |
| Border unfocused Umbriel | `#6b4a3c` |

Flat: `corner_radius = 0`, shadow dimatikan, blur radius 3 (tanpa glow).

## Keybind penting

| Key | Aksi |
|---|---|
| `Mod` | Launcher Noctalia (butuh `noctalia`) |
| `Mod+Slash` | Fuzzel (launcher alternatif) |
| `Mod+Return` / `Mod+T` | foot |
| `Mod+Q` | Tutup window |
| `Mod+Escape` | Quit session |
| `Mod+.` | Emoji picker (rofimoji → fuzzel → clipboard) |
| `Mod+Shift+.` | Consume window ke kanan |
| `Mod+1..9` | Pindah workspace |
| `Mod+Shift+1..9` | Pindah window ke workspace |
| `Mod+Shift+Space` / `Mod+Space` | Scratchpad |
| `Mod+S` / `Mod+Alt+S` / `Mod+Ctrl+S` | Screenshot (grim / window / area) |
| `Mod+Alt+V` | Rekam layar |
| `Mod+X` | Power menu |
| `Mod+O` | Overview |
| `Mod+Ctrl+R` | Reload config |
| `Mod+Shift+Slash` | Edit config.toml |

`Mod` = Super di session native, Alt kalau Umbriel jalan nested.

Di Umbriel, default `Mod+Period` adalah *window-consume-right*. Di repo ini aksinya di-shift ke `Mod+Shift+.` supaya `Mod+.` bisa dipakai buat emoji picker — sama seperti varian Mango.

## Arsip memory

Memory + chat OpenCode ada di repo terpisah: [`opencode-memory`](https://github.com/rwetyu912-stack/opencode-memory). Tinggal clone + `./restore.sh` di mesin baru.

## Catatan

- Waybar 0.16.0+ sudah punya module `umbriel/workspaces` dan `umbriel/window` (tidak perlu patch).
- `enable-bar-scroll = true` → scroll di bar pindah workspace.
- Layout default `dwindle` (mirip Mango `tile`). Ganti `[layout] mode = "scrolling"` kalau mau layout khas Umbriel/niri.
- Border jendela dimatikan (`border_width = 0`) — nggak ada ring di sekitar program.
- Wallpaper & notifikasi tetap sinkron: `swaybg.service` → `orange.png`, Mako → palet yang sama.
- Screenshot (`Mod+S` dll) tersimpan di `~/Pictures/Screenshots/` dan otomatis masuk clipboard (`image/png`) — tinggal `Ctrl+V`.
- Tema sistem ikut sinkron: fuzzel (juga dipakai rofimoji), foot, GTK3/4, Mako, dan warna Umbriel pakai palet `orange.png` yang sama.
- Folder Thunar (Papirus-Dark) diwarnai orange lewat `bin/papirus-orange` — tanpa sudo.
- Fuzzel menyembunyikan `qv4l2`, `qvidcap`, `xgps`, `xgpsspeed`, `lstopo`, `Foot`, `Foot Client`, `Foot Server` lewat override `NoDisplay=true`.
- Dependensi script: semua bisa dari pacman — detail & langkahnya di [`docs/DEPENDENCIES.md`](docs/DEPENDENCIES.md).
- `bin/waybar-window` dan `bin/waybar-focus` memakai IPC Mango (`mmsg`) dan **tidak dipakai** config Umbriel (Waybar pakai module `umbriel/window`). Aman dibiarkan terpasang.

## Update

```bash
cd umbriel-dotfiles && git pull && ./install.sh
```
