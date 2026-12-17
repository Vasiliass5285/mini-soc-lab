#!/usr/bin/env bash
set -u

echo "=== Mini-SOC Health Check (WARMACHINE) ==="
echo "Date: $(date)"
echo

echo "[1] UFW firewall status"
if command -v ufw >/dev/null 2>&1; then
    sudo ufw status 2>&1 || true
else
    echo "UFW is not installed."
fi
echo

echo "[2] rsyslog service status"
if command -v service >/dev/null 2>&1; then
    sudo service rsyslog status 2>&1 | head -n 5 || true
else
    echo "The service command is not available."
fi
echo

echo "[3] Fail2Ban SSH jail status"
if command -v fail2ban-client >/dev/null 2>&1; then
    sudo fail2ban-client status sshd 2>&1 || true
else
    echo "Fail2Ban is not installed."
fi
echo

echo "=== Health check complete ==="
