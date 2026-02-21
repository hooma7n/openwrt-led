# OpenWrt Network & Passwall LED Visualizer

Monitor your Internet and VPN (Passwall) status directly via your router's RGB LEDs.

## 🟢 Status Guide

- **Blinking Red**: 🔴 No Internet (ISP Down).
- **Solid Blue**: 🔵 Internet is UP, but Passwall is manually **OFF**.
- **Solid Green**: 🟢 All Good! Internet is UP and VPN is **Connected**.
- **Solid Red**: 🔴 Internet is UP, but VPN connection is **Broken**.

## 🚀 One-Step Installation

```bash
wget -qO- https://raw.githubusercontent.com/hooma7n/openwrt-led/main/install.sh | sh
```

---
*Created with ❤️ by hooma7n*