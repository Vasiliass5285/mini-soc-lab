# Mini-SOC Lab — WARMACHINE

A small defensive Security Operations Center (SOC) learning lab for Kali Linux on WSL.
It demonstrates basic host firewall checks, Linux logging, Fail2Ban SSH jail monitoring,
and safe local network reconnaissance.

## Scope and safety
- Use only on systems and networks you own or have explicit permission to assess.
- `recon-check.sh` defaults to loopback (`127.0.0.1`) and only scans a target you explicitly provide.
- This is a learning lab, not a production SOC or a replacement for centralized monitoring.

## Project structure

```text
mini-soc-lab/
├── README.md
├── .gitignore
├── configs/
│   ├── fail2ban-jail.local.example
│   ├── sshd-wsl.local
│   └── ufw-policy.md
├── docs/
│   ├── architecture.md
│   ├── lab-plan.md
│   ├── limitations.md
│   └── testing-results.md
└── scripts/
    ├── health-check.sh
    ├── log-summary.sh
    └── recon-check.sh
```

## Requirements

- Kali Linux or another Debian-based Linux distribution (WSL is supported).
- Bash.
- Optional: `ufw`, `rsyslog`, `fail2ban`, and `nmap`.
- `sudo` access for service and firewall status checks.

Install optional tools on Kali/Debian:

```bash
sudo apt update
sudo apt install -y ufw rsyslog fail2ban nmap
```

## Make scripts executable

From the project directory:

```bash
chmod +x scripts/*.sh
```

## Run the checks

```bash
./scripts/health-check.sh
./scripts/log-summary.sh
./scripts/recon-check.sh
```

For a permitted lab host, pass its IP explicitly:

```bash
./scripts/recon-check.sh 192.168.56.10
```

Only use an address belonging to your isolated lab or a system you are authorized to test.

## Suggested lab setup

1. Confirm that `ufw`, `rsyslog`, and `fail2ban` are installed.
2. Review `configs/ufw-policy.md` before changing firewall rules.
3. Review `configs/fail2ban-jail.local.example`; adapt it only for your own SSH service.
4. Run the health check and record the actual output in `docs/testing-results.md`.
5. Run the log summary and review the output for unexpected errors.
6. Run the recon check against loopback or an authorized lab machine only.

## GitHub upload

Create an empty repository on your new GitHub account, then run:

```bash
git init
git add .
git commit -m "Restore Mini-SOC defensive security lab"
git branch -M main
git remote add origin https://github.com/YOUR-USERNAME/mini-soc-lab.git
git push -u origin main
```

Replace `YOUR-USERNAME` with your new GitHub username. If `origin` already exists, inspect it with `git remote -v` and update it with:

```bash
git remote set-url origin https://github.com/YOUR-USERNAME/mini-soc-lab.git
```

## License

For educational use. Add a license file if you want to publish the project under a specific open-source license.
