#!/usr/bin/env bash
# Shows ↓/↑ in KB/s based on /proc/net/dev deltas.
# Prints 0/0 if no interface.

state="/tmp/tmux_netspeed_${USER}"
iface=""

# pick a likely interface
for c in wlp0s20f3 wlan0 wlp* enp* eth0; do
  iface="$(ls /sys/class/net 2>/dev/null | grep -m1 "^${c}$" || true)"
  [ -n "$iface" ] && break
done

# generic fallback: first non-lo interface
if [ -z "$iface" ]; then
  iface="$(ls /sys/class/net 2>/dev/null | grep -v '^lo$' | head -1)"
fi

if [ -z "$iface" ] || [ ! -r /proc/net/dev ]; then
  echo "🌐 ↓0 ↑0"
  exit 0
fi

read_rx_tx() {
  awk -v i="$iface" '
    $0 ~ i":" {
      gsub(":", "", $1);
      print $2 " " $10;
      exit
    }' /proc/net/dev
}

now="$(date +%s)"
read -r rx tx < <(read_rx_tx)

# If first run, store and show 0/0
if [ ! -f "$state" ]; then
  echo "$now $rx $tx" > "$state"
  echo "🌐 ↓0 ↑0"
  exit 0
fi

read -r prev_t prev_rx prev_tx < "$state"
dt=$(( now - prev_t ))
[ "$dt" -le 0 ] && dt=1

drx=$(( rx - prev_rx ))
dtx=$(( tx - prev_tx ))
[ "$drx" -lt 0 ] && drx=0
[ "$dtx" -lt 0 ] && dtx=0

# bytes/sec -> KB/s
down=$(( drx / dt / 1024 ))
up=$(( dtx / dt / 1024 ))

echo "$now $rx $tx" > "$state"
echo "🌐 ↓${down}K ↑${up}K"
