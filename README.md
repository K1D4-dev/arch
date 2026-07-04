# Hyprland dotfiles + install.sh

## Встановлення
1. Розпакуй архів кудись, наприклад `~/hyprland-setup/`
2. Не переміщуй файли з підпапок окремо — install.sh шукає їх відносно
   свого розташування (`hypr/`, `waybar/`, `rofi/`, `mako/`, `sddm-theme/`)
3. Запусти:
```bash
chmod +x install.sh
./install.sh
```

Скрипт:
- ставить усі пакети (Hyprland, PipeWire, NetworkManager, Bluetooth,
  kitty, rofi, waybar, hyprlock/hypridle/hyprpaper, mako, cliphist,
  nautilus, шрифти/іконки, yay, hyprshot, brave-bin, brightnessctl,
  playerctl, sddm)
- копіює всі конфіги в `~/.config/...`
- встановлює кастомну SDDM-тему `hypr-dark` (та сама темна
  сіро-чорна схема з синім акцентом, що й waybar/rofi/mako/hyprlock)
- вмикає NetworkManager, bluetooth, sddm, pipewire

Після завершення: `sudo reboot`, на екрані SDDM обери сесію **Hyprland**.

## Примітки
- Розкладка клавіатури: US + UA, перемикання Alt+Shift
- Авто-блокування вимкнено. Ручне блокування: `SUPER+L`
- Шпалера — суцільний темно-сірий колір (placeholder), той самий фон
  використано і на екрані входу. Заміниш — поклади свою картинку як
  `~/Pictures/wall.jpg` (для SDDM додатково онови
  `/usr/share/sddm/themes/hypr-dark/background.jpg`)
- Скрипт можна перезапускати повторно без проблем (`--needed --noconfirm`)
