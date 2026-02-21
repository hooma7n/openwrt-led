#!/bin/sh

echo none > /sys/class/leds/LED0_Red/trigger 2>/dev/null
echo none > /sys/class/leds/LED0_Green/trigger 2>/dev/null
echo none > /sys/class/leds/LED0_Blue/trigger 2>/dev/null

R="/sys/class/leds/LED0_Red/brightness"
G="/sys/class/leds/LED0_Green/brightness"
B="/sys/class/leds/LED0_Blue/brightness"

set_led() {
    echo 0 > $R; echo 0 > $G; echo 0 > $B
    [ "$1" == "red" ] && echo 255 > $R
    [ "$1" == "green" ] && echo 255 > $G
    [ "$1" == "blue" ] && echo 255 > $B
}

while true; do
    if ! ping -c 1 -W 3 8.8.8.8 > /dev/null 2>&1; then
        set_led "red"
        sleep 1
        echo 0 > $R
        sleep 1
    else
        ENABLED=$(uci get passwall.@global[0].enabled 2>/dev/null)
        if [ "$ENABLED" != "1" ]; then
            set_led "blue"
            sleep 5
        else
            if ping -c 1 -W 4 youtube.com > /dev/null 2>&1; then
                set_led "green"
                sleep 10
            else
                set_led "red"
                sleep 5
            fi
        fi
    fi
done
