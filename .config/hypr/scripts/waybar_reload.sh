#!/bin/bash
start_waybar() {
    setsid waybar >/dev/null 2>&1 < /dev/null &
}

if [[ $1 == "--hard" ]]; then
    killall waybar 2>/dev/null
    while pidof waybar >/dev/null; do sleep 0.1; done
    start_waybar
elif pidof waybar >/dev/null; then
    killall -SIGUSR2 waybar
else
    start_waybar
fi
