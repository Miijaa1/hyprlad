# 🌙 Hyprland — 3 Home + Frieren Login

CachyOS дээрх Hyprland тохиргоо. **3 тусдаа "home"** (тус бүр өөрийн өнгө,
wallpaper, bar, **terminal-ийн дэвсгэр зураг**) + **Frieren SDDM login** дэлгэц
(цаг зүүн талд, нууц үг баруун талд).

| | Home / Дэлгэц | Зураг | Өнгө |
|---|---|---|---|
| 🔴 | **Home 1 · Jinx** | `jinx.png` (улаан сартай гүүр) | хар-улаан, crimson |
| 🔵 | **Home 2 · Space** | `space.png` (сансрын охин) | хөх-cyan-ягаан |
| 🟣 | **Home 3 · Kurisu** | `kurisu.png` (хотын шөнө) | нил ягаан-улбар |
| 🟢 | **Login** | `frieren.png` (авдар доторх Frieren) | хар, мятат ногоон |

---

## 📁 Бүтэц

```
hypr-dotfiles/
├── install.sh                  # ← Линукс дээр ажиллуулна (автомат суулгац)
├── wallpapers/                 # ← 4 зургаа ЭНД тавь
├── config/
│   ├── hypr/
│   │   ├── hyprland.conf        # гол файл (бусдыг source хийнэ)
│   │   ├── hyprlock.conf        # дотор lock дэлгэц (Frieren)
│   │   ├── hypridle.conf        # автомат түгжих
│   │   ├── conf/                # env, monitor, input, keybind, ...
│   │   ├── themes/              # jinx/space/kurisu өнгö + current.conf
│   │   └── scripts/
│   │       └── theme-switch.sh  # ★ HOME солих гол скрипт
│   ├── waybar/  (config + style + themes/)
│   ├── wofi/    (config + style + themes/)
│   ├── kitty/   (kitty.conf + themes/  ← terminal дэвсгэр зураг)
│   └── swaync/  (мэдэгдэл)
└── sddm/
    ├── themes/frieren/          # SDDM login theme (Main.qml)
    └── sddm.conf.d/theme.conf   # theme идэвхжүүлэх
```

---

## 🚀 Суулгах

### 1. Зургуудаа тавих
`wallpapers/` фолдер дотор **яг эдгээр нэрээр**:
```
jinx.png   space.png   kurisu.png   frieren.png
```
> Terminal-д өөр зураг хүсвэл `jinx-term.png` гэх мэт нэмж болно (заавал биш).

### 2. CachyOS руу хуулах
Бүх `hypr-dotfiles` фолдероо Линукс компьютер руугаа хуулна (USB, scp, git…).

### 3. Суулгац ажиллуулах
```bash
cd ~/hypr-dotfiles
chmod +x install.sh
./install.sh
```
Скрипт дараахыг хийнэ:
- Шаардлагатай багцуудыг суулгана (асууна)
- `config/*`-ийг `~/.config/` руу хуулна (хуучин тохиргоог `.bak`-аар нөөцлөнө)
- Зургуудыг `~/Pictures/wallpapers/` руу хуулна
- Frieren SDDM theme-ийг `/usr/share/sddm/themes/` руу суулгаж идэвхжүүлнэ
- SDDM-ийг enable хийнэ (асууна)

### 4. Дахин ачаалах
```bash
reboot
```
→ **Frieren login** гарч ирнэ → session-оос **Hyprland** сонгож нэвтэр.

---

## 🎮 Хэрэглээ

### Home солих (★ гол онцлог)
| Товчлуур | Үйлдэл |
|---|---|
| `SUPER + H` | **дараагийн** home |
| `SUPER + SHIFT + H` | **өмнөх** home |
| `SUPER + CTRL + 1` | Home 1 — Jinx |
| `SUPER + CTRL + 2` | Home 2 — Space |
| `SUPER + CTRL + 3` | Home 3 — Kurisu |
| Waybar дээрх 🏠 дарах | дараагийн home |

Нэг товшилтоор: **wallpaper + цонхны өнгө + waybar + wofi + terminal-ийн
дэвсгэр зураг** бүгд зэрэг солигдоно. Сонгосон home чинь хадгалагдаж,
дараа login хийхэд сэргэнэ.

### Үндсэн товчлуурууд
| Товчлуур | Үйлдэл |
|---|---|
| `SUPER + Return` | Terminal (kitty) |
| `SUPER + D` / `Space` | Програм хайгч (wofi) |
| `SUPER + E` | Файл (thunar) |
| `SUPER + B` | Хөтөч (firefox) |
| `SUPER + Q` | Цонх хаах |
| `SUPER + F` | Бүтэн дэлгэц |
| `SUPER + V` | Хөвөгч цонх |
| `SUPER + L` | Дэлгэц түгжих (hyprlock) |
| `SUPER + 1…0` | Workspace солих |
| `SUPER + SHIFT + 1…0` | Цонхыг workspace руу зөөх |
| `SUPER + сум` | Фокус шилжүүлэх |
| `SUPER + SHIFT + сум` | Цонх зөөх |
| `SUPER + CTRL + сум` | Цонхны хэмжээ |
| `Print` | Бүтэн дэлгэцийн зураг → clipboard |
| `SUPER + SHIFT + S` | Хэсэг сонгож зураг авах → файл |
| `SUPER + SHIFT + R` | Config дахин ачаалах |

---

## 🎨 Тохируулах

**Terminal дэх зургийн тод/бүдэг байдал** — `~/.config/kitty/themes/<home>.conf`:
```
background_tint   0.55   # 0 = зураг тод, 1 = бараг харагдахгүй
```
Засаад `SUPER+H` 2 удаа дарж дахин ачаална.

**Home өнгө солих** — `~/.config/waybar/themes/<home>.css` болон
`~/.config/hypr/themes/<home>.conf` доторх hex кодыг өөрчил.

**Login дэх цаг/нууц үгийн байрлал** — `frieren.png` дээрх дүр төв байвал
сайн. Хэт ойр/хол бол `/usr/share/sddm/themes/frieren/Main.qml` доторх
`leftMargin` (цаг), `rightMargin` (нууц үг)-ийг тохируул.

---

## 🛠 Асуудал шийдэх

**Frieren login гарахгүй / хар дэлгэц:**
```bash
# Түр breeze theme рүү буцаах
sudo sed -i 's/^Current=.*/Current=breeze/' /etc/sddm.conf.d/theme.conf
# Лог шалгах:  journalctl -b -u sddm
```
Шалтгаан ихэвчлэн: `qt5-quickcontrols2` суугаагүй, эсвэл `frieren.png` байхгүй.
```bash
sudo pacman -S --needed qt5-quickcontrols2 qt5-graphicaleffects qt5-svg
# зургийг шалгах:
ls /usr/share/sddm/themes/frieren/assets/frieren.png
```

**Wallpaper гарахгүй:**
```bash
pgrep swww-daemon || swww-daemon &     # daemon асаах
~/.config/hypr/scripts/theme-switch.sh restore
```

**Icon/тэмдэгт ﯿ мэт харагдах:** Nerd font суулга:
```bash
sudo pacman -S ttf-jetbrains-mono-nerd noto-fonts-emoji
fc-cache -f
```

**Terminal зураг солигдохгүй:** kitty `allow_remote_control yes` эсэхийг
шалга, дараа: `pkill -SIGUSR1 -x kitty`. Шинэ kitty нээж үзээрэй.

**NVIDIA карт:** `~/.config/hypr/conf/env.conf` доtorх NVIDIA блокийг
тайлбараас гаргаж (uncomment) идэвхжүүл.

**Waybar/Hyprland алдаа хайх:**
```bash
hyprctl reload          # config дахин ачаалах
waybar                  # terminal-д ажиллуулж алдаа харах
```

---

## 📦 Хэрэглэсэн програмууд
`hyprland · hyprlock · hypridle · waybar · wofi · kitty · swww · swaync ·
sddm · grim/slurp · cliphist · pamixer · brightnessctl · playerctl ·
thunar · polkit-kde-agent · JetBrainsMono Nerd Font`

> Бэлдсэн: Claude (Opus 4.8). Linux дээр ажиллуулж тест хийгээгүй тул эхний
> удаа жижиг засвар хэрэгтэй байж магадгүй — асуудал гарвал бичээрэй.
