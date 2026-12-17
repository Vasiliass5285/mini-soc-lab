# UFW Firewall Policy — Lab Notes

This document describes a conservative baseline for a machine you administer.
Read the rules and confirm your access method before applying firewall changes.

## Intended policy

- Default incoming traffic: deny.
- Default outgoing traffic: allow.
- Allow SSH only when it is needed for the lab.
- Prefer limiting SSH access to a trusted lab subnet rather than allowing it from everywhere.

## Inspect current state

```bash
sudo ufw status verbose
sudo ufw show added
```

## Example baseline (review before applying)

```bash
sudo ufw default deny incoming
sudo ufw default allow outgoing
```

If SSH is required, first identify the trusted source subnet and use a narrowly scoped
allow rule appropriate to your environment. Do not apply a broad SSH allow rule on a
machine exposed to untrusted networks.

Enable UFW only after checking that you will not lock yourself out:

```bash
sudo ufw enable
sudo ufw status verbose
```

To disable the firewall during recovery:

```bash
sudo ufw disable
```

These commands change firewall state. Use them only on a system you administer.
