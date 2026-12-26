#!/usr/bin/env bash
# Linux Server Health Check - quick overview for sysadmins
set -u
echo "=== System ==="; hostname; uname -a; uptime
echo; echo "=== CPU / Load ==="; uptime | awk -F'load average:' '{print "Load average:" $2}'; nproc 2>/dev/null | xargs echo "CPU cores:"
echo; echo "=== Memory ==="; free -h
echo; echo "=== Disk ==="; df -h -x tmpfs -x devtmpfs
echo; echo "=== Top processes (CPU) ==="; ps aux --sort=-%cpu | head -6
echo; echo "=== Failed systemd services ==="; systemctl --failed --no-legend 2>/dev/null || echo "systemd not available"
echo; echo "=== Listening ports ==="; (ss -tuln 2>/dev/null || netstat -tuln 2>/dev/null) | head -20
echo; echo "=== Recent critical logs ==="; journalctl -p 3 -xb --no-pager 2>/dev/null | tail -20 || echo "journalctl not available"
