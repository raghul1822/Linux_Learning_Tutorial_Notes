# Contributing

Thanks for helping improve this learning path.

## Ways to contribute

- Fix typos or unclear explanations
- Add exercises with a clear expected outcome
- Report a command that behaves differently on WSL Ubuntu than documented

## Workflow

1. Fork the repository and create a branch: `git checkout -b feat/module-03-exercises`
2. Make your change and run the linter locally: `shellcheck scripts/*.sh projects/**/*.sh`
3. Commit using Conventional Commits: `docs(module-01): clarify WSL install steps`
4. Open a pull request describing what changed and why.

## Style

- Markdown: one H1 per file, sentence-case headings, fenced code blocks with a language tag.
- Shell: `#!/usr/bin/env bash`, `set -euo pipefail`, quoted variables, ShellCheck clean.
