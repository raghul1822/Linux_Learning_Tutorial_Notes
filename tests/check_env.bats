#!/usr/bin/env bats
# Tests for scripts/check-env.sh

setup() {
  REPO_ROOT="$(cd "$BATS_TEST_DIRNAME/.." && pwd)"
  CHECK_ENV="$REPO_ROOT/scripts/check-env.sh"
}

@test "check-env prints a summary line" {
  run bash "$CHECK_ENV"
  [[ "$output" == *"Summary"* ]]
  [[ "$output" == *"Passed:"* ]]
}

@test "check-env detects the operating system" {
  run bash "$CHECK_ENV"
  [[ "$output" == *"Distribution:"* ]]
}

@test "check-env exits 0 when nothing fails" {
  run bash "$CHECK_ENV"
  [ "$status" -eq 0 ]
}
