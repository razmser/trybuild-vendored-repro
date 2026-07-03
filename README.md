# trybuild + vendored sources + external `CARGO_TARGET_DIR`

Minimal reproduction: trybuild tests fail (or silently bypass vendoring) in a
workspace that uses `cargo vendor` source replacement, whenever the target
directory lies outside the workspace.

## Layout

- `.cargo/config.toml` — replaces crates.io with the `vendor/` directory
- `vendor/` — output of `cargo vendor` (committed, so the repo is hermetic)
- `src/lib.rs` — one registry dependency (`itoa`), so the generated trybuild
  project has something to resolve against crates.io
- `tests/compile.rs` — a single trybuild `pass` test
- `justfile` — the reproduction recipes below (`just --list` to see them all)

## Reproduce

Run the recipes with [just](https://github.com/casey/just):

Works — default target dir, even with a cold cargo home:

```sh
just works
```

Fails — target dir outside the workspace, cold cargo home. This is the bug:

```sh
just fails
```

```
error: no matching package named `itoa` found
location searched: crates.io index
required by package `trybuild-vendored-repro-tests v0.0.0 (...)`
As a reminder, you're using offline mode (--offline) ...
```
