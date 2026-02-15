#!/usr/bin/env bash
# Battery percent + colored block indicator.

percent=""
if command -v upower >/dev/null 2>&1; then
  dev="$(upower -e | grep -m1 battery || true)"
  if [ -n "$dev" ]; then
    percent="$(upower -i "$dev" | awk '/percentage/ {gsub("%","",$2); print $2; exit}')"
  fi
fi

# fallback (Linux BAT0)
if [ -z "$percent" ] && [ -r /sys/class/power_supply/BAT0/capacity ]; then
  percent="$(cat /sys/class/power_supply/BAT0/capacity 2>/dev/null)"
fi

# If no battery (desktop), show a plug.
if ! [[ "$percent" =~ ^[0-9]+$ ]]; then
  echo "🔌 --%"
  exit 0
fi

# Choose color based on threshold
good="$(tmux show -gqv @sb_good)"
warn="$(tmux show -gqv @sb_warn)"
bad="$(tmux show -gqv @sb_bad)"

color="$bad"
if [ "$percent" -ge 80 ]; then color="$good"
elif [ "$percent" -ge 70 ]; then color="$warn"
fi

# Build 5 blocks
filled=$(( (percent + 19) / 20 ))
blocks=""
for i in 1 2 3 4 5; do
  if [ "$i" -le "$filled" ]; then blocks="${blocks}▰"; else blocks="${blocks}▱"; fi
done

echo "#[fg=$color]🔋 $blocks#[fg=default] ${percent}%"
