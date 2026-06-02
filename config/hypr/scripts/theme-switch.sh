#!/usr/bin/env bash
# ═══════════════════════════════════════════════════════════════
#  theme-switch.sh — HOME солих гол скрипт
#  Нэг командаар: wallpaper + Hyprland öнгö + Waybar + Wofi +
#  Kitty-н дэвсгэр зураг ба öнгö  — БҮГДИЙГ зэрэг солино.
#
#  Хэрэглээ:
#    theme-switch.sh jinx | space | kurisu   — шууд тухайн home
#    theme-switch.sh next | prev             — дараагийн / өмнөх
#    theme-switch.sh restore                 — сүүлд хадгалсныг сэргээх
# ═══════════════════════════════════════════════════════════════

# ── Замууд ─────────────────────────────────────────────────────
HYPR="$HOME/.config/hypr"
WAYBAR="$HOME/.config/waybar"
WOFI="$HOME/.config/wofi"
KITTY="$HOME/.config/kitty"
WALLDIR="$HOME/Pictures/wallpapers"
STATE="$HYPR/.current-home"

# ── Home-уудын дараалал ────────────────────────────────────────
THEMES=(jinx space kurisu)

# Дэлгэцэнд харагдах нэр (notification)
declare -A LABEL=(
    [jinx]="Jinx · Цусан сар"
    [space]="Space · Сансар"
    [kurisu]="Kurisu · Хотын шөнө"
)

# ── Аргумент задлах ────────────────────────────────────────────
arg="${1:-next}"

current="jinx"
[[ -f "$STATE" ]] && current="$(cat "$STATE")"
# Хүчингүй бол default руу
[[ " ${THEMES[*]} " == *" $current "* ]] || current="jinx"

# Индекс олох
idx=0
for i in "${!THEMES[@]}"; do
    [[ "${THEMES[$i]}" == "$current" ]] && idx=$i
done

case "$arg" in
    next)    target="${THEMES[$(( (idx + 1) % ${#THEMES[@]} ))]}" ;;
    prev)    target="${THEMES[$(( (idx - 1 + ${#THEMES[@]}) % ${#THEMES[@]} ))]}" ;;
    restore) target="$current" ;;
    jinx|space|kurisu) target="$arg" ;;
    *)
        echo "Хэрэглээ: $0 {jinx|space|kurisu|next|prev|restore}" >&2
        exit 1
        ;;
esac

# ── Файлуудын зам ──────────────────────────────────────────────
wall="$WALLDIR/$target.png"
# Terminal-д тусдаа зураг байвал (<name>-term.png) тэрийг, эс бөгöös wallpaper-ийг
termimg="$wall"
[[ -f "$WALLDIR/$target-term.png" ]] && termimg="$WALLDIR/$target-term.png"

# ═══════════════════════════════════════════════════════════════
#  1) Hyprland-ийн öнгö (border / shadow)
# ═══════════════════════════════════════════════════════════════
cp -f "$HYPR/themes/$target.conf" "$HYPR/themes/current.conf"

# ═══════════════════════════════════════════════════════════════
#  2) Wallpaper (swww — зөөлөн шилжилттэй)
# ═══════════════════════════════════════════════════════════════
if ! swww query &>/dev/null; then
    swww-daemon &>/dev/null &
    # daemon бэлэн болтол хүлээх (хамгийн ихдээ ~5 сек) — хар дэлгэц гарахаас сэргийлнэ
    for _i in $(seq 1 25); do
        swww query &>/dev/null && break
        sleep 0.2
    done
fi
if [[ -f "$wall" ]]; then
    pos="center"
    command -v hyprctl &>/dev/null && pos="$(hyprctl cursorpos 2>/dev/null | tr -d ' ')"
    [[ -z "$pos" ]] && pos="center"
    swww img "$wall" \
        --transition-type grow \
        --transition-pos "$pos" \
        --transition-fps 60 \
        --transition-duration 1.1 &>/dev/null
fi

# ═══════════════════════════════════════════════════════════════
#  3) Waybar (CSS өнгө сольж reload)
# ═══════════════════════════════════════════════════════════════
cp -f "$WAYBAR/themes/$target.css" "$WAYBAR/colors.css"
pkill -SIGUSR2 -x waybar 2>/dev/null || true

# ═══════════════════════════════════════════════════════════════
#  4) Wofi launcher өнгö (дараагийн нээлтэд хүчинтэй)
# ═══════════════════════════════════════════════════════════════
cp -f "$WOFI/themes/$target.css" "$WOFI/colors.css"

# ═══════════════════════════════════════════════════════════════
#  5) Kitty terminal — ДЭВСГЭР ЗУРАГ + өнгö
#     (зургийн замыг бодит зам руу орлуулж, бүх kitty-г reload)
# ═══════════════════════════════════════════════════════════════
sed "s|__TERMIMG__|$termimg|g" "$KITTY/themes/$target.conf" \
    > "$KITTY/current-theme.conf"
pkill -SIGUSR1 -x kitty 2>/dev/null || true

# ═══════════════════════════════════════════════════════════════
#  6) Hyprland config дахин ачаалах (border/shadow идэвхжих)
# ═══════════════════════════════════════════════════════════════
command -v hyprctl &>/dev/null && hyprctl reload &>/dev/null || true

# ── Төлвийг хадгалах ───────────────────────────────────────────
echo "$target" > "$STATE"

# ── Мэдэгдэл ───────────────────────────────────────────────────
command -v notify-send &>/dev/null && \
    notify-send -t 2500 -i preferences-desktop-wallpaper \
    "🏠 Home солигдлоо" "${LABEL[$target]}" || true
