# OpenWrt Network & Passwall LED Visualizer

[English version below]

این اسکریپت وضعیت اتصال اینترنت و وی‌پی‌ان (Passwall) شما را از طریق چراغ‌های LED روتر نمایش می‌دهد.

## 🟢 راهنمای وضعیت رنگ‌ها

| رنگ | وضعیت | مفهوم |
| :--- | :--- | :--- |
| **قرمز چشمک‌زن** | 🔴 | **قطع بودن اینترنت**: پینگ به 8.8.8.8 برقرار نیست |
| **آبی ثابت** | 🔵 | **بدون وی‌پی‌ان**: اینترنت وصل است اما Passwall خاموش است |
| **سبز ثابت** | 🟢 | **وضعیت عالی**: وی‌پی‌ان متصل است و یوتیوب باز می‌شود |
| **قرمز ثابت** | 🔴 | **خطای اتصال**: Passwall روشن است اما به اینترنت آزاد دسترسی ندارد |

## 🚀 نصب سریع

کد زیر را کپی کرده و در ترمینال SSH روتر خود وارد کنید:

```bash
wget -qO- https://raw.githubusercontent.com/hooma7n/openwrt-led/main/install.sh | sh
```

---

## 🟢 Status Guide (English)

Monitor your Internet and VPN (Passwall) status directly via your router's RGB LEDs.

| Color | State | Meaning |
| :--- | :--- | :--- |
| **Blinking Red** | 🔴 | **No Internet**: Ping to 8.8.8.8 failed |
| **Solid Blue** | 🔵 | **VPN OFF**: Internet is UP, but Passwall is manually disabled |
| **Solid Green** | 🟢 | **All Good**: VPN is connected and YouTube is reachable |
| **Solid Red** | 🔴 | **VPN Broken**: Passwall is ON, but cannot reach the free internet |

## 🚀 One-Step Installation

Run this command in your OpenWrt SSH terminal:

```bash
wget -qO- https://raw.githubusercontent.com/hooma7n/openwrt-led/main/install.sh | sh
```

---
*Created with ❤️ by [hooma7n](https://github.com/hooma7n)*
