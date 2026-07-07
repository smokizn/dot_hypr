#!/usr/bin/env bash

state_file="/tmp/lockedin_state"
focus_cfg="$HOME/.config/waybar/config_focus.jsonc"
cfg="$HOME/.config/waybar/config.jsonc"

[ ! -f "$state_file" ] && echo "off" > "$state_file"
state=$(<"$state_file")


if [ "$1" = "toggle" ]; then


    if [ "$state" = "off" ]; then
        echo "on" > "$state_file"
        date +%s > /tmp/lockedin_start.txt

        hyprctl hyprpaper wallpaper eDP-1,/home/flamingo/Pictures/Wallpapers/focus_wall.jpg

        pkill waybar
        sleep 0.7
        nohup waybar -c "$focus_cfg" >/dev/null 2>&1 &
        notify-send " Locked In" "study 🙏"
    else
        echo "off" > "$state_file"
        if [ -f /tmp/lockedin_start.txt ]; then
            start_time=$(<"/tmp/lockedin_start.txt")
            end_time=$(date +%s)
            elapsed=$((end_time - start_time))
            hours=$((elapsed / 3600))
            minutes=$(((elapsed % 3600) / 60))
            notify-send " Normal Mode" "lasted for ${hours}h ${minutes}m"
            rm /tmp/lockedin_start.txt
        fi

        pkill hyprpaper
        sleep 0.5
        hyprpaper &

        pkill waybar
        sleep 0.7
        nohup waybar -c "$cfg" >/dev/null 2>&1 &
    fi

    exit 0
fi


if [ "$state" = "on" ]; then
    icon=""
    tooltip="Locked In: study.."
else
    icon=""
    tooltip="Normal Mode"
fi

echo "{\"text\": \"$icon\", \"tooltip\": \"$tooltip\"}"
