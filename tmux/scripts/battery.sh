#!/bin/sh
set -eu

ac_online=0
for supply in /sys/class/power_supply/*; do
    [ -e "$supply/type" ] || continue
    type=$(cat "$supply/type" 2>/dev/null || true)
    if [ "$type" = "Mains" ] && [ -f "$supply/online" ]; then
        if [ "$(cat "$supply/online" 2>/dev/null || echo 0)" = "1" ]; then
            ac_online=1
            break
        fi
    fi
done

if [ "$ac_online" -eq 1 ]; then
    printf ""
    exit 0
fi

for bat in /sys/class/power_supply/BAT*; do
    [ -e "$bat/capacity" ] || continue
    cap=$(cat "$bat/capacity")
    printf "󰄌 %s%%" "$cap"
    exit 0
done
