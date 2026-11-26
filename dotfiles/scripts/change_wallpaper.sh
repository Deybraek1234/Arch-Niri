#!/bin/bash

if [ "$1" == "random" ]; then
    dir="$HOME/Pictures/wallpaper"
    l="$(find "$dir" -maxdepth 1 -type f | shuf -n 10 | shuf -n 1)"
else
    l="$1"
    close=1
fi

cp "$l" /tmp/picture.jpg &
wallust run "$l" 
awww img "$l" --transition-type "wave" --transition-fps 60 --transition-duration 1 &

~/scripts/niri.sh &
~/scripts/mako.sh &
~/scripts/swaylock.sh &
~/scripts/starship.sh &

if [ -n "$close" ]; then
  hyprctl dispatch "hl.dsp.window.close({window = 'class:wallpaper'})"
fi
