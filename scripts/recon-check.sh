#!/usr/bin/env bash
set -u

TARGET="${1:-127.0.0.1}"
if [[ "$TARGET" == -* ]]; then
    echo "Target si sahihi"; exit 1
fi

if ! command -v nmap >/dev/null 2>&1; then
    echo "Nmap is not installed. Install it with: sudo apt install nmap"
    exit 1
fi

echo "=== Mini-SOC Authorized Recon Check ==="
echo "Target: ${TARGET}"
# Scan only hosts you own or are authorized to test.
nmap -sT --top-ports 20 --reason "$TARGET"
status=$?
echo "Nmap exit status: ${status}"
exit "$status"
