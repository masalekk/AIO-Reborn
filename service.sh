#!/system/bin/sh
# --- Scripts after full booting
{
    until [[ "$(getprop sys.boot_completed)" == "1" ]]; do
        sleep 3
    done

    # --- Charging Fix
    # Set charge current once after boot, re-apply once after 60s
    # (charger renegotiates on plug; no need for an endless loop)
    MODDIR=${0%/*}
    CHARGE_CURRENT=3000000
    [ -f "$MODDIR/config.sh" ] && . "$MODDIR/config.sh"
    set_voltage() {
        echo "$CHARGE_CURRENT" > /sys/class/power_supply/bq2560x_charger/constant_charge_current
        echo "$CHARGE_CURRENT" > /sys/class/power_supply/bq2560x_charger/input_current_limit
    }
    set_voltage
    sleep 60
    set_voltage
}&
