#!/bin/bash

CACHE="$HOME/.cache/brightness_prev"
STEP=15
DELAY=0.005

current=$(brightnessctl g)

fade_down() {
    echo "$current" > "$CACHE"
    for ((b=current; b>0; b-=STEP)); do
        brightnessctl s "$b" >/dev/null
        sleep $DELAY
    done
    brightnessctl s 0
}

fade_up() {
    target=$(cat "$CACHE")
    for ((b=0; b<=target; b+=STEP)); do
        brightnessctl s "$b" >/dev/null
        sleep $DELAY
    done
    brightnessctl s "$target"
}

if [ "$current" -gt 0 ]; then
    fade_down
else
    if [ -f "$CACHE" ]; then
        fade_up
    else
        brightnessctl s 50%
    fi
fi

