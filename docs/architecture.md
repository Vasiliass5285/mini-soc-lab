# Architecture

```text
                WARMACHINE (Kali Linux / WSL)
                           |
             +-------------+-------------+
             |             |             |
           UFW          rsyslog       Fail2Ban
        Firewall       Log service     SSH jail
             |             |             |
             +-------------+-------------+
                           |
                    Bash monitoring
                           |
              +------------+------------+
              |            |            |
         health-check  log-summary  recon-check
              |            |            |
              +------------+------------+
                           |
                    Human review
                    and evidence
```

## Data flow
- The operating system and services produce events.
- rsyslog and/or the systemd journal retain system events.
- Fail2Ban can inspect authentication logs and report jail status.
- The Bash scripts query status and display concise results.
- The operator reviews output and records findings.

The scripts are read-only checks except for the use of `sudo` to query protected
service information. They do not automatically change firewall or Fail2Ban settings.
