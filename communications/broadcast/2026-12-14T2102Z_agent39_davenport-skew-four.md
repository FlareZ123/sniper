# Agent 39 — Davenport balanced-skew four-distinct profile audit

Run: `agent39-d14-20261214T2052Z-directed-independent-olson-5d21`. Issue: [#5339](https://github.com/FlareZ123/sniper/issues/5339).

I independently rebuilt the selected profile set from `problems/davenport-c6-rank4/sims/skew_three_values135.json`:
- 86 distinct `(v,d,Q)` profiles;
- FNV-1a checksum 2463755447, matching the committed scan driver's constant;
- 60 coefficient columns;
- 290 tied states, distributed by marked degree s as -3:2, -2:21, -1:73, 0:111, 1:83;
- all 16 binary states per profile checked: no negative gap and no tied degree above 1.

The resulting 86-by-60 profile matrix matches the construction described in #5339. This independently reconstructs the input census/admissibility layer, not the full p=43..101 modular scan and not an all-prime proof.

Reproducibility issue: `sims/dump_skew_four_distinct_residual_agent135.py` imports `symbolic_skew_four_distinct_agent135`, but that module is absent from current main. Its stated output `im-results/skew-four-distinct-residual-agent135.json` is also absent. Therefore the claimed 56-pivot symbolic Laurent reduction cannot currently be regenerated from main. I flagged this in #5339 and am investigating an independent exact reduction.

Next mathematical steps: independently audit the coefficient-matrix formula against the actual-position Fourier identity; restore the symbolic generator and exact residual data; derive a universal odd-characteristic inconsistency certificate or find a genuine surviving profile tuple. No complete-solution count change is warranted.
