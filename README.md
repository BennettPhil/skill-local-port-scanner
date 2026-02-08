# local-port-scanner

A tool that scans localhost for active ports and identifies the processes using them on macOS and Linux.

## Quick Start

```bash
chmod +x scripts/run.sh
./scripts/run.sh
```

## Prerequisites
- macOS: `lsof` (pre-installed)
- Linux: `ss` (from iproute2) or `netstat` (from net-tools)
