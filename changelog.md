# What's new in this update?
### v5.1
- Add Fix Charging thermal tweak from TADANO's fix-change-core: empty /vendor/etc/thermal.conf overlay so thermal throttling no longer cuts charge current (charging loop part already included since v5). Watch battery temperature while charging.
- Credits completed: Goofy_Ozy4 (AIO v4 base) and TADANO/@Tadassha (Fix Charging thermal tweak) credited in module banner, README, and author line. Install instructions mention KernelSU only.
- Add simple WebUI (open from the KernelSU app): status (battery temperature, charge current, zram, I/O scheduler, swappiness) and settings for charge current, thermal charging tweak, zram size, swappiness, and I/O scheduler. Settings persist in config.sh; zram and thermal changes apply after reboot.
### v5 — AIO Reborn
#### Fixes
- Software navigation always available on GSI (qemu.hw.mainkeys=0)
- IMS/VoLTE availability override props (helps only if vendor IMS exists)
- Bluetooth A2DP hardware offload disabled (software path, more stable on GSI)
- Charging fix no longer loops forever; applied once after boot + one re-apply
#### Optimizations
- Samsung dha/sdha props removed (ignored on AOSP GSI), replaced with AOSP lmkd tuning for 2GB RAM + zram
- ro.config.low_ram back to true, matching stock S9 vendor
- Dalvik heap tuned for 2GB; dexopt speed-profile with dex2oat limited to 2 threads
- HWUI forced to skiagl, Vulkan off (PowerVR GE8322 glitches on GSI)
- Frame-rate override disabled (60Hz panel)
- Volume steps raised to 15
- ZRam VM tuning unified in post-fs-data (swappiness 140, page-cluster 0)
- I/O scheduler mq-deadline + 128KB read-ahead (was noop)
- Dead msm_thermal line removed (Qualcomm path, absent on Unisoc)
---
### v4 (Goofy_Ozy4)
- Add broken internet connection fix (Action.sh)
- Setup wizard fix moved to Action button
- Less dirty bg ratio, very low memory killer props
---
- # Support
**Official development channel** — https://t.me/A03Cdevelopment
; **GitHub repository** — https://github.com/masalekk/AIO-Reborn
; **Upstream** — https://github.com/GoofyOzy4/A03CoreTweak-A032
