# Module 03: Processes, storage, and text processing

## Learning objectives

- Inspect and manage processes
- Measure disk and directory usage
- Transform text with `sed`, `awk`, and standard filters
- Build efficient pipelines for large text files

## Key concepts

**Processes.** Each running program has a PID. A process can run in the foreground, in the background (`&`), or be suspended (`Ctrl+Z`). Signals control processes: `SIGTERM` (15) asks for a clean exit; `SIGKILL` (9) forces termination and should be a last resort.

**Storage.** `df` reports free space per filesystem. `du` reports the size of directories. `lsblk` lists block devices.

**Text processing.** Small tools combined with pipes handle most data tasks:

| Tool | Use |
|------|-----|
| `sed` | Stream editing, substitution |
| `awk` | Field-based processing and simple reports |
| `cut` | Extract columns |
| `sort`, `uniq` | Order and deduplicate |
| `wc` | Count lines, words, bytes |
| `tr` | Translate or delete characters |
| `xargs` | Turn input into command arguments |

## Commands to practise

```bash
ps aux --sort=-%mem | head -n 5   # top memory consumers
sleep 300 &                       # start a background job
jobs
kill %1                           # stop job 1
df -h /
du -sh ~/* | sort -rh | head
sed -n '1,5p' file.txt            # print lines 1–5
awk -F, '{sum += $3} END {print sum}' data.csv
```

## Exercises

1. Start three `sleep` processes in the background, list them, and stop each by job number.
2. Find which directory under your home folder uses the most space.
3. Using `awk`, print the second and fourth columns of a CSV file with a header row removed.
4. Replace every IP address in a log file with `REDACTED` using `sed`, writing output to a new file.
5. Count how many distinct HTTP status codes appear in `projects/log-analyzer/sample.log`.

## Checkpoint

You can find and stop a runaway process, explain `SIGTERM` versus `SIGKILL`, and compute a per-column total from a CSV using only the command line.
