#!/usr/bin/env bash
set -u

TARGET="${1:-127.0.0.1}"

echo "=== Mini-SOC Authorized Recon Check ==="
echo "Target: ${TARGET}"
echo

if ! command -v nmap >/dev/null 2>&1; then
    echo "Nmap is not installed. Install it with: sudo apt install nmap"
    exit 1
fi

# Deliberately limited to a basic TCP connect scan of common ports.
# Run only against loopback or a host/network you own or are authorized to test.
echo "Running a basic scan of common TCP ports..."
nmap -sT --top-ports 20 --reason "$TARGET"
status=$?

echo
echo "Nmap exit status: ${status}"
echo "=== Recon check complete ==="
exit "$status"
