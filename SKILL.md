---
name: local-port-scanner
description: A tool that scans localhost for active ports and identifies the processes using them on macOS and Linux.
version: 0.1.0
license: Apache-2.0
---

# Local Port Scanner

## Purpose
This skill helps you find which ports are currently in use on your local machine and which processes are using them. It abstracts the differences between `lsof`, `netstat`, and `ss` to provide a consistent experience on both macOS and Linux.

## Instructions
1. Run the script `scripts/run.sh`.
2. Review the list of open ports, their protocols, and the PID/Process Name.
3. Use optional flags to filter by port range or protocol.

## Inputs
- **None**: Scans all active ports by default.

## Outputs
- **Port List**: A table showing Port, Protocol, and Process info printed to stdout.

## Constraints
- Requires `lsof` (macOS) or `netstat`/`ss` (Linux).
- May require `sudo` to see processes owned by other users.
