# service-health-check

A bash script that performs a quick system health check on Linux servers — disk usage, critical service status, and network reachability — with colored output for fast scanning.

## Usage

```bash
./health-check.sh
```

## What it checks

- **Disk usage** against configurable threshold (default 85%)
- **Critical services** (ssh, systemd-resolved, cron)
- **Internet reachability** (ping to 8.8.8.8)

## Configuration

Edit the thresholds at the top of the script:

```bash
DISK_THRESHOLD=85
LOAD_THRESHOLD=3.0
```

## Output

- 🟢 OK — within thresholds
- 🟡 WARN — soft warning
- 🔴 FAIL — needs attention

## License

MIT
