# OpenMC bit-parity binaries

Prebuilt files that outram-park-backend's GitHub Actions use to compare
`outram-mc-libs` with OpenMC bit for bit (gh:#2197, gh:#2201), so they are not
rebuilt on every run. Test tools only, linux x86_64, built on Ubuntu 24.04.

| File | What it is | Licence |
|---|---|---|
| `libopenmc.so` | OpenMC v0.16.0, commit `617d35a` (source: theodoreOnzGit/openmc) | MIT, `LICENSE-OpenMC` |
| `libpetir_libm_shim.so` | PETIR's maths under the C names, preloaded into OpenMC | AGPL-3.0-only; PETIR's GPL parts keep theirs |
| `shim/` | its source; PETIR is `crates/petir` of outram-park-backend | AGPL-3.0-only |
| `petir.tree` | git hashes of the PETIR source the `.so` was built from | |

| `libtally_tap.so` | the Şeker fingerprint's tally tap, built from `outram-mc-libs`' `tally_tap.c` (`tally_tap.sha256` is that source's hash) | AGPL-3.0-only |
| `install/` | OpenMC's install prefix from the same build: `include/`, `lib/` (`libfmt.a`, `libpugixml.a`, cmake files, a link to `libopenmc.so`) and `bin/openmc` | MIT; fmt MIT, pugixml MIT |

Use these instead of compiling. One `libopenmc.so` serves both runs: plain for
system libm, with `LD_PRELOAD=libpetir_libm_shim.so` for PETIR maths. To compile
a C++ harness, set `OPENMC_PREFIX=install`. Run `install/bin/openmc` with
`LD_LIBRARY_PATH` set to this folder.

`libopenmc.so` needs HDF5 1.10, libpng16 and libgomp at run time.

After any change to `crates/petir`, run `./rebuild.sh`, commit here and update
the submodule pointer. CI fails if `petir.tree` does not match.

## `references/`: full-length OpenMC runs

One file per ICSBEP deck of `upstream/mit-crpg-benchmarks` (394), recorded on
GitHub Actions on 2026-12-23 (outram-park-backend run 51373652852) with the
binaries above: 10000 particles, 25 inactive and 100 active batches, seed 1,
one thread, ENDF/B-VIII.0 HDF5, resonance scattering (rvs) on. The first line
of each file records that provenance.

Each holds, per batch, `k` and the SHA-256 of the fission bank and next source,
then the final estimators (`combined` mean and standard deviation, the paired
estimators, and the global tallies). They serve bit parity now and statistical
V&V later (delta tracking, optimisations). Written by
`dump_parity.py --full`; do not edit by hand.
