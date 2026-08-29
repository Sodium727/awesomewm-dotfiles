#!/bin/sh

pgrep -x flameshot || flameshot &
pgrep -x nm-applet || nm-applet &
pgrep -x fcitx5 || fcitx5 &
xset r rate 160 80
dunst &
pgrep -x redshift || redshift -l 20.86:106.68 -t 6500:3700 -o
xss-lock --transfer-sleep-lock -- slock &
pgrep -x picom || picom &

# brightnessctl -d tpacpi::kbd_backlight s 2
# feh --bg-fill /usr/share/endeavouros/backgrounds/endeavouros-wallpaper.png
