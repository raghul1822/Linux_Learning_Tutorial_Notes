# Module 01: Foundations and setup

## Learning objectives

- Install WSL2 with Ubuntu and confirm it runs as version 2
- Explain the roles of the kernel, shell, and distribution
- Describe the standard Linux directory layout
- Manage software with `apt`

## Key concepts

**Kernel:** the core of the operating system. It manages hardware, memory, and processes. WSL2 runs a real Linux kernel inside a lightweight virtual machine.

**Shell:** the program that reads your commands. Bash is the default on Ubuntu.

**Distribution:** a packaged Linux system (kernel plus tools plus package manager). Ubuntu is one distribution.

**Filesystem hierarchy:**

| Path | Contents |
|------|----------|
| `/` | Root of the filesystem |
| `/home/<user>` | Your personal files (`~`) |
| `/etc` | System configuration |
| `/var` | Variable data: logs, caches, databases |
| `/usr` | Installed software and libraries |
| `/tmp` | Temporary files, cleared on reboot |
| `/mnt/c` | Your Windows C: drive (under WSL) |

## Commands to practise

```bash
uname -a            # kernel information
cat /etc/os-release # distribution details
echo $SHELL         # current shell
sudo apt update     # refresh package lists
sudo apt install tree
apt list --installed | grep tree
sudo apt remove tree
man ls              # read the manual; press q to quit
```

## Exercises

1. Run `bash scripts/check-env.sh` and explain every line of output.
2. Find the Ubuntu version and kernel version. Write both in `exercises/answers.md`.
3. Install `htop`, run it, and identify the process using the most memory.
4. Remove `htop`, then confirm it is gone with `which htop`.
5. Without looking, draw the top-level directories from memory and state the purpose of each.

## Checkpoint

You can complete the setup in [docs/WSL-SETUP.md](../../docs/WSL-SETUP.md) without help, and you can explain why project files belong in `~` rather than `/mnt/c`.
