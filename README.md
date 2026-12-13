# umbriel-dotfiles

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

Umbriel belum ada di repo official Arch. Pasang dari AUR:

```bash
paru -S umbriel xdg-desktop-portal-umbriel
paru -S noctalia        # shell opsional (launcher, panel, OSD)
```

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
| Background / backdrop | `#2d120a` |
| Aksen (orange) | `#e8810c` |
| Aksen sekunder | `#d36207` |
| Teks utama | `#f3e3d7` |
| Teks muted | `#dcbba9` |
| Border unfocused | `#6b4a3c` |
| Error / urgent | `#ff8c69` |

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

## Catatan

- Waybar 0.16.0+ sudah punya module `umbriel/workspaces` dan `umbriel/window` (tidak perlu patch).
- `enable-bar-scroll = true` → scroll di bar pindah workspace.
- Layout default `dwindle` (mirip Mango `tile`). Ganti `[layout] mode = "scrolling"` kalau mau layout khas Umbriel/niri.
- Wallpaper & notifikasi tetap sinkron: `swaybg.service` → `orange.png`, Mako → palet yang sama.
- Dependensi script: `grim`, `slurp`, `wl-clipboard`, `wf-recorder`, `playerctl`, `wpctl`, `fuzzel`, `rofimoji`, font **JetBrainsMono Nerd Font**.

## Update

```bash
cd umbriel-dotfiles && git pull && ./install.sh
```
