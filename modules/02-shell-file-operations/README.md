# Module 02: Shell and file operations

## Learning objectives

- Navigate using absolute and relative paths
- Perform safe file operations
- Use globbing and brace expansion
- Redirect streams and build pipelines
- Locate files and text with `find` and `grep`

## Key concepts

**Paths.** An absolute path starts at `/` (`/home/you/notes.txt`). A relative path starts from your current directory (`../notes.txt`). `.` is the current directory; `..` is the parent.

**Globbing.** The shell expands patterns before running the command:
`*.log` matches every log file; `file[1-3].txt` matches three files; `{a,b}.md` expands to `a.md b.md`.

**Streams.** Every process has three streams:

| Stream | Number | Default |
|--------|--------|---------|
| stdin | 0 | Keyboard |
| stdout | 1 | Terminal |
| stderr | 2 | Terminal |

`>` overwrites, `>>` appends, `2>` redirects errors, and `2>&1` sends errors to the same place as normal output.

**Pipes.** `|` sends stdout of one command into stdin of the next.

## Commands to practise

```bash
mkdir -p ~/lab/{logs,reports,tmp}
cd ~/lab
touch logs/app{1..3}.log
ls logs/*.log
find ~/lab -name "*.log" -type f
grep -rn "ERROR" logs/ || echo "no matches"
ls /nonexistent 2> errors.txt
cat errors.txt
cat logs/*.log | sort | uniq -c | sort -rn | head
```

## Exercises

1. Create the directory tree `~/lab/projects/{src,docs,tests}` in one command.
2. Create 10 files named `report-01.txt` to `report-10.txt` using brace expansion.
3. Copy only the `.txt` files into a new folder without listing them by hand.
4. Use `find` to list files over 1 MB under `/usr` and send errors to `/dev/null`.
5. Build a pipeline that prints the five most common words in any text file.
6. Explain in one sentence the difference between `rm -r dir` and `rmdir dir`.

## Checkpoint

You can chain three commands with pipes, redirect errors separately from output, and locate files by name, size, and age without a reference.
