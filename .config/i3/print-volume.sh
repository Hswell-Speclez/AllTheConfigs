#!/bin/bash
STEP=5

case "$1" in
    up)
        wpctl set-volume @DEFAULT_AUDIO_SINK@ ${STEP}%+ >/dev/null 2>&1
        ;;
    down)
        wpctl set-volume @DEFAULT_AUDIO_SINK@ ${STEP}%- >/dev/null 2>&1
        ;;
    mute)
        wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle >/dev/null 2>&1
        ;;
esac

output=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ 2>/dev/null)
if [[ -z "$output" ]]; then
    notify-send -u critical -r 1002 "volume" "error"
    exit 1
fi

vol=$(echo "$output" | awk '{print $2}')
if echo "$output" | grep -q "MUTED"; then
    muted=true
else
    muted=false
fi

if [[ "$vol" =~ ^[0-9]+([.][0-9]+)?$ ]]; then
    pct=$(awk -v v="$vol" 'BEGIN{printf "%.0f", v * 100}')
else
    pct=0
fi

if $muted; then
    icon="audio-volume-muted-symbolic"
    text="muted"
elif [ "$pct" -ge 50 ]; then
    icon="audio-volume-high-symbolic"
    text="${pct}%"
elif [ "$pct" -ge 1 ]; then
    icon="audio-volume-medium-symbolic"
    text="${pct}%"
else
    icon="audio-volume-low-symbolic"
    text="${pct}%"
fi

notify-send -r 1002 -i "$icon" -t 1500 "Volume" "$text"
