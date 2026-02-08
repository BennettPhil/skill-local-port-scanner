#!/usr/bin/env bash

# Local Port Scanner
# Shows open ports and associated processes.

set -euo pipefail

OS=$(uname -s)

echo "Scanning local ports on $OS..."
echo "=========================================="
printf "%-10s %-10s %-20s\n" "PORT" "PROTO" "PROCESS"
echo "------------------------------------------"

if [[ "$OS" == "Darwin" ]]; then
  # macOS logic using lsof
  lsof -i -P -n | grep LISTEN | awk '{
    split($9, a, ":");
    port = a[length(a)];
    proto = $8;
    proc = $1 "[" $2 "]";
    printf "%-10s %-10s %-20s\n", port, proto, proc
  }' | sort -n -k1 | uniq
elif [[ "$OS" == "Linux" ]]; then
  # Linux logic using ss if available, otherwise netstat
  if command -v ss >/dev/null 2>&1; then
    ss -tulnp | grep LISTEN | awk '{
      split($5, a, ":");
      port = a[length(a)];
      proto = $1;
      # Extract process name from the last column
      match($7, /users:\(\("([^\"]+)"/, m);
      proc = m[1];
      printf "%-10s %-10s %-20s\n", port, proto, proc
    }' | sort -n -k1
  else
    netstat -tulnp | grep LISTEN | awk '{
      split($4, a, ":");
      port = a[length(a)];
      proto = $1;
      proc = $7;
      printf "%-10s %-10s %-20s\n", port, proto, proc
    }' | sort -n -k1
  fi
else
  echo "Error: OS $OS not supported."
  exit 1
fi

echo "=========================================="
