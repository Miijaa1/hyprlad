#!/usr/bin/env bash
# ── Power menu (wofi) — унтраах / гарах / түгжих цэс ─────────────
options="  Түгжих\n󰍃  Гарах\n󰒲  Sleep\n  Дахин асаах\n⏻  Унтраах"

chosen=$(echo -e "$options" | wofi --dmenu \
    --prompt "Цахилгаан" \
    --width 260 --height 280 \
    --style ~/.config/wofi/style.css)

case "$chosen" in
    *Түгжих)      hyprlock ;;
    *Гарах)       hyprctl dispatch exit ;;
    *Sleep)       systemctl suspend ;;
    *"Дахин асаах") systemctl reboot ;;
    *Унтраах)     systemctl poweroff ;;
esac
