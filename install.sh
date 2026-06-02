#!/usr/bin/env bash
# ═══════════════════════════════════════════════════════════════
#  install.sh — Hyprland · 3 Home · Frieren  ЦЭВЭР суулгац
#  Flash дээрээс шууд ажиллуулна:
#     bash /mnt/usb/hypr-dotfiles/install.sh
#  (Хуучин тохиргоог нөөцлөөд устгаад, шинээр цэврээр суулгана)
# ═══════════════════════════════════════════════════════════════
set -u
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CFG="$HOME/.config"
STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP="$HOME/.config-backup-$STAMP"

g="\033[1;32m"; y="\033[1;33m"; b="\033[1;34m"; z="\033[0m"
ok(){   echo -e "${g}✓${z} $*"; }
inf(){  echo -e "${b}»${z} $*"; }
warn(){ echo -e "${y}!${z} $*"; }

echo -e "${b}╔════════════════════════════════════════════╗${z}"
echo -e "${b}║   Hyprland · 3 Home · Frieren — суулгац     ║${z}"
echo -e "${b}╚════════════════════════════════════════════╝${z}"
inf "Эх сурвалж (flash): $SRC"
[ -d "$SRC/config/hypr" ] || { warn "ЭНД hypr-dotfiles олдсонгүй. Flash зөв холбогдсон уу?"; exit 1; }
echo

# ── 1) Дутуу багцуудыг суулгах ─────────────────────────────────
PKGS=(hyprland hyprlock hypridle waybar wofi kitty swaync swww
      grim slurp wl-clipboard cliphist
      polkit-kde-agent qt5-quickcontrols2 qt5-svg qt5-graphicaleffects sddm
      pamixer brightnessctl playerctl pavucontrol thunar fastfetch
      network-manager-applet blueman
      ttf-jetbrains-mono-nerd noto-fonts noto-fonts-emoji
      xdg-desktop-portal-hyprland)
missing=()
for p in "${PKGS[@]}"; do pacman -Q "$p" &>/dev/null || missing+=("$p"); done
if [ ${#missing[@]} -gt 0 ]; then
    warn "Дутуу багц (${#missing[@]}): ${missing[*]}"
    read -rp "$(echo -e "${y}?${z} Эдгээрийг суулгах уу? [Y/n] ")" a
    if [[ ! "$a" =~ ^[Nn]$ ]]; then
        sudo pacman -S --needed "${missing[@]}" || warn "Зарим багц суусангүй"
        if ! command -v swww &>/dev/null; then
            command -v paru &>/dev/null && paru -S --needed swww || \
            command -v yay  &>/dev/null && yay  -S --needed swww || \
            warn "swww-г AUR-аас суулгана уу: yay -S swww"
        fi
    fi
else
    ok "Бүх багц аль хэдийн суусан"
fi
echo

# ── 2) Хуучин тохиргоог НӨӨЦЛӨӨД УСТГАХ ─────────────────────────
inf "Хуучныг нөөцлөж байна → $BACKUP"
mkdir -p "$BACKUP"
for d in hypr waybar wofi kitty swaync fastfetch; do
    [ -e "$CFG/$d" ] && mv "$CFG/$d" "$BACKUP/$d" && ok "нөөцлөв: ~/.config/$d"
done
echo

# ── 3) Шинэ тохиргоог ЦЭВРЭЭР суулгах ──────────────────────────
mkdir -p "$CFG"
for d in hypr waybar wofi kitty swaync fastfetch; do
    [ -d "$SRC/config/$d" ] && cp -rf "$SRC/config/$d" "$CFG/$d" && ok "суулаа: ~/.config/$d"
done
chmod +x "$CFG/hypr/scripts/"*.sh 2>/dev/null
ok "скриптүүд ажиллах эрхтэй болов"
echo

# ── 4) Зургууд ─────────────────────────────────────────────────
mkdir -p "$HOME/Pictures/wallpapers"
if ls "$SRC/wallpapers/"*.png &>/dev/null; then
    cp -f "$SRC/wallpapers/"*.png "$HOME/Pictures/wallpapers/"
    ok "зургууд → ~/Pictures/wallpapers/"
else
    warn "wallpapers/ дотор PNG алга"
fi
echo

# ── 5) SDDM Frieren login theme (sudo) ─────────────────────────
read -rp "$(echo -e "${y}?${z} Frieren SDDM login theme-ийг (дахин) суулгах уу? [Y/n] ")" a
if [[ ! "$a" =~ ^[Nn]$ ]]; then
    sudo rm -rf /usr/share/sddm/themes/frieren
    sudo cp -r "$SRC/sddm/themes/frieren" /usr/share/sddm/themes/
    [ -f "$HOME/Pictures/wallpapers/frieren.png" ] && \
        sudo cp "$HOME/Pictures/wallpapers/frieren.png" /usr/share/sddm/themes/frieren/assets/frieren.png
    sudo mkdir -p /etc/sddm.conf.d
    sudo cp "$SRC/sddm/sddm.conf.d/theme.conf" /etc/sddm.conf.d/theme.conf
    ok "SDDM Frieren theme суулаа"
fi
echo

# ── 6) Идэвхжүүлэх: swww wallpaper + reload ─────────────────────
if command -v swww &>/dev/null; then
    swww query &>/dev/null || { swww-daemon &>/dev/null & sleep 1; }
fi
"$CFG/hypr/scripts/theme-switch.sh" restore 2>/dev/null && ok "wallpaper тавигдлаа"
pkill -SIGUSR2 waybar 2>/dev/null
pkill -SIGUSR1 kitty  2>/dev/null
command -v hyprctl &>/dev/null && hyprctl reload &>/dev/null
ok "waybar / kitty / hyprland дахин ачаалагдлаа"
echo

# ── Дүгнэлт ────────────────────────────────────────────────────
echo -e "${g}╔════════════════════════════════════════════╗${z}"
echo -e "${g}║            СУУЛГАЦ ДУУСЛАА! 🎉              ║${z}"
echo -e "${g}╚════════════════════════════════════════════╝${z}"
echo
inf "Алдаа шалгах:   hyprctl configerrors   (→ no errors байх ёстой)"
inf "Хуучин нөөц:    $BACKUP"
echo
echo "  Home солих :  SUPER+H   эсвэл  SUPER+CTRL+1/2/3"
echo "  App menu   :  Waybar 󰀻   эсвэл  SUPER+D"
echo "  Power menu :  Waybar ⏻   эсвэл  SUPER+X"
echo "  Lock       :  SUPER+L"
echo
warn "Бүрэн цэвэр болгохын тулд LOGOUT хийгээд дахин нэвтрэхийг санал болгоё."
