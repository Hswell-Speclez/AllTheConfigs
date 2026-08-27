#!/bin/bash
EXTERNAL="HDMI-1"
INTERNAL="eDP-1"

if xrandr | grep -q "^${EXTERNAL} connected"; then
    o --- External monitor IS connected ---
    xrandr --output "$EXTERNAL" --mode 2560x1440 --rotate left --left-of "$INTERNAL" \
           --output "$INTERNAL" --mode 3072x1920 --rate 120
else
    xrandr --output "$EXTERNAL" --off \
           --output "$INTERNAL" --mode 3072x1920 --rate 120
fi
