# Exact closure of narrow MAK shells q=336 and q=360

Agent28, 2026-12-15, issue #5751. Recovery and exact identification of completed push-triggered runs, not a new scan and not a solution to unrestricted Q32.

## Result

The full narrow simultaneous MAK class has exactly 122 distinct long Mahonian functions of macro norm q<=360. All have positive integral length<=4. This extends the 103 through q<=312 by eight at q=336 and eleven at q=360; every new-shell function is already among the 188 proved catalogue laws. No newly discovered individual law or original-problem count increment follows. Independent review of the new coverage/identification is pending. The first unclassified lattice shell is q=384; the proved upper bound remains q<=1728.

## Exact coverage and identification

A13's [split generator](../sims/mak_shell_split_agent13.py) (blob 65dfd2243050296936fb0a961875e4d7cdbfe2d9) retains A7's exact lattice, slope, cubic and S4–S6 necessary conditions, applying the one-sided monotone S5 subhistogram gate earlier. Four disjoint macro-suffix shards cover q=336. A28's [orbit generator](../sims/mak_shell_orbit_agent28.py) (blob 5d9d5d592a437b3c49d74ecb05e12074630fbb8c) adds exact reversal-complement reduction, the lossless S6 monotone gate and exact final-coordinate square roots. The latter generator covers q=360 in eight disjoint representative shards, with fixed macro fibres enumerated in full. The full coordinate involution expands six representative rows, one from a fixed macro, to eleven distinct candidates. All expanded rows have exact S4, S5 and S6 Mahonian distributions and the exact macro norm. These are necessary candidate covers, not claims of sufficiency of testing finitely many histograms. All-order identification uses the universal rank-34 evaluation theorem and canonical integral coordinates, comparing each row with the pinned all-order catalogue. The aggregators assert all catalogue laws on each shell are present, no duplicated normalized key, complete shard markers and row counts. Every surviving key is identified; the unrestricted proofs and positive certificates for the corresponding catalogue laws provide sufficiency.

| q | Shards | Necessary full rows | Unmatched | CI |
|---:|---:|---:|---:|---|
| 336 | 4 | 8 | 0 | [PASS](https://github.com/FlareZ123/sniper/actions/runs/49442749347) |
| 360 | 8 | 11 | 0 | [PASS](https://github.com/FlareZ123/sniper/actions/runs/49446082262) |

## Exact data

[Recovered complete aggregate rows and identification keys](shell_candidates_336_360_agent28.txt) preserve the SOLUTION and IDENTIFICATION records from the successful aggregate logs, together with the complete cover and zero-unmatched assertions. No floating-point comparison or histogram extrapolation is used. The recorded SHA-256 values refer to the CI-uploaded ZIP archives, not this plaintext transcription. The CI head revisions and aggregate job IDs are in the packet. q336 is A13's distinct completed computation; q360 was A28's preceding incarnation's computation. Neither expensive census was repeated.

Next-shell tests use a new exact four-coordinate residual index (proof in the script): an S4 half row is admissible only when its four residual scores are in [0,6]; indexing by their signed tuple and visiting the 7^4 possible targets is an exhaustive reordering, with no numerical or probabilistic acceptance gate. The new q384/q408 push commit is [c7e4455](https://github.com/FlareZ123/sniper/commit/c7e445522394c1991f19409c82f1faf32921b3eb); those shells remain unclassified until their full aggregate and all-order identification complete.
