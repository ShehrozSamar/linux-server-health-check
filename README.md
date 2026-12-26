# Linux Server Health Check

A lightweight Bash toolkit for Linux system administrators to quickly check server health, disk usage alerts, and user audits. Built for Red Hat, Ubuntu, and CentOS environments.

## Features
- **health-check.sh** — system info, load, memory, disk, top processes, failed systemd services, listening ports, critical logs
- **disk-alert.sh** — alerts when a filesystem crosses a threshold (default 80%), cron-friendly
- **user-audit.sh** — human users, sudo group members, last logins

## Usage
```bash
chmod +x scripts/*.sh
./scripts/health-check.sh
./scripts/disk-alert.sh 85
./scripts/user-audit.sh
```

## Cron example (disk alert every hour)
```cron
0 * * * * /path/to/scripts/disk-alert.sh 80 >> /var/log/disk-alert.log 2>&1
```

## Tests
```bash
bash tests/test_scripts.sh
```

## Author
Shehroz Samar — Linux System Administrator | Junior DevOps Engineer
Portfolio: https://shehrozsamar.github.io/ · GitHub: https://github.com/ShehrozSamar

## License
MIT
