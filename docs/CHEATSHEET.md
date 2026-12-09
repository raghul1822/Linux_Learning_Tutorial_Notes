# Linux cheatsheet

A quick reference. Use `man <command>` for full details.

## Navigation

| Command | Purpose |
|---------|---------|
| `pwd` | Print current directory |
| `cd -` | Return to the previous directory |
| `ls -lah` | Long listing, hidden files, human-readable sizes |
| `tree -L 2` | Two-level directory tree (`sudo apt install tree`) |

## Files

| Command | Purpose |
|---------|---------|
| `cp -r src dst` | Copy directories recursively |
| `mv old new` | Move or rename |
| `rm -i file` | Remove with confirmation |
| `mkdir -p a/b/c` | Create nested directories |
| `touch file` | Create an empty file or update its timestamp |
| `ln -s target link` | Create a symbolic link |

## Viewing and searching

| Command | Purpose |
|---------|---------|
| `cat`, `less` | Print a file; page through a file |
| `head -n 20`, `tail -f` | First lines; follow a growing file |
| `grep -rn "pattern" .` | Recursive search with line numbers |
| `find . -name "*.log" -mtime -1` | Files modified in the last day |

## Processes

| Command | Purpose |
|---------|---------|
| `ps aux \| grep name` | Find a process |
| `top` or `htop` | Live process monitor |
| `kill -15 PID` | Ask a process to stop gracefully |
| `command &`, `jobs`, `fg` | Background and foreground jobs |

## Permissions

| Command | Purpose |
|---------|---------|
| `chmod 755 script.sh` | rwxr-xr-x |
| `chmod +x script.sh` | Make executable |
| `chown user:group file` | Change owner |

## Networking

| Command | Purpose |
|---------|---------|
| `ip a` | Show IP addresses |
| `ss -tulpn` | Listening ports and owning processes |
| `curl -I https://example.com` | HTTP headers only |
| `dig example.com` | DNS lookup |

## Text processing

| Command | Purpose |
|---------|---------|
| `sort \| uniq -c \| sort -rn` | Count and rank lines |
| `cut -d, -f2` | Extract a CSV column |
| `sed -i 's/old/new/g' file` | In-place substitution |
| `awk '{print $1}' file` | Print the first field |
| `xargs -I{} cmd {}` | Run a command per input item |

## Keyboard shortcuts

| Keys | Action |
|------|--------|
| `Ctrl+R` | Reverse search through history |
| `Ctrl+C` | Interrupt |
| `Ctrl+Z` | Suspend (resume with `fg`) |
| `Tab` | Autocomplete |
| `!!` | Repeat the last command |
