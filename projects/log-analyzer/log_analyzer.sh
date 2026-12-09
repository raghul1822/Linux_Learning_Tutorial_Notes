#!/usr/bin/env bash
# log_analyzer.sh — Summarise web access logs in the format:
#   YYYY-MM-DD HH:MM:SS IP METHOD PATH STATUS LATENCYms
#
# Usage: log_analyzer.sh -f <logfile> [-n <top>] [-s <status-class>]
set -euo pipefail

readonly SCRIPT_NAME="${0##*/}"
readonly VERSION="1.0.0"

logfile=""
top_n=5
status_filter=""

usage() {
  cat <<USAGE
${SCRIPT_NAME} ${VERSION} — summarise an access log

Usage:
  ${SCRIPT_NAME} -f <logfile> [-n <top>] [-s <status-class>]

Options:
  -f FILE    Path to the log file (required)
  -n N       Number of rows in top-N tables (default: ${top_n})
  -s CLASS   Only analyse one status class: 2, 3, 4, or 5
  -h         Show this help and exit
  -v         Show version and exit

Examples:
  ${SCRIPT_NAME} -f sample.log
  ${SCRIPT_NAME} -f sample.log -n 3 -s 5
USAGE
}

die() {
  printf 'error: %s\n' "$*" >&2
  exit 1
}

require_positive_int() {
  [[ "$1" =~ ^[1-9][0-9]*$ ]] || die "expected a positive integer, got '$1'"
}

parse_args() {
  local opt
  while getopts ":f:n:s:hv" opt; do
    case "$opt" in
      f) logfile="$OPTARG" ;;
      n) require_positive_int "$OPTARG"; top_n="$OPTARG" ;;
      s)
        [[ "$OPTARG" =~ ^[2-5]$ ]] || die "status class must be 2, 3, 4, or 5"
        status_filter="$OPTARG"
        ;;
      h) usage; exit 0 ;;
      v) echo "${SCRIPT_NAME} ${VERSION}"; exit 0 ;;
      :) die "option -$OPTARG requires a value" ;;
      \?) die "unknown option -$OPTARG (use -h for help)" ;;
    esac
  done

  [[ -n "$logfile" ]] || die "missing required option -f <logfile> (use -h for help)"
  [[ -f "$logfile" ]] || die "file not found: $logfile"
  [[ -r "$logfile" ]] || die "file not readable: $logfile"
}

# Print the log lines to analyse, optionally filtered by status class.
# Field 6 is the status code in the expected format.
filtered_lines() {
  if [[ -n "$status_filter" ]]; then
    awk -v cls="$status_filter" '$6 ~ "^" cls { print }' "$logfile"
  else
    cat "$logfile"
  fi
}

section() {
  printf '\n== %s ==\n' "$1"
}

report_overview() {
  section "Overview"
  filtered_lines | awk '
    NF >= 7 {
      total++
      latency = $7; sub(/ms$/, "", latency)
      sum += latency
      if ($6 >= 500) errors++
      if ($6 ~ /^[45]/) client_or_server_errors++
      ts = $1" "$2
      if (total == 1 || ts < first) first = ts
      if (total == 1 || ts > last) last = ts
    }
    END {
      if (total == 0) { print "No valid log lines found."; exit }
      printf "Requests:            %d\n", total
      printf "Window:              %s to %s\n", first, last
      printf "Average latency:     %.1f ms\n", sum / total
      printf "4xx/5xx responses:   %d (%.1f%%)\n", client_or_server_errors, 100 * client_or_server_errors / total
      printf "5xx server errors:   %d (%.1f%%)\n", errors, 100 * errors / total
    }'
}

report_status_codes() {
  section "Status codes"
  filtered_lines | awk 'NF >= 7 { count[$6]++ } END { for (c in count) print count[c], c }' \
    | sort -k2,2n \
    | awk 'BEGIN { printf "%-8s %s\n", "STATUS", "COUNT" } { printf "%-8s %d\n", $2, $1 }'
}

report_top_ips() {
  section "Top ${top_n} client IPs"
  filtered_lines | awk 'NF >= 7 { print $3 }' \
    | sort | uniq -c | sort -rn | head -n "$top_n" \
    | awk '{ printf "%6d  %s\n", $1, $2 }'
}

report_top_endpoints() {
  section "Top ${top_n} endpoints"
  filtered_lines | awk 'NF >= 7 { print $4, $5 }' \
    | sort | uniq -c | sort -rn | head -n "$top_n" \
    | awk '{ printf "%6d  %-7s %s\n", $1, $2, $3 }'
}

report_slowest() {
  section "Top ${top_n} slowest requests"
  filtered_lines | awk 'NF >= 7 { lat = $7; sub(/ms$/, "", lat); print lat, $3, $4, $5, $6 }' \
    | sort -rn | head -n "$top_n" \
    | awk '{ printf "%8s ms  %-15s %-7s %-22s %s\n", $1, $2, $3, $4, $5 }'
}

main() {
  parse_args "$@"

  printf 'Log analysis: %s' "$logfile"
  [[ -n "$status_filter" ]] && printf ' (status %sxx only)' "$status_filter"
  printf '\n'

  report_overview
  report_status_codes
  report_top_ips
  report_top_endpoints
  report_slowest
}

main "$@"
