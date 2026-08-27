#!/bin/bash
STEP=5

case "$1" in
    up)
        brightnessctl set +${STEP}% >/dev/null 2>&1
        ;;
    down)
        brightnessctl set ${STEP}%- >/dev/null 2>&1
        ;;
esac

cur=$(brightnessctl g 2>/dev/null)
max=$(brightnessctl m 2>/dev/null)

if [[ -z "$cur" || -z "$max" || "$max" -eq 0 ]]; then
    notify-send -u critical -r 1001 "brightness" "error"
    exit 1
fi

pct=$((100 * cur / max))

if [ "$pct" -ge 80 ]; then
    icon="display-brightness-high-symbolic"
elif [ "$pct" -ge 40 ]; then
    icon="display-brightness-medium-symbolic"
else
    icon="display-brightness-low-symbolic"
fi

notify-send -r 1001 -i "$icon" -t 1500 "Brightness" "${pct}%"
