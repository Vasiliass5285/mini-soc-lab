# Testing Results

> Fill this document with results from your own machine. Do not claim a test passed
> unless you ran it and observed the result.

## Environment
- Hostname: WARMACHINE
- OS: Kali Linux on WSL
- Test date:
- Kernel / WSL version:

## Test record

| Test | Command | Actual result | Status |
|---|---|---|---|
| Firewall status | `sudo ufw status verbose` | Add observed output | Not tested |
| rsyslog status | `sudo service rsyslog status` | Add observed output | Not tested |
| Fail2Ban SSH jail | `sudo fail2ban-client status sshd` | Add observed output | Not tested |
| Log summary | `./scripts/log-summary.sh` | Add observed output | Not tested |
| Local recon | `./scripts/recon-check.sh` | Add observed output | Not tested |

## Interpretation
Explain what each result means. For example, an active Fail2Ban service does not by
itself prove that an IP address has been banned. A jail may show zero failures and
zero banned addresses when no matching events have occurred.

## Evidence
Add screenshots or sanitized terminal output here. Remove usernames, public IP
addresses, tokens, and other private information before publishing.
