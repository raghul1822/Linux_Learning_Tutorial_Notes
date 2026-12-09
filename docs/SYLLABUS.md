# Syllabus

This syllabus follows a four-part structure. Each part has clear learning outcomes, so you can check your understanding before moving on.

## Part 1: Foundations and setup (Module 01)

**Outcomes**
- Install and configure WSL2 with Ubuntu on Windows
- Explain what the kernel, shell, and distribution are, and how they relate
- Navigate the filesystem hierarchy (`/`, `/home`, `/etc`, `/var`, `/usr`, `/tmp`)
- Install, update, and remove software with `apt`

## Part 2: Shell and file operations (Module 02)

**Outcomes**
- Move through the filesystem with absolute and relative paths
- Create, copy, move, rename, and delete files and directories safely
- Use globbing and brace expansion to select many files at once
- Redirect input and output, and chain commands with pipes
- Search for files with `find` and for text with `grep`

## Part 3: Processes, storage, and text processing (Module 03)

**Outcomes**
- Inspect and control processes (`ps`, `top`, `kill`, background jobs)
- Check disk usage and filesystem layout (`df`, `du`, `lsblk`, `mount`)
- Transform text with `sed`, `awk`, `cut`, `sort`, `uniq`, `wc`, and `tr`
- Build pipelines that process large log files efficiently

## Part 4: Networking, permissions, cron, and scripting (Module 04)

**Outcomes**
- Read and set file permissions, ownership, and special bits
- Create SSH key pairs and connect to remote hosts without passwords
- Inspect network interfaces, ports, and connectivity (`ip`, `ss`, `curl`, `dig`)
- Schedule recurring jobs with cron
- Write Bash scripts with variables, conditionals, loops, functions, and error handling

## Capstone

Build a log-analyzer CLI that combines all four parts. See [projects/log-analyzer](../projects/log-analyzer/README.md).
