#!/usr/bin/env bash
# Warn when the root filesystem passes a usage limit.
limit="${1:-80}"
used=$(df -P / | awk 'NR==2 {print $(NF-1)}' | tr -d '%')
if [ "$used" -ge "$limit" ]; then
  echo "WARNING: / is at ${used}%"
  exit 1
fi
echo "OK: / is at ${used}%"
