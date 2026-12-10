ui_print "————————————————————————————————————
        AIO Reborn module [V5.1]
                 for
         ~Samsung~A03~CORE~

        maintained by: @masalekk
   based on AIO v4 by: @Goofy_Ozy4
 ♥️ thanks for the fixes @sogyia in V1
 ♥️ charging thermal tweak: @Tadassha (TADANO)
————————————————————————————————————"
sleep 1
ui_print "
             Disclaimer ! ! !
I am not responsible for any damage, bootloops,
or bricked devices caused by using this module.
Proceed at your own risk.

————————————————————————————————————"
sleep 5

ui_print "                Fixes
• Charging fix (no endless loop)
• Thermal charging tweak (TADANO fix-change-core)
• QQuick Boot
• 4:45 bootloop fix
• Best audio + 15 volume steps
• Device info
• Broken Setup Wizard fix
• Broken internet connection
• Software navigation always on
————————————————————————————————————"
sleep 0.5

ui_print "            Optimizations
• LMKD tuning for 2GB RAM (AOSP props)
• Dalvik heap + dexopt tuning
• HWUI skiagl for PowerVR (no Vulkan glitches)
• Low-ram enabled (matches stock)
• ZRam 2G lz4, unified VM tuning
• TCP low latency tweak
• Kernel Printk tweaks
• I/O Scheduler [mq-deadline]
• Disable system blurs
• Disable ZRam Writeback
• IMS/VoLTE availability override
• Bluetooth A2DP software path
————————————————————————————————————"
sleep 0.5

ui_print "             Changelogs.
• Reborn: GSI-focused retune of AIO v4
• Samsung dha props replaced with AOSP lmkd props
• low_ram back to stock true
• swappiness conflict fixed, page-cluster 0
• charging loop removed
• dead msm_thermal line removed
————————————————————————————————————"
sleep 0.5

# --- Default config (keep user's settings on update)
if [ -f /data/adb/modules/AIOa3core/config.sh ]; then
  cp /data/adb/modules/AIOa3core/config.sh "$MODPATH/config.sh"
  ui_print "Pengaturan WebUI lama dipertahankan."
elif [ ! -f "$MODPATH/config.sh" ]; then
  cat > "$MODPATH/config.sh" <<'EOF'
CHARGE_CURRENT=3000000
THERMAL_TWEAK=1
ZRAM_SIZE=2G
SWAPPINESS=140
IO_SCHEDULER=mq-deadline
EOF
fi
ui_print "Buka WebUI modul di aplikasi KernelSU untuk mengubah pengaturan."

ui_print "
Enjoy !    :3
"
