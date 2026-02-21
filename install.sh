#!/bin/sh

GITHUB_RAW="https://raw.githubusercontent.com/hooma7n/openwrt-led/main"

echo "Downloading Network Monitor Script..."
wget -O /usr/bin/net_monitor.sh $GITHUB_RAW/net_monitor.sh
chmod +x /usr/bin/net_monitor.sh

echo none > /sys/class/leds/LED0_Red/trigger 2>/dev/null
echo none > /sys/class/leds/LED0_Green/trigger 2>/dev/null
echo none > /sys/class/leds/LED0_Blue/trigger 2>/dev/null

sed -i '/net_monitor.sh/d' /etc/rc.local
sed -i '/exit 0/i /usr/bin/net_monitor.sh &' /etc/rc.local

pkill -f net_monitor.sh
/usr/bin/net_monitor.sh &

echo "Installation Complete! Your LEDs are now tracking your connection."
