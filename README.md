## Linux Learning

[![ShellCheck](https://github.com/raghul1822/Linux_Learning_Tutorial_Notes/actions/workflows/shellcheck.yml/badge.svg)](https://github.com/raghul1822/Linux_Learning_Tutorial_Notes/actions/workflows/shellcheck.yml)
[![Tests](https://github.com/raghul1822/Linux_Learning_Tutorial_Notes/actions/workflows/tests.yml/badge.svg)](https://github.com/raghul1822/Linux_Learning_Tutorial_Notes/actions/workflows/tests.yml)
![License](https://img.shields.io/badge/license-MIT-blue.svg)
![Platform](https://img.shields.io/badge/platform-WSL2%20%7C%20Ubuntu-E95420)

A structured, hands-on course that takes you from first commands to confident Linux use, built on **Windows Subsystem for Linux 2 (WSL2) with Ubuntu**. Each module pairs concepts with exercises and checkpoints, and the capstone is a tested Bash tool, so the repository works as both a study guide and a portfolio of working code.

Linux is the default environment for AI engineering. Model servers, Docker containers, GPU machines, and cloud instances all run on it. This course is the first stage of a longer AI Engineer track:

`Linux → Bash → Networking → SSH → Git → Docker → FastAPI → Cloud → GPU & Deployment`

### Linux and DevOps

<p>
  <img src="https://skillicons.dev/icons?i=linux,ubuntu,bash,github,githubactions,docker,windows" alt="Linux and DevOps" />
</p>

### Contents

- [Curriculum](#curriculum)
- [Getting started](#getting-started)
- [Running the checks](#running-the-checks)
- [Repository structure](#repository-structure)
- [Learning resources](#learning-resources)
- [Contributing](#contributing)
- [License](#license)

## Curriculum

| Module | Topic | Key skills |
|--------|-------|------------|
| [01 — Foundations & Setup](modules/01-foundations-setup/README.md) | WSL2, Linux architecture, filesystem hierarchy, package management | Installing WSL, navigating `/`, using `apt` |
| [02 — Shell & File Operations](modules/02-shell-file-operations/README.md) | Paths, file operations, globbing, redirection, pipes | `find`, `grep`, `cp`, `mv`, `|`, `>` |
| [03 — Processes, Storage & Text](modules/03-processes-storage-text/README.md) | Process control, disk usage, text processing | `ps`, `kill`, `df`, `du`, `sed`, `awk`, `sort`, `uniq` |
| [04 — Networking, Permissions & Scripting](modules/04-networking-permissions-scripting/README.md) | File permissions, SSH, network inspection, cron, Bash scripting | `chmod`, `ssh-keygen`, `ss`, `curl`, `crontab`, functions, `trap` |
| [Capstone — Log Analyzer](projects/log-analyzer/README.md) | A command-line tool that summarises web access logs | Argument parsing, `awk` aggregation, error handling, testing |

Progress is tracked in [docs/PROGRESS.md](docs/PROGRESS.md). The full plan, including learning outcomes for each part, is in [docs/SYLLABUS.md](docs/SYLLABUS.md).

## Getting started

### Prerequisites

- Windows 10 (version 2004 or later) or Windows 11
- WSL2 with an Ubuntu distribution. The [setup guide](docs/WSL-SETUP.md) covers installation.
- Git

### Installation

Open your Ubuntu terminal and run:

```bash
git clone https://github.com/raghul1822/Linux_Learning_Tutorial_Notes.git
cd Linux_Learning_Tutorial_Notes

# Verify your environment
bash scripts/check-env.sh

# Install baseline tools (requires sudo)
bash scripts/bootstrap-wsl.sh
```

The scripts are run with `bash` directly, so they work even if the executable bit was not preserved when cloning.

## Running the checks

The project uses [ShellCheck](https://www.shellcheck.net/) for static analysis and [Bats](https://github.com/bats-core/bats-core) for automated tests.

```bash
sudo apt install -y shellcheck bats

shellcheck scripts/*.sh projects/log-analyzer/*.sh
bats tests/
```

Both checks run automatically in GitHub Actions on every push and pull request.

## Repository structure

```text
Linux_Learning_Tutorial_Notes/
├── .github/
│   ├── ISSUE_TEMPLATE/          Bug report and feature request templates
│   ├── workflows/               ShellCheck and test pipelines
│   ├── dependabot.yml           Automated updates for workflow actions
│   └── PULL_REQUEST_TEMPLATE.md
├── docs/                        Syllabus, WSL setup, cheatsheet, progress, interview prep
├── modules/                     Four course modules, each with exercises and checkpoints
├── projects/
│   └── log-analyzer/            Capstone: Bash log analysis tool and sample data
├── scripts/                     Environment check and WSL bootstrap
├── tests/                       Bats test suites
├── CONTRIBUTING.md
├── LICENSE
└── README.md
```

## Learning resources

| Resource | Use it for |
|----------|-----------|
| [The Linux Command Line](https://linuxcommand.org/tlcl.php) (William Shotts, free) | Core concepts and command-line fundamentals |
| [Linux Journey](https://linuxjourney.com/) | Interactive lessons |
| [OverTheWire: Bandit](https://overthewire.org/wargames/bandit/) | Hands-on shell challenges |
| [Explainshell](https://explainshell.com/) | Breaking down unfamiliar commands |
| [GNU Bash Manual](https://www.gnu.org/software/bash/manual/) | Scripting reference |
| [Ubuntu Documentation](https://documentation.ubuntu.com/) | Official Ubuntu guides |

Man pages are also available for every command: `man <command>` or `<command> --help`.

## Contributing

Contributions are welcome, including corrections, clearer explanations, and new exercises. Please read [CONTRIBUTING.md](CONTRIBUTING.md) first, then open a pull request from a feature branch. Commit messages follow [Conventional Commits](https://www.conventionalcommits.org/).

## License

This project is licensed under the [MIT License](LICENSE).

## Author

**Raghul A.**: aspiring AI Engineer

- GitHub: [@raghul1822](https://github.com/raghul1822)
- LinkedIn: [linkedin.com/in/raghul-ai](https://linkedin.com/in/raghul-ai)
