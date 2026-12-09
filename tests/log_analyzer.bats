#!/usr/bin/env bats
# Tests for projects/log-analyzer/log_analyzer.sh
# Run locally with: bats tests/

setup() {
  REPO_ROOT="$(cd "$BATS_TEST_DIRNAME/.." && pwd)"
  ANALYZER="$REPO_ROOT/projects/log-analyzer/log_analyzer.sh"
  SAMPLE="$REPO_ROOT/projects/log-analyzer/sample.log"
}

@test "help flag prints usage and exits 0" {
  run bash "$ANALYZER" -h
  [ "$status" -eq 0 ]
  [[ "$output" == *"Usage:"* ]]
}

@test "version flag prints version and exits 0" {
  run bash "$ANALYZER" -v
  [ "$status" -eq 0 ]
  [[ "$output" == *"1.0.0"* ]]
}

@test "counts all requests in the sample log" {
  run bash "$ANALYZER" -f "$SAMPLE"
  [ "$status" -eq 0 ]
  [[ "$output" =~ Requests:\ +31 ]]
}

@test "computes average latency correctly" {
  run bash "$ANALYZER" -f "$SAMPLE"
  [ "$status" -eq 0 ]
  [[ "$output" =~ Average\ latency:\ +103\.5\ ms ]]
}

@test "status class filter keeps only 5xx responses" {
  run bash "$ANALYZER" -f "$SAMPLE" -s 5
  [ "$status" -eq 0 ]
  [[ "$output" =~ Requests:\ +3 ]]
}

@test "top-N slowest lists the 1200 ms request first" {
  run bash "$ANALYZER" -f "$SAMPLE" -n 1
  [ "$status" -eq 0 ]
  [[ "$output" == *"1200 ms"* ]]
}

@test "missing -f option fails with a clear message" {
  run bash "$ANALYZER"
  [ "$status" -eq 1 ]
  [[ "$output" == *"missing required option"* ]]
}

@test "nonexistent file fails with a clear message" {
  run bash "$ANALYZER" -f does-not-exist.log
  [ "$status" -eq 1 ]
  [[ "$output" == *"file not found"* ]]
}

@test "non-positive -n is rejected" {
  run bash "$ANALYZER" -f "$SAMPLE" -n 0
  [ "$status" -eq 1 ]
  [[ "$output" == *"positive integer"* ]]
}

@test "invalid status class is rejected" {
  run bash "$ANALYZER" -f "$SAMPLE" -s 9
  [ "$status" -eq 1 ]
  [[ "$output" == *"status class must be"* ]]
}

@test "unknown option is rejected" {
  run bash "$ANALYZER" -z
  [ "$status" -eq 1 ]
  [[ "$output" == *"unknown option"* ]]
}
