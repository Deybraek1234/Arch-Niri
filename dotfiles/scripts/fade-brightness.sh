#!/bin/sh
# usage: fade-brightness TARGET   (e.g. 0.3)
export LC_ALL=C   # use a dot as the decimal separator

obj="rs.wl-gammarelay / rs.wl.gammarelay Brightness"
current=$(busctl --user get-property $obj | awk '{print $2}')
steps=5

for i in $(seq 1 $steps); do
    value=$(awk -v a="$current" -v b="$1" -v i="$i" -v n="$steps" \
        'BEGIN { printf "%.3f", a + (b - a) * i / n }')
    busctl --user set-property $obj d "$value"
    sleep 0.01
done
