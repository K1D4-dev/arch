#!/usr/bin/env bash
# install.sh — повне встановлення Hyprland-оточення на Arch Linux
# Пакети + автоматичне розкладання конфігів + SDDM з кастомною темою
#
# Запуск: ./install.sh   (з розпакованої папки архіву, конфіги беруться
# відносно розташування цього скрипта — не переміщуй файли окремо)

set -e

SCRIPT_DIR="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"

echo "==> Оновлення системи"
sudo pacman -Syu --noconfirm

echo "==> 1. Ядро Hyprland + Wayland-утиліти"
sudo pacman -S --needed --noconfirm \
  hyprland \
  xdg-desktop-portal-hyprland \
  xdg-desktop-portal \
  qt5-wayland \
  qt6-wayland \
  polkit-kde-agent

echo "==> 2. Графіка (AMD)"
# mesa-vdpau прибрали з репозиторіїв після mesa 25.3.0 (VDPAU видалили
# з opensource AMD-драйверів), тому цього пакета більше не існує.
sudo pacman -S --needed --noconfirm \
  mesa \
  vulkan-radeon \
  libva-mesa-driver

echo "==> 3. Аудіо (PipeWire)"
sudo pacman -S --needed --noconfirm \
  pipewire \
  pipewire-alsa \
  pipewire-pulse \
  pipewire-jack \
  wireplumber

echo "==> 4. Мережа (NetworkManager)"
sudo pacman -S --needed --noconfirm \
  networkmanager \
  network-manager-applet

echo "==> 5. Bluetooth"
sudo pacman -S --needed --noconfirm \
  bluez \
  bluez-utils \
  blueman

echo "==> 6. Термінал / лаунчер / бар"
sudo pacman -S --needed --noconfirm \
  kitty \
  rofi-wayland \
  waybar

echo "==> 7. Lock / idle / wallpaper / скріншоти / буфер обміну"
sudo pacman -S --needed --noconfirm \
  hyprlock \
  hypridle \
  hyprpaper \
  mako \
  cliphist \
  wl-clipboard \
  grim \
  slurp

echo "==> 8. Файловий менеджер"
sudo pacman -S --needed --noconfirm \
  nautilus \
  gvfs

echo "==> 9. Шрифти та іконки"
sudo pacman -S --needed --noconfirm \
  ttf-jetbrains-mono-nerd \
  noto-fonts \
  noto-fonts-emoji \
  papirus-icon-theme

echo "==> 10. Клавіші гучності / яскравості / медіа"
sudo pacman -S --needed --noconfirm \
  brightnessctl \
  playerctl

echo "==> 11. Display manager (SDDM)"
sudo pacman -S --needed --noconfirm sddm

echo "==> 12. AUR helper (yay)"
if ! command -v yay &> /dev/null; then
  sudo pacman -S --needed --noconfirm git base-devel
  tmpdir=$(mktemp -d)
  git clone https://aur.archlinux.org/yay.git "$tmpdir/yay"
  (cd "$tmpdir/yay" && makepkg -si --noconfirm)
  rm -rf "$tmpdir"
else
  echo "yay вже встановлено, пропускаю"
fi

echo "==> 13. Пакети з AUR (hyprshot, brave)"
yay -S --needed --noconfirm hyprshot brave-bin

echo "==> 14. Розкладання конфігів по місцям"
mkdir -p ~/.config/hypr ~/.config/waybar ~/.config/rofi ~/.config/mako ~/Pictures

cp "$SCRIPT_DIR/hypr/hyprland.conf"  ~/.config/hypr/hyprland.conf
cp "$SCRIPT_DIR/hypr/hyprpaper.conf" ~/.config/hypr/hyprpaper.conf
cp "$SCRIPT_DIR/hypr/hyprlock.conf"  ~/.config/hypr/hyprlock.conf
cp "$SCRIPT_DIR/hypr/hypridle.conf"  ~/.config/hypr/hypridle.conf

cp "$SCRIPT_DIR/waybar/config.jsonc" ~/.config/waybar/config
cp "$SCRIPT_DIR/waybar/style.css"    ~/.config/waybar/style.css

cp "$SCRIPT_DIR/rofi/config.rasi" ~/.config/rofi/config.rasi

cp "$SCRIPT_DIR/mako/config" ~/.config/mako/config

cp "$SCRIPT_DIR/wall-placeholder.jpg" ~/Pictures/wall.jpg

echo "==> 15. Встановлення кастомної SDDM-теми (hypr-dark)"
sudo mkdir -p /usr/share/sddm/themes/hypr-dark
sudo cp -r "$SCRIPT_DIR/sddm-theme/hypr-dark/." /usr/share/sddm/themes/hypr-dark/

sudo mkdir -p /etc/sddm.conf.d
sudo tee /etc/sddm.conf.d/theme.conf > /dev/null << EOF
[Theme]
Current=hypr-dark
EOF

echo "==> 16. Увімкнення сервісів"
sudo systemctl enable --now NetworkManager
sudo systemctl enable --now bluetooth
sudo systemctl enable sddm
systemctl --user enable --now pipewire pipewire-pulse wireplumber

echo ""
echo "==> Готово!"
echo "Все встановлено, конфіги розкладені, SDDM з темою hypr-dark увімкнено."
echo "Перезавантажся: sudo reboot"
echo "На екрані входу обери сесію 'Hyprland'."
