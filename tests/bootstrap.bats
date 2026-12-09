#!/usr/bin/env bats
# Static checks for scripts/bootstrap-wsl.sh (does not install anything)

setup() {
  REPO_ROOT="$(cd "$BATS_TEST_DIRNAME/.." && pwd)"
  BOOTSTRAP="$REPO_ROOT/scripts/bootstrap-wsl.sh"
}

@test "bootstrap script has valid bash syntax" {
  run bash -n "$BOOTSTRAP"
  [ "$status" -eq 0 ]
}

@test "bootstrap script refuses to run as root" {
  grep -q 'EUID -eq 0' "$BOOTSTRAP"
}
