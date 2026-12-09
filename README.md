<<<<<<< HEAD
# Linux Learning for AI Engineers

[![ShellCheck](https://github.com/raghul1822/Linux_Learning_Tutorial_Notes/actions/workflows/shellcheck.yml/badge.svg)](https://github.com/raghul1822/Linux_Learning_Tutorial_Notes/actions/workflows/shellcheck.yml)
![License](https://img.shields.io/badge/license-MIT-blue.svg)

A structured, practical path from zero to confident Linux use, built on **Windows Subsystem for Linux (WSL2, Ubuntu)**. Every module ends with hands-on exercises and a capstone script, so the repository doubles as a portfolio of working code.

Linux is the default environment for AI engineering: model servers, Docker containers, GPU machines, and cloud VMs all run on it. This repo is the first module of a longer AI Engineer track (Linux → Bash → Networking → SSH → Git → Docker → FastAPI → Cloud → GPU/Linux → AI Deployment).

## Curriculum

| # | Module | Core topics | Status |
|---|--------|-------------|--------|
| 01 | [Foundations & Setup](modules/01-foundations-setup/README.md) | WSL2, Linux architecture, filesystem hierarchy, package management | 🟡 In progress |
| 02 | [Shell & File Operations](modules/02-shell-file-operations/README.md) | Navigation, file ops, globbing, redirection, pipes, `find`, `grep` | ⬜ Not started |
| 03 | [Processes, Storage & Text](modules/03-processes-storage-text/README.md) | Process management, disks, `sed`, `awk`, `sort`, `xargs` | ⬜ Not started |
| 04 | [Networking, Permissions, Scripting](modules/04-networking-permissions-scripting/README.md) | `chmod`/`chown`, SSH, `curl`, cron, Bash scripting | ⬜ Not started |
| ★ | [Capstone: Log Analyzer](projects/log-analyzer/README.md) | Production-style Bash CLI tool | ⬜ Not started |

Track full progress in [docs/PROGRESS.md](docs/PROGRESS.md). Detailed plan: [docs/SYLLABUS.md](docs/SYLLABUS.md).

## Quick start

```bash
# 1. Inside your WSL Ubuntu terminal
git clone https://github.com/raghul1822/Linux_Learning_Tutorial_Notes.git
cd Linux_Learning_Tutorial_Notes

# 2. Check your environment
bash scripts/check-env.sh

# 3. (Optional) install baseline tools
bash scripts/bootstrap-wsl.sh
```

Read [docs/WSL-SETUP.md](docs/WSL-SETUP.md) first if you have not installed WSL yet.

## Repository layout

```
linux-learning/
├── docs/                  Syllabus, WSL setup, cheatsheet, progress, interview prep
├── modules/               One folder per module: notes, exercises, checkpoints
├── projects/              Capstone and portfolio projects
├── scripts/               Utility scripts (environment check, bootstrap)
└── .github/workflows/     CI: ShellCheck linting on every push
```

## Conventions

- **Learn by doing.** Type every command yourself; do not copy-paste without reading the man page.
- **Write scripts defensively.** Use `set -euo pipefail` and quote variables. ShellCheck enforces this in CI.
- **Commit like a professional.** Use [Conventional Commits](https://www.conventionalcommits.org/), e.g. `feat(module-02): add grep exercises`.
- **Document what you build.** Each exercise answer goes in your module folder with a short explanation.

## Resources (free)

- [The Linux Command Line](https://linuxcommand.org/tlcl.php) by William Shotts (free PDF)
- [OverTheWire: Bandit](https://overthewire.org/wargames/bandit/): a game-based shell challenge
- [Explainshell](https://explainshell.com/): paste any command to see what each part does
- [Linux Journey](https://linuxjourney.com/): interactive lessons
- Man pages: `man <command>` and `<command> --help`

## Contributing

Pull requests are welcome for typos, clearer explanations, and additional exercises. See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

[MIT](LICENSE)
=======
# Linux_Learning_Tutorial_Notes
A hands-on Linux learning path for aspiring AI engineers: four structured modules on WSL2 Ubuntu, with exercises, a Bash capstone log analyzer, automated tests, and CI
>>>>>>> 76885c1ffb762ea67a9a23d5146cd2206edac3a8
