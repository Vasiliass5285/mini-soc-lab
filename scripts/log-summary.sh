#!/usr/bin/env bash
set -u

echo "=== Mini-SOC Log Summary (WARMACHINE) ==="
echo "Date: $(date)"
echo

if command -v journalctl >/dev/null 2>&1; then
    echo "[1] Recent warnings and errors from the system journal"
    sudo journalctl -p warning..alert -n 20 --no-pager 2>&1 || true
else
    echo "journalctl is not available."
fi
echo

if [ -r /var/log/auth.log ]; then
    echo "[2] Recent SSH/authentication-related log entries"
    grep -Ei 'ssh|sshd|authentication|failed password|invalid user' /var/log/auth.log \
        | tail -n 20 || true
elif command -v journalctl >/dev/null 2>&1; then
    echo "[2] Recent SSH service journal entries"
    sudo journalctl -u ssh -n 20 --no-pager 2>&1 || \
        sudo journalctl -u sshd -n 20 --no-pager 2>&1 || true
else
    echo "No readable authentication log or journalctl command was found."
fi

echo
echo "=== Log summary complete ==="
