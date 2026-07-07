#!/bin/bash

# Toggle mic mute state
pactl set-source-mute 53 toggle &

# Check and send notification
is_muted=$(pactl get-source-mute 53 | grep -oE 'yes|no')
volume=$(pactl get-source-volume 53 | awk '{print $5}' | sed 's/%//')

if [ "$is_muted" = "yes" ]; then
    notify-send -u low -i "audio-input-microphone-muted" "Microphone" "Mic On - $volume%" -t 1500 &
else
    notify-send -u low -i "audio-input-microphone" "Microphone" "Mic Muted" -t 1500 &
fi

# Immediately signal waybar to refresh
pkill -RTMIN+12 waybar
