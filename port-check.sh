#!/usr/bin/env bash
# Check whether a host accepts connections on a port.
host="${1:?Usage: port-check.sh HOST PORT}"
port="${2:?Usage: port-check.sh HOST PORT}"
if timeout 3 bash -c "</dev/tcp/$host/$port" 2>/dev/null; then
  echo "OPEN: $host:$port"
else
  echo "CLOSED: $host:$port"
  exit 1
fi
