#!/bin/bash
WALL_DIR=~/Pictures/wallpapers

shopt -s nullglob
files=( "$WALL_DIR"/*.{jpg,jpeg,png,gif,bmp} )

if [ ${#files[@]} -eq 0 ]; then
    echo "错误：$WALL_DIR 中未找到任何图片" >&2
    exit 1
fi

if xrandr | grep -q "HDMI-1 connected"; then
    if [ ${#files[@]} -lt 2 ]; then
        echo "警告：只有一张图片，将重复用于两个显示器" >&2
        img1="${files[RANDOM % ${#files[@]}]}"
        img2="$img1"
    else
        mapfile -t selected < <(printf "%s\n" "${files[@]}" | shuf -n 2)
        img1="${selected[0]}"
        img2="${selected[1]}"
    fi
    feh --bg-fill --output eDP-1 "$img1" --output HDMI-1 "$img2"
else
    img="${files[RANDOM % ${#files[@]}]}"
    feh --bg-fill --output eDP-1 "$img"
fi
