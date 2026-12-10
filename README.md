![logo](https://github.com/masalekk/AIO-Reborn/blob/main/re-logo.png)
# AIO Reborn | Samsung A03 Core

Fork of [GoofyOzy4/A03CoreTweak-A032](https://github.com/GoofyOzy4/A03CoreTweak-A032) (AIO v4), retuned for GSI on the A03 Core's actual hardware: Unisoc SC9863A, 2GB RAM, PowerVR GE8322.

## Disclaimer: I am not responsible for any damage, bootloops, or bricked devices caused by using this module. Proceed at your own risk.

This module is designed to optimize the performance of the **Samsung A03 Core** device in GSI. It enhances system operation, reduces power consumption, and improves overall device experience.
## Features

- Build.prop optimization for better stability.
- LMKD and Dalvik heap tuning for 2GB RAM (AOSP props that actually apply on GSI).
- HWUI skiagl renderer for PowerVR (avoids Vulkan glitches on GSI).
- Improved power management for fast charging.
- Memory, zram and I/O (mq-deadline) tweaks for smoother operation.
- Fixed bootloops on **GSI** (example: LineageOS GSI).
- Software navigation always available; IMS/VoLTE availability override; Bluetooth A2DP software path.
- Simple WebUI for settings (open the module's WebUI in the KernelSU app): charge current, thermal charging tweak on/off, zram size, swappiness, I/O scheduler, plus live status. Settings are stored in `config.sh` in the module folder and survive updates; zram and thermal changes need a reboot.

## Installation
### Magisk
1. Ensure that **Magisk** is installed on your device.
2. Download the latest module from **Releases**.
3. Install the module via the Magisk app:
   - Open the Magisk app.
   - Navigate to the **Modules** section.
   - Tap "Install from storage" and select the downloaded file.
   - Reboot your device.
### KernelSU
1. Ensure that **KernelSU** is installed on your phone.
2. Download the latest module from **Releases**.
3. Install the module via the manager app:
   - Open the manager app.
   - Navigate to **Modules** section.
   - Tap "Install" and select the downloaded file.
   - Reboot your device.

## Notes

- This module is specifically designed and tested for Samsung A03 Core. Using it on other devices may cause instability.
- It's recommended to back up your important data before installation.
- VoLTE props only help if the vendor IMS stack exists; on Unisoc vendor they may have no effect.

## Credits

- **Goofy_Ozy4** — original AIO module for A03 Core ([A03CoreTweak-A032](https://github.com/GoofyOzy4/A03CoreTweak-A032)), the base of this fork.
- **TADANO (@Tadassha)** — Fix Charging module; its thermal charging tweak is included since v5.1.
- **sogyia** — fixes contributed in AIO V1.

# _Thank you for using this module!_
