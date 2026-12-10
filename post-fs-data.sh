#!/system/bin/sh
# --- ZRam
# - Parameters
ZRAM_SIZE=2G
ZRAM_SWAPINNES=140
# - Start tweak
zramctl --flush /dev/zram0
zramctl --reset /dev/zram0
sleep 3
echo lz4 > /sys/block/zram0/comp_algorithm
echo "$ZRAM_SIZE" > /sys/block/zram0/disksize
echo 0 > /sys/block/zram0/writeback
sleep 2.5
zramctl /dev/zram0

# --- VM tuning for zram (single place, no conflict with service.sh)
echo "$ZRAM_SWAPINNES" > /proc/sys/vm/swappiness
echo 0 > /proc/sys/vm/page-cluster
echo 5 > /proc/sys/vm/dirty_background_ratio
echo 10 > /proc/sys/vm/dirty_ratio

# --- Kernel Tweak
echo 0   0   0   0 > /proc/sys/kernel/printk
echo 0 > /proc/sys/kernel/printk_delay
echo 0 > /proc/sys/kernel/printk_ratelimit_burst
echo 0 > /proc/sys/kernel/printk_ratelimit
echo 0 > /proc/sys/kernel/dmesg_restrict

# --- I/O Scheduler: mq-deadline suits eMMC better than noop
for blk in mmcblk0 mmcblk1; do
    if [ -e /sys/block/$blk/queue/scheduler ]; then
        echo mq-deadline > /sys/block/$blk/queue/scheduler
        echo 128 > /sys/block/$blk/queue/read_ahead_kb
    fi
done

# --- Network
echo 1 > /proc/sys/net/ipv4/tcp_low_latency
