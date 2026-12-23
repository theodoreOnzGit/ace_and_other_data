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

`libopenmc.so` needs HDF5 1.10, libpng16 and libgomp at run time.

After any change to `crates/petir`, run `./rebuild.sh`, commit here and update
the submodule pointer. CI fails if `petir.tree` does not match.
