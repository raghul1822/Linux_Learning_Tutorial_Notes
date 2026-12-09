# Module 04: Networking, permissions, cron, and scripting

## Learning objectives

- Read and change permissions and ownership
- Configure SSH key authentication
- Inspect network interfaces, ports, and HTTP endpoints
- Schedule jobs with cron
- Write robust Bash scripts

## Key concepts

**Permissions.** Each file has an owner, a group, and three permission sets (read `r=4`, write `w=2`, execute `x=1`). `chmod 755` means `rwxr-xr-x`: full access for the owner, read and execute for everyone else.

**SSH.** Public-key authentication uses a key pair. Keep the private key (`~/.ssh/id_ed25519`) secret and share only the public key (`.pub`).

```bash
ssh-keygen -t ed25519 -C "you@example.com"
ssh-copy-id user@host
ssh user@host
```

**Networking.** `ip a` shows addresses; `ss -tulpn` shows listening ports; `curl -I` checks HTTP responses; `dig` resolves DNS names.

**Cron.** A crontab line has five time fields followed by a command:

```
# ┌ minute  ┌ hour  ┌ day-of-month  ┌ month  ┌ day-of-week
  0          2       *               *        *    /home/you/scripts/backup.sh
```

**Bash scripting.** Start every script with:

```bash
#!/usr/bin/env bash
set -euo pipefail
```

- `-e`: exit on the first error
- `-u`: treat unset variables as errors
- `-o pipefail`: a pipeline fails if any command in it fails

Also use `trap` to clean up temporary files, and quote every variable: `"$file"`.

## Commands to practise

```bash
chmod u+x script.sh        # add execute for owner
chmod 640 secrets.txt      # owner read/write, group read
umask                      # default permission mask
ss -tulpn | grep LISTEN
curl -sS -o /dev/null -w "%{http_code}\n" https://example.com
crontab -l
```

## Exercises

1. Create a script that prints its own name, the date, and the number of arguments it received.
2. Write a function `greet` that takes a name and prints a greeting. Call it three times in a loop.
3. Make a script that exits with a clear error if a required file does not exist.
4. Create an SSH key and log in to a server you control (or `localhost` with `ssh-keygen` and `authorized_keys`).
5. Schedule a cron job that appends the current date to `~/cron-test.log` every minute, then remove it.
6. Use `trap 'rm -f "$tmp"' EXIT` in a script that creates a temporary file.

## Checkpoint

You can predict the result of `chmod 750 file` without running it, write a script that passes ShellCheck, and explain each line of a crontab entry.
