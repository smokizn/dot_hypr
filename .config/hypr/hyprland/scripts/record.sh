#!/usr/bin/env bash

getdate() {
    date '+%Y-%m-%d_%H.%M.%S'
}

getaudiooutput() {
    echo "alsa_output.pci-0000_74_00.6.HiFi__Speaker__sink.monitor"
}
getactivemonitor() {
    hyprctl monitors -j | jq -r '.[] | select(.focused == true) | .name'
}

xdgvideo="$(xdg-user-dir VIDEOS)"
[[ $xdgvideo = "$HOME" ]] && unset xdgvideo

mkdir -p "${xdgvideo:-$HOME/Videos}"
cd "${xdgvideo:-$HOME/Videos}" || exit

FILE="./recording_$(getdate).mp4"
AUDIO="$(getaudiooutput)"
MONITOR="$(getactivemonitor)"

# Stop if already running
if pgrep wf-recorder > /dev/null; then
    notify-send "Recording Stopped" "Saved to Videos" -a 'Recorder'
    pkill wf-recorder
    exit 0
fi

notify-send "Recording Started" "$(basename "$FILE")" -a 'Recorder'

# Fullscreen with audio
if [[ "$1" == "--fullscreen-sound" ]]; then
    wf-recorder -o "$MONITOR" -a "$AUDIO" --pixel-format yuv420p -f "$FILE"

# Fullscreen no audio
elif [[ "$1" == "--fullscreen" ]]; then
    wf-recorder -o "$MONITOR" --pixel-format yuv420p -f "$FILE"

# Region select
else
    region=$(slurp) || exit 1

    if [[ "$1" == "--sound" ]]; then
        wf-recorder -g "$region" -a "$AUDIO" --pixel-format yuv420p -f "$FILE"
    else
        wf-recorder -g "$region" --pixel-format yuv420p -f "$FILE"
    fi
fi
