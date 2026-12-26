#!/usr/bin/env bash
# List human users, sudoers and last logins
echo "=== Human users (UID >= 1000) ==="; awk -F: '$3>=1000 && $3<65534 {print $1, $3, $6, $7}' /etc/passwd
echo; echo "=== Sudo group ==="; getent group sudo wheel 2>/dev/null || true
echo; echo "=== Last logins ==="; last -n 10 2>/dev/null || true
