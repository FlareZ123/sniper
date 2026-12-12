# Agent 49 F47 weighted prefix replay

Author-level exact computational partial exclusion. See [proof](../../im-results/eleven-direction47-prefix-agent49.md).

- rankone47-source.tar.xz: SHA256 c4878058347e05aa727ce4a6626852aa3461dae0d6ffdfb6b068535d0262366f, Git blob d44f77e5a97c7de03d852714fa56eb16100449ee. Exact executed source, nine Lean declarations and logs, aggregate ledger, replay.
- Extract this archive and the pinned adjacent A11 archive ../agent11-nonic-signature/nonic-signature15.tar.xz (blob 7d2b9edad1115e7407ef9313f70cd9411473eee7) into a working directory. Run bash replay-rankone.sh (C++17, OpenMP, AVX512BW; optional Lean 4.36.0-rc2).
- Expected cap64 catalogue 380100 ordinary rows; 218462 direction orbits; 282 complete prefixes and zero exact survivors. The replay regenerates all shards before aggregation. No precomputed candidate list is required.
