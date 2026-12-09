# 🐧 Linux Learning Tutorial Notes

\<p align="center">
&#x20; \<img src="[https://img.shields.io/badge/Linux-Learning-FCC624?style=for-the-badge&logo=linux&logoColor=black](https://img.shields.io/badge/Linux-Learning-FCC624?style=for-the-badge\&logo=linux\&logoColor=black)" />
&#x20; \<img src="[https://img.shields.io/badge/Ubuntu-WSL2-E95420?style=for-the-badge&logo=ubuntu&logoColor=white](https://img.shields.io/badge/Ubuntu-WSL2-E95420?style=for-the-badge\&logo=ubuntu\&logoColor=white)" />
&#x20; \<img src="[https://img.shields.io/badge/Bash-Scripting-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white](https://img.shields.io/badge/Bash-Scripting-4EAA25?style=for-the-badge\&logo=gnubash\&logoColor=white)" />
&#x20; \<img src="[https://img.shields.io/badge/AI-Engineering-8A2BE2?style=for-the-badge](https://img.shields.io/badge/AI-Engineering-8A2BE2?style=for-the-badge)" />
\</p>

\<p align="center">
&#x20; \<a href="[https://github.com/raghul1822/Linux_Learning_Tutorial_Notes/actions/workflows/shellcheck.yml](https://github.com/raghul1822/Linux_Learning_Tutorial_Notes/actions/workflows/shellcheck.yml)">
&#x20;   \<img src="[https://github.com/raghul1822/Linux_Learning_Tutorial_Notes/actions/workflows/shellcheck.yml/badge.svg](https://github.com/raghul1822/Linux_Learning_Tutorial_Notes/actions/workflows/shellcheck.yml/badge.svg)" alt="ShellCheck CI" />
&#x20; \</a>
&#x20; \<img src="[https://img.shields.io/badge/License-MIT-blue.svg](https://img.shields.io/badge/License-MIT-blue.svg)" alt="MIT License" />
&#x20; \<img src="[https://img.shields.io/badge/Platform-WSL2%20%7C%20Ubuntu-orange](https://img.shields.io/badge/Platform-WSL2%20%7C%20Ubuntu-orange)" alt="Platform" />
&#x20; \<img src="[https://img.shields.io/badge/Status-Learning%20in%20Progress-yellow](https://img.shields.io/badge/Status-Learning%20in%20Progress-yellow)" alt="Learning Status" />
\</p>

\<p align="center">
&#x20; \<b>A practical, hands-on Linux learning repository designed for aspiring AI Engineers.\</b>
&#x20; \<br />
&#x20; Learn Linux from the fundamentals to command-line operations, system administration, networking, permissions, and Bash scripting.
\</p>

---

## 📌 About This Repository

**Linux Learning Tutorial Notes** is a structured, hands-on learning project designed to build strong Linux fundamentals using **Windows Subsystem for Linux 2 (WSL2) with Ubuntu**.

This repository combines:

- 📚 Structured learning notes and explanations.
- 💻 Practical Linux commands and demonstrations.
- 🧪 Hands-on exercises and checkpoints.
- ⚙️ Bash scripting and automation.
- 🛠️ Real-world command-line projects.
- 🔍 ShellCheck linting and automated tests.
- 🚀 GitHub Actions for continuous integration.

The goal is not just to learn Linux commands, but to understand how Linux systems work and develop the skills needed to work confidently in real engineering environments.

### 🎯 Why Linux for AI Engineering?

Linux is a foundational technology across modern software and AI infrastructure.

It is widely used for:

- AI/ML model development and deployment.
- Docker containers and application environments.
- Cloud computing and virtual machines.
- GPU-based computing and model serving.
- Backend development and API deployment.
- Automation, scripting, and DevOps workflows.

**My long-term learning direction:**

`Linux → Bash → Networking → SSH → Git → Docker → FastAPI → Cloud → AI Deployment`

---

## 🗺️ Learning Roadmap

| No. | Module                              | Topics                                                                       | 
| --- | ----------------------------------- | ---------------------------------------------------------------------------- |
| 01  | Foundations & Setup                 | WSL2, Ubuntu, Linux architecture, filesystem hierarchy, package management   |
| 02  | Shell & File Operations             | Navigation, files, directories, globbing, redirection, pipes, `find`, `grep` |
| 03  | Processes, Storage & Text           | Process management, disk usage, storage, `sed`, `awk`, `sort`, `xargs`       | 
| 04  | Networking, Permissions & Scripting | Permissions, ownership, SSH, networking, `curl`, cron, Bash scripting        | 
| ⭐   | Capstone Project                    | Bash-based Log Analyzer CLI                                                  |

### 📖 Module Resources

- [Module 01 – Foundations & Setup](modules/01-foundations-setup/README.md)
- [Module 02 – Shell & File Operations](modules/02-shell-file-operations/README.md)
- [Module 03 – Processes, Storage & Text](modules/03-processes-storage-text/README.md)
- [Module 04 – Networking, Permissions & Scripting](modules/04-networking-permissions-scripting/README.md)
- [Capstone – Log Analyzer](projects/log-analyzer/README.md)

**Additional learning documents:**

- [Complete Syllabus](docs/SYLLABUS.md)
- [Learning Progress Tracker](docs/PROGRESS.md)
- [Linux Command Cheatsheet](docs/CHEATSHEET.md)
- [Interview Preparation](docs/INTERVIEW-PREP.md)
- [WSL2 Ubuntu Setup Guide](docs/WSL-SETUP.md)

---

## 💻 Technologies & Skills I'm Learning

### 🐧 Linux & Development

\<p>
&#x20; \<img src="[https://skillicons.dev/icons?i=linux,ubuntu,bash,python,git,github](https://skillicons.dev/icons?i=linux,ubuntu,bash,python,git,github)" />
\</p>

### 🛠️ Tools I Use

\<p>
&#x20; \<img src="[https://skillicons.dev/icons?i=vscode,docker,githubactions,windows](https://skillicons.dev/icons?i=vscode,docker,githubactions,windows)" />
\</p>

### ⚙️ Development Practices

- Linux command-line operations.
- Bash scripting and automation.
- Git and GitHub version control.
- ShellCheck code quality checks.
- Bats automated testing.
- GitHub Actions CI workflows.
- Documentation and project organization.

---

## 🚀 Getting Started

### 1. Prerequisites

Before starting, make sure you have:

- Windows 10/11.
- WSL2 enabled.
- Ubuntu installed through WSL.
- Git installed.
- Visual Studio Code (recommended).
- Basic computer and terminal knowledge.

### 2. Clone the Repository

Open your Ubuntu terminal or WSL terminal:

```bash
git clone https://github.com/raghul1822/Linux_Learning_Tutorial_Notes.git
```

Navigate into the project:

```bash
cd Linux_Learning_Tutorial_Notes
```

### 3. Check Your Linux Environment

```bash
bash scripts/check-env.sh
```

### 4. Install the Baseline Tools

```bash
bash scripts/bootstrap-wsl.sh
```

Follow the [WSL2 Setup Guide](docs/WSL-SETUP.md) if you have not configured Ubuntu yet.

---

## 🛠️ Practical Projects

### ⭐ Log Analyzer – Bash CLI Project

A command-line project designed to practice Linux text processing and Bash scripting.

**Project location:** `projects/log-analyzer/`

**Concepts covered:**

- Reading and processing log files.
- Searching and filtering text.
- Counting log entries.
- Using command-line pipelines.
- Writing reusable Bash functions.
- Handling script arguments and errors.
- Testing script behavior.

**Project files:**

- `log_analyzer.sh` – Main Bash application.
- `sample.log` – Sample input data.
- `README.md` – Project documentation.

[Explore the Log Analyzer Project](projects/log-analyzer/README.md)

---

## 🧪 Testing & Code Quality

This repository uses automated tools to improve script reliability and maintain code quality.

| Tool           | Purpose                               |
| -------------- | ------------------------------------- |
| ShellCheck     | Detect common Bash scripting issues   |
| Bats           | Run automated Bash tests              |
| GitHub Actions | Automate checks on repository changes |

### Run ShellCheck

```bash
shellcheck scripts/*.sh projects/log-analyzer/*.sh
```

### Run Automated Tests

```bash
bats tests/
```

### GitHub Actions

The repository includes automated workflows for:

- ShellCheck validation.
- Bash test execution.

Check the [GitHub Actions tab](https://github.com/raghul1822/Linux_Learning_Tutorial_Notes/actions) to view workflow results.

---

## 📂 Repository Structure

```text
Linux_Learning_Tutorial_Notes/
│
├── .github/
│   ├── ISSUE_TEMPLATE/
│   └── workflows/
│
├── docs/
│   ├── CHEATSHEET.md
│   ├── INTERVIEW-PREP.md
│   ├── PROGRESS.md
│   ├── SYLLABUS.md
│   └── WSL-SETUP.md
│
├── modules/
│   ├── 01-foundations-setup/
│   ├── 02-shell-file-operations/
│   ├── 03-processes-storage-text/
│   └── 04-networking-permissions-scripting/
│
├── projects/
│   └── log-analyzer/
│
├── scripts/
│   ├── bootstrap-wsl.sh
│   └── check-env.sh
│
├── tests/
│   ├── bootstrap.bats
│   ├── check_env.bats
│   └── log_analyzer.bats
│
├── .gitignore
├── CONTRIBUTING.md
├── LICENSE
└── README.md
```

---

## 📚 Learning Resources

A collection of free resources to support Linux learning:

| Resource                                                        | Description                             |
| --------------------------------------------------------------- | --------------------------------------- |
| [Linux Journey](https://linuxjourney.com/)                      | Interactive Linux fundamentals          |
| [The Linux Command Line](https://linuxcommand.org/tlcl.php)     | Free book by William Shotts             |
| [OverTheWire: Bandit](https://overthewire.org/wargames/bandit/) | Practical Linux command-line challenges |
| [Explainshell](https://explainshell.com/)                       | Understand Linux command syntax         |
| [Ubuntu Documentation](https://documentation.ubuntu.com/)       | Official Ubuntu documentation           |
| [GNU Bash Manual](https://www.gnu.org/software/bash/manual/)    | Official Bash reference                 |

---

## 📈 Learning Approach

My approach to learning Linux:

1. **Understand** – Learn the concepts and how Linux works.
2. **Practice** – Execute commands in Ubuntu.
3. **Experiment** – Explore command options and troubleshoot errors.
4. **Build** – Create scripts and practical projects.
5. **Test** – Validate scripts using ShellCheck and Bats.
6. **Document** – Maintain notes, examples, and progress.
7. **Improve** – Refactor and apply professional development practices.

---

## 🤝 Contributing

Suggestions, improvements, corrections, and additional learning exercises are welcome.

If you would like to contribute:

1. Fork this repository.
2. Create a new branch.
3. Make your changes.
4. Test your changes.
5. Submit a Pull Request.

Please read [CONTRIBUTING.md](CONTRIBUTING.md) before contributing.

---

## 📜 License

This project is licensed under the [MIT License](LICENSE).

---

## 👨‍💻 Author

**Raghul A.**

Aspiring AI Engineer | Python Developer

- GitHub: [@raghul1822](https://github.com/raghul1822)
- LinkedIn: [Connect with me](https://linkedin.com/in/raghul-ai)

---

\<p align="center">   \<b>Learn • Practice • Build • Improve\</b>   \<br />   Building strong Linux foundations for the journey towards AI Engineering. 🚀 \</p>
