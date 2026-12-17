#!/usr/bin/env bash
set -u

echo "=== Mini-SOC Log Summary (WARMACHINE) ==="
echo "Date: $(date)"

echo "[1] Recent warnings and errors"
sudo journalctl -p warning..alert -n 20 --no-pager 2>&1 || true

if [ -r /var/log/auth.log ]; then
    echo "[2] SSH/authentication entries"
    matches=$(grep -Ei 'sshd|authentication|failed password|invalid user' /var/log/auth.log | tail -n 20)
    echo "${matches:-Hakuna entries zilizopatikana.}"
else
    echo "[2] SSH journal entries"
    sudo journalctl -u ssh -u sshd -n 20 --no-pager 2>&1 || true
fi

echo "=== Log summary complete ==="
