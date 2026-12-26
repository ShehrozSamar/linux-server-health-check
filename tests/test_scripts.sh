#!/usr/bin/env bash
set -e
for s in scripts/*.sh; do bash -n "$s" && echo "OK syntax: $s"; done
bash scripts/disk-alert.sh 101 && echo "OK disk-alert runs"
echo "All tests passed"
