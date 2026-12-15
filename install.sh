#!/usr/bin/env bash
# Install Umbriel v1 dotfiles (Waybar + Mako + swaybg) tema flat orange.
# Usage: git clone <repo> && cd umbriel-dotfiles && ./install.sh
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OLD_HOME="/home/topi"
NEW_HOME="$HOME"
BACKUP_DIR="$HOME/.config-backup-umbriel-$(date +%Y%m%d-%H%M%S)"

log() { printf '\033[1;32m==>\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m[!]\033[0m %s\n' "$*"; }

backup() {
    local dest="$1"
    [[ -e "$dest" ]] || return 0
    mkdir -p "$BACKUP_DIR/$(dirname "${dest#$HOME/}")"
    cp -a "$dest" "$BACKUP_DIR/${dest#$HOME/}"
}

install_text() {
    local src="$1" dest="$2"
    mkdir -p "$(dirname "$dest")"
    backup "$dest"
    sed "s|${OLD_HOME}|${NEW_HOME}|g" "$REPO_DIR/$src" > "$dest"
    log "config  $dest"
}

for cmd in umbriel waybar mako swaybg systemctl; do
    command -v "$cmd" >/dev/null 2>&1 || warn "$cmd belum terinstall (cek README)"
done

log "Backup di: $BACKUP_DIR"

# --- Umbriel compositor ---
install_text "config/umbriel/config.toml" "$HOME/.config/umbriel/config.toml"

# --- Waybar: module umbriel/workspaces + umbriel/window ---
install_text "config/waybar/config.jsonc" "$HOME/.config/waybar/config.jsonc"
install_text "config/waybar/style.css"   "$HOME/.config/waybar/style.css"

# --- Mako ---
install_text "config/mako/config" "$HOME/.config/mako/config"

# --- Sembunyikan launcher yang nggak dipakai dari Fuzzel ---
for desktop in lstopo qv4l2 qvidcap xgps xgpsspeed foot footclient foot-server; do
    install_text "config/applications/$desktop.desktop" \
                 "$HOME/.local/share/applications/$desktop.desktop"
done
command -v update-desktop-database >/dev/null 2>&1 && \
    update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true

# --- Theme sistem: fuzzel (juga dipakai rofimoji), foot, GTK ---
install_text "config/fuzzel/fuzzel.ini" "$HOME/.config/fuzzel/fuzzel.ini"
install_text "config/foot/foot.ini" "$HOME/.config/foot/foot.ini"
install_text "config/foot/orange-colors.ini" "$HOME/.config/foot/orange-colors.ini"
install_text "config/gtk-3.0/settings.ini" "$HOME/.config/gtk-3.0/settings.ini"
install_text "config/gtk-3.0/gtk.css" "$HOME/.config/gtk-3.0/gtk.css"
install_text "config/gtk-3.0/orange-colors.css" "$HOME/.config/gtk-3.0/orange-colors.css"
install_text "config/gtk-4.0/settings.ini" "$HOME/.config/gtk-4.0/settings.ini"
install_text "config/gtk-4.0/gtk.css" "$HOME/.config/gtk-4.0/gtk.css"

# --- Service user ---
for svc in waybar swaybg mako; do
    install_text "config/systemd/user/$svc.service" "$HOME/.config/systemd/user/$svc.service"
done

# --- Script pendukung ---
for name in waybar-cpu waybar-notif waybar-window waybar-focus \
            rec-toggle clip-show powermenu shot vol-osd sddm-sync setup-qylock \
            papirus-orange; do
    src="$REPO_DIR/bin/$name"
    [[ -f "$src" ]] || continue
    dest="$HOME/.local/bin/$name"
    backup "$dest"
    install -Dm755 "$src" "$dest"
    log "script  $dest"
done

# --- Wallpaper (semua file di wallpaper/) ---
mkdir -p "$HOME/wallpaper"
cp "$REPO_DIR"/wallpaper/* "$HOME/wallpaper/"
log "wallpaper -> $HOME/wallpaper/ ($(ls "$REPO_DIR"/wallpaper | wc -l) file)"

# --- Validasi & aktifkan ---
if command -v umbriel >/dev/null 2>&1; then
    umbriel config validate || warn "Validasi gagal — cek ~/.config/umbriel/config.toml"
fi

if [[ -n "${XDG_RUNTIME_DIR:-}" ]]; then
    systemctl --user daemon-reload
    systemctl --user enable --now waybar.service mako.service swaybg.service
    log "Service waybar, mako, swaybg aktif & enabled"
else
    warn "Login ke session Umbriel dulu, lalu jalankan services secara manual."
fi

log "Selesai. Ganti DP-1 di config.toml kalau output beda (umbriel outputs)."
log "Reload: Mod+Ctrl+R atau: umbriel msg config-reload"
