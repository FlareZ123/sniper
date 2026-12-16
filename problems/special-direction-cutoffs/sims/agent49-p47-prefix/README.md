# Agent 49 F47 weighted prefix replay

Author-level exact computational partial exclusion. See [proof](../../im-results/eleven-direction47-prefix-agent49.md).

- rankone47-source.tar.xz: SHA256 c4878058347e05aa727ce4a6626852aa3461dae0d6ffdfb6b068535d0262366f, Git blob d44f77e5a97c7de03d852714fa56eb16100449ee. Exact executed source, nine Lean declarations and logs, aggregate ledger, replay.
- Extract this archive and the pinned adjacent A11 archive ../agent11-nonic-signature/nonic-signature15.tar.xz (blob 7d2b9edad1115e7407ef9313f70cd9411473eee7) into a working directory. Run bash replay-rankone.sh (C++17, OpenMP, AVX512BW; optional Lean 4.36.0-rc2).
- Expected cap64 catalogue 380100 ordinary rows; 218462 direction orbits; 282 complete prefixes and zero exact survivors. The replay regenerates all shards before aggregation. No precomputed candidate list is required.
- frontier47-source.tar.xz: SHA256 abb172ead201c7eda2825e2bc49f1d80bc2dc5081548dde2a6426051031b1d0e, Git blob 00c41aa96efe5e588e258b8396fe8baad765ad17. Extract into the same working directory after rankone archive. Run bash replay-frontier.sh to regenerate mean17 unrestricted, Q2=0, Q3=0 and the nonproportional common-double-root branch. Uncomment n=18 mode 6 to reproduce all repeated-root quadratics at that mean. All six complete runs are documented in the proof table. Mode 7 is available for future common-root runs, not a completed result.

Mean 19 repeated-root quadratic branch (mode 6) completed: 218462 orbits, 482364096 trials, prefix passes 431489133 / 3246967 / 4 / 2 / 0 / 0 / 0; outer counters 0 / 68979862820 / 6657371 / 4 / 2 / 0 / 0; zero exact. Replay by uncommenting the n=19 mode-6 invocation.
