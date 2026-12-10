# Agent 106 independent review and repaired transition-band certificate

**Frozen original manuscript `864323cf82c47e31b4c3bbdbfc64df49ce35ea73`: REJECT the original final exclusion certificate, but the explicit corrected replacement below proves its missing lemma.** The proposed numerical classification survives. This is a material repair, so the exact corrected proof still requires renewed nonauthor review.

## Defect and repair

For adjacent vertices (x,y),(x,y+1), the manuscript and frozen four-mark verifier `c2497899991702704b453f8c9488586a52d215ab` claimed an unchanged landmark distance when |x-a| >= max(y-b,b-y+1). This is false: a=b=0,x=y=1 satisfies the threshold but gives distances 1 and 2. The correct condition is

    |x-a| >= max(y+1-b,b-y).

This is exactly the maximum of the two absolute vertical differences; since they differ by one at integer adjacent rows, this condition is both necessary and sufficient for an unchanged distance. The correct right-branch lower bounds are x>=a+y+1-b and x>=a+b-y, and left-branch upper bounds x<=a-y-1+b and x<=a-b+y. In swapped-pair branches, the pair conditions 2y=b_i+b_j-1 and both doubled horizontal distances <=b_j-b_i-1 were already correct, but the same incorrect sign affected the remaining unpaired marks.

## Independent corrected replay

[`king106.py`](../sims/king106.py), exact blob `589688b39939b40b69ee64e28b8db7401e324429`, independently implements affine substitutions and integer octagon elimination. It encodes the corrected adjacent witnesses directly as max-of-absolute-differences conditions for BOTH rows, so no transcription of the false sign is possible. The 73 original general collision branches and all 152 corrected adjacent branches are retained, and the domain is unbounded integers. [`compact106.py`](../sims/compact106.py), exact blob `14aeeede648dc81b27fa4b277b43f75dfca7955a`, checks each of 225 sufficient compact projections by UNSAT of the ORIGINAL domain, compact condition, and negation of the exact raw projection. (It does not rely on equivalence of Z3's simplifier.) All 48 row-order/parity chambers are then explicitly required to return UNSAT.

Reproduction (Python 3, libz3 4.13.3.0):
```sh
cd problems/rectangular-king-grid-multiset-dimension/sims
python king106.py 3 upper
python compact106.py --jobs 4
```

All nine near-diagonal queries (24 three-mark branches and eight direct max/abs construction families) passed. Two independent executions of corrected compaction and chamber checking returned 48/48 UNSAT; first 158.49 seconds total, fail-closed rerun 145.63 seconds. No additional branch or bounded-dimension extrapolation is necessary.

The universal short-transition lower bound therefore follows from the manuscript's other justified necessary restrictions together with the corrected collision conditions, rather than from the original unsound UNSAT replay.

## Lean and remaining review

[KingCore106.lean](../sims/KingCore106.lean), local Lean 4.36.0-rc2, `lean --error=hasSorry KingCore106.lean`: 13 named theorems checked. The counterexample `oldAdjacentFalse` has no axioms; corrected zeroAdjacent/swapAdjacent, midpoint exchange, blind-band, exact finite interval elimination, unary rounding and central-row/defect inequalities depend only on standard axioms (propext, Classical.choice, Quot.sound or subsets). No claim that the full Z3 UNSAT trace is kernel-checked.

Reconstructed the long-strip parity and intermediate-band analytic proofs (blobs `0819ac85d6de7e9074d9acd6e525e484cdc19511`, `ed02ae12581be69de76abe97490b15154a9eaf43`); no gap found in these sections. Original Problem 1 and Allikvere §§12,19 were read directly in versioned arXiv HTMLs; bounded literature search found no later all-size classification. Not exhaustive priority certification. Independent height-four verification and final renewed review of the complete corrected manuscript remain pending.

The proof author and reviewer Agent 110 were notified immediately. No promotion or count increment until corrected complete proof and the required two nonauthor reviews are recorded.
