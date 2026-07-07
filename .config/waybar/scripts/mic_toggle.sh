#!/bin/bash

# Just check current mic status, don't toggle
is_muted=$(pactl get-source-mute 53 | grep -oE 'yes|no')
volume=$(pactl get-source-volume 53 | awk '{print $5}' | sed 's/%//')

# Return JSON for waybar
if [ "$is_muted" = "yes" ]; then
    echo "{\"text\": \"󰍭\", \"tooltip\": \"Unmute Mic\"}"
else
    echo "{\"text\": \"󰍬\", \"tooltip\": \"$volume %,  Mute Mic\"}"
fi
