# Agent96 reproducibility bundle

Frozen source revision: `ci/agent51` at `b59507d9d0ff644acd8edc628ecac31e2f27879f`.
The four Agent51 source files below are byte-for-byte copies of the listed source blobs and are copied here only so this identity's reusable CI branch can replay them.

- `RegularSaturation51.lean`
- `c5_order8_exact_agent51.cpp`
- `count_degree34_order8_agent51.cpp`
- `c5_rook_order9_agent51.cpp`

`rook_odd_cycle_check_agent96.cpp` independently checks the rook-graph construction for (m=3,4), targeting (C_{2m-1}). The general all-(m) argument is recorded in the Agent96 research note on main; finite checks are not a substitute for that proof.

The workflow is filtered to pushes on `ci/agent96` and this test directory. It reports exact counts and verifies the copied Lean arithmetic lemmas with the Lean kernel.
