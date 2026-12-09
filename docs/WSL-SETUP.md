# WSL2 setup (Windows)

This guide sets up Ubuntu on Windows using WSL2. It assumes Windows 10 (version 2004 or later) or Windows 11.

## 1. Install WSL

Open **PowerShell as Administrator** and run:

```powershell
wsl --install
```

Restart when prompted. This installs WSL2 and Ubuntu by default.

To confirm the version:

```powershell
wsl --list --verbose
```

Ensure Ubuntu shows `VERSION 2`. If not:

```powershell
wsl --set-version Ubuntu 2
```

## 2. Create your Linux user

On first launch, Ubuntu asks for a username and password. The password does not show as you type; this is normal.

## 3. Update the system

```bash
sudo apt update && sudo apt upgrade -y
```

## 4. Enable systemd (recommended)

Many services and later tools (Docker, for example) expect systemd. Edit the WSL config:

```bash
sudo tee /etc/wsl.conf > /dev/null <<'CONF'
[boot]
systemd=true
CONF
```

Then, from PowerShell, run `wsl --shutdown` and reopen Ubuntu.

## 5. Work in the Linux filesystem

Keep projects under `~` (for example `/home/<you>/`), not under `/mnt/c/`. The Linux filesystem is much faster for development tools and Git operations.

Access Windows files from Linux at `/mnt/c/Users/<you>/`. Access WSL files from Windows Explorer by typing `\\wsl$\Ubuntu` in the address bar.

## 6. Verify

```bash
bash scripts/check-env.sh
```

## Troubleshooting

| Symptom | Fix |
|---------|-----|
| `WSL 2 requires an update to its kernel component` | Run `wsl --update` in PowerShell |
| Virtualization error on install | Enable virtualization (Intel VT-x / AMD-V) in BIOS |
| Slow file access | Move the project out of `/mnt/c/` into `~` |
| Clock drift after sleep | Run `sudo hwclock -s` |
