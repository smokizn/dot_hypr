#!/bin/bash

mpv --no-terminal /home/smoke/.config/waybar/gunshot.mp3 &

GUN_STATE="/tmp/waybar_gun_state.json"
BULLET_STATE="/tmp/waybar_bullet_state.json"

echo '{"text":"🔫","class":"shooting"}' > "$GUN_STATE"
echo '{"text":"💨","class":"bullet"}' > "$BULLET_STATE"
pkill -RTMIN+8 waybar
pkill -RTMIN+9 waybar

sleep 0.05


echo '{"text":"☄️","class":"bullet"}' > "$BULLET_STATE"
pkill -RTMIN+9 waybar

sleep 0.05


echo '{"text":"💥","class":"impact"}' > "$BULLET_STATE"
pkill -RTMIN+9 waybar

sleep 0.12


echo '{"text":"🔫","class":"idle"}' > "$GUN_STATE"
echo '{"text":"","class":"hidden"}' > "$BULLET_STATE"
pkill -RTMIN+8 waybar
pkill -RTMIN+9 waybar