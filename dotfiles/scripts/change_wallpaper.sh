#!/bin/bash

if [ "$1" == "random" ]; then
    l="$(find "$HOME/Pictures/wallpaper" -maxdepth 1 -type f | shuf -n 1)"
else
    l="$1"
    close=1
fi

awww img "$l" --transition-type "wave" --transition-fps 60 --transition-duration 1 &

ln -sf "$l" /var/tmp/picture.jpg
wallust run -b fastresize "$l" 

for s in niri mako swaylock starship; do
  ~/scripts/$s.sh $
done 

if [ -n "$close" ]; then
  hyprctl dispatch "hl.dsp.window.close({window = 'class:wallpaper'})"
fi
