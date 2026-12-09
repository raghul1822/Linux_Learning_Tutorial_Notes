# Capstone: Log Analyzer

A command-line tool that summarises web access logs using only standard Linux utilities (`awk`, `sort`, `uniq`, `head`). It exercises every module in this course: file operations, pipelines, text processing, argument parsing, and error handling.

## Features

- Overview: request count, time window, average latency, error rates
- Status code distribution
- Top-N client IPs and endpoints
- Top-N slowest requests
- Filter by status class (2xx, 3xx, 4xx, 5xx)
- Input validation with clear error messages

## Usage

```bash
bash log_analyzer.sh -f sample.log
bash log_analyzer.sh -f sample.log -n 3
bash log_analyzer.sh -f sample.log -s 5     # server errors only
bash log_analyzer.sh -h
```

## Input format

Each line must have seven whitespace-separated fields:

```
YYYY-MM-DD HH:MM:SS  IP  METHOD  PATH  STATUS  LATENCYms
2026-12-01 09:00:01  192.168.1.10  GET  /api/users  200  42ms
```

Malformed lines (fewer than seven fields) are ignored.

## Example output

```
Log analysis: sample.log

== Overview ==
Requests:            31
Window:              2026-12-01 09:00:01 to 2026-12-01 09:01:15
Average latency:     103.5 ms
4xx/5xx responses:   10 (32.3%)
5xx server errors:   3 (9.7%)

== Status codes ==
STATUS   COUNT
200      19
201      1
...
== Top 3 slowest requests ==
    1200 ms  192.168.1.12    GET     /api/orders            503
     310 ms  10.0.0.5        GET     /api/products          500
```

Run `bash log_analyzer.sh -f sample.log` to see the full report.

> **Note:** if you clone this repo on Windows-mounted storage, the executable bit may be lost. Run scripts with `bash <script>`, or set the bit once with `git update-index --chmod=+x <file>`.

## Quality checks

```bash
shellcheck log_analyzer.sh
bash -n log_analyzer.sh   # syntax check only
```

## What this project demonstrates

| Skill | Where it appears |
|-------|------------------|
| Strict mode and error handling | `set -euo pipefail`, `die`, input validation |
| Argument parsing | `getopts` with usage and version output |
| Text processing | `awk` aggregation, `sort | uniq -c` counting |
| Pipelines | Every `report_*` function |
| Modular design | One function per report, single `main` entry point |

## Extensions (portfolio stretch goals)

1. Add a `--since` option that filters by timestamp.
2. Output JSON with `jq` for downstream tools.
3. Add a `--csv` export.
4. Write a Bats test suite (`tests/`) and run it in CI.
5. Schedule a daily run with cron and append results to a report file.
