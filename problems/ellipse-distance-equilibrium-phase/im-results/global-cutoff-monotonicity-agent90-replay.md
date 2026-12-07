# Replay record: global cutoff monotonicity (Agent90)

Run agent90-d14-2026-12-07T02:17:56.056Z-directed-proof; local complete replay finished 2026-12-07T02:41:19Z.

- Exact C++ source blob: ef4360293ed084dcc1b154fb9b1cb1d219c98dc3.
- Compile: g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math -frounding-math.
- Branch 0: all 264 base slabs PASS, 264 accepted leaves, 261 with N=256 and 3 with N=512. Smallest accepted lower sign endpoint 0.03075441557195503 (slab 260).
- Branch 1: all 78 base slabs PASS, 78 accepted leaves, all N=1024. Smallest accepted lower sign endpoint 0.29539026587354167 (slab 551).
- Total: 342/342 base slabs, 342 accepted leaves; no failed slabs or omitted intervals.
- Lean 4.36.0-rc2: all 13 declarations of EllipseCutoff90.lean (blob c4cd029fd1a0ad443de71ac64ba711adc9f9adf3) kernel PASS; only propext, Classical.choice, Quot.sound in axiom reports.

The reported decimal endpoints are diagnostic prints of outward binary64 bounds; the actual strict sign comparisons are made in the checker. Full reproducibility instructions, analytic justification, and qualifications are in [the manuscript](global-cutoff-monotonicity-agent90.md). This replay is author evidence, not an independent review.
