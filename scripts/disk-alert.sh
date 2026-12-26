#!/usr/bin/env bash
# Alert when any filesystem crosses threshold (default 80%)
THRESHOLD="${1:-80}"
df -P -x tmpfs -x devtmpfs | tail -n +2 | while read -r fs size used avail pct mount; do
  usage=${pct%\%}
  if [ "$usage" -ge "$THRESHOLD" ]; then echo "ALERT: $mount is ${usage}% full (threshold ${THRESHOLD}%)"; fi
done
