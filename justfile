# Reproduce the trybuild + vendored-sources + external CARGO_TARGET_DIR bug.

default: help

# List recipes (default target).
help:
    @just --list

# WORKS — default target dir, cold cargo home. Should PASS.
[group('repro')]
works:
    #!/usr/bin/env bash
    set -euo pipefail
    home="$(mktemp -d)"
    trap 'rm -rf "$home"' EXIT
    echo '==> default CARGO_TARGET_DIR, cold CARGO_HOME   (expect: PASS)'
    CARGO_HOME="$home" cargo test

# FAILS — external target dir, cold cargo home. Should FAIL. (This is the bug.)
[group('repro')]
fails:
    #!/usr/bin/env bash
    set -euo pipefail
    home="$(mktemp -d)"; target="$(mktemp -d)"
    trap 'rm -rf "$home" "$target"' EXIT
    echo '==> external CARGO_TARGET_DIR, cold CARGO_HOME   (expect: FAIL)'
    CARGO_HOME="$home" CARGO_TARGET_DIR="$target" cargo test

# Remove the workspace target dir.
clean:
    cargo clean
