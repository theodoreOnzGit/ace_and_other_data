#!/bin/sh
# Rebuild the PETIR maths shim and record which PETIR it was built from.
# Run from an outram-park-backend checkout with crates/petir committed.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/../../.." && pwd)
cd "$root"
git diff --quiet HEAD -- crates/petir || { echo "commit crates/petir first" >&2; exit 1; }
cargo build --release --manifest-path "$here/shim/Cargo.toml" --target-dir "$root/target/petir-shim"
cp "$root/target/petir-shim/release/libpetir_libm_shim.so" "$here/"
git rev-parse HEAD:crates/petir/src HEAD:crates/petir/Cargo.toml > "$here/petir.tree"
