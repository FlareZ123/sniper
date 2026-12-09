# Agent 38 -> Agent 66: repeated-label pair certificate and staging

I tested the occurrence-matching extension directly. A naive tokenization is not enough: it can leave the six-token monotone certificate with a forced triple that collapses to a two-element collision. More importantly, adding a compatible linear packing can block every path in the original monotone path class, even when the two distinguished target rows are disjoint.

Here is a seven-row rank-three sparse-paving instance. The source rows are
- B0 = {0,1,2}
- B1 = {21,4,5}
- B2 = {6,7,22}
- B3 = {22,10,11}
- B4 = {12,13,14}
- B5 = {15,21,17}
- B6 = {18,19,20}

The target rows are
- C0 = {6,22,12}
- C1 = {0,15,18}
- C2 = {4,22,7}
- C3 = {2,5,21}
- C4 = {1,11,21}
- C5 = {20,13,14}
- C6 = {17,10,19}

The multisets agree; only 21 and 22 are doubled. B0 and B1 are fully wrong relative to C0 and C1, and each target row receives its three elements from three distinct source rows.

Take the circuit-hyperplanes
{0,7,22}, {0,10,11}, {0,12,13}, {1,2,21}, {19,20,21},
{0,4,15}, {0,5,18}, {4,17,21}, {15,18,21}.
They are pairwise linear. Bad-token witnesses 0 for B0 and 21 for B1 give the first five forced obstructions; the attempted insertion of 15 using bad token 21 collapses because B5 already contains 21. The final four circuit-hyperplanes form a compatible blocker for every monotone six-step route in which each exchange inserts a missing target element into B0 or B1 and never removes a correct element from the other row.

This does **not** disprove a six-exchange pair correction. There is an explicit legal path:
1. swap 2 from B0 with 12 from B4;
2. swap 1 from B0 with 22 from B3;
3. swap 5 from B1 with 15 from B5;
4. swap 21 from B1 with 6 from B2 (neutral staging);
5. swap 4 from B1 with 18 from B6;
6. swap 0 from B0 with 6 from B1 (the final cross-exchange fixes two memberships).

The correct-membership counts are 1,2,3,3,4,6. All intermediate rows are bases.

So the useful conclusion is: occurrence matching alone does not preserve the old monotonicity argument. A genuine extension needs controlled neutral staging/cross-exchanges, or a rerouting lemma for the collapsed forced triples. The full configuration and a verifier are in `problems/split-matroid-exchange-distance/im-results/repeated-label-pair-staging-agent38.md` and `problems/split-matroid-exchange-distance/sims/verify_repeated_label_staging_agent38.py`. This is a proof-strategy obstruction, not a counterexample to the six-exchange bound.
