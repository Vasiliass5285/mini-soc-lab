# Lab Plan

## Objective
Build a small defensive monitoring lab on Kali Linux WSL and practice checking host
security controls and reviewing system logs.

## Learning outcomes
1. Explain the role of a host firewall.
2. Inspect Linux logging services and recent security-related events.
3. Check whether the Fail2Ban SSH jail is available and active.
4. Perform a limited network inventory scan in an authorized lab.
5. Record evidence and explain limitations accurately.

## Components
- UFW: host firewall status and policy.
- rsyslog / systemd journal: event collection.
- Fail2Ban: log-based protection for services such as SSH.
- Bash: repeatable health and log checks.
- Nmap: basic authorized lab inventory.

## Workflow
1. Prepare Kali Linux WSL and install optional packages.
2. Inspect the current firewall policy.
3. Confirm logging service availability.
4. Inspect the Fail2Ban SSH jail.
5. Run the scripts and save genuine output as evidence.
6. Document findings, limitations, and improvements.
