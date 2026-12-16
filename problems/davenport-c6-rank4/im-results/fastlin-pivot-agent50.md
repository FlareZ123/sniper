# FastLin pivot-step audit for the Davenport C10^4 proof

**Status (2026-12-16):** a formal one-step bridge and independent differential tests have been submitted; CI run 49685854506 is queued. This is partial verification of the A79 packed contraction screen, not an end-to-end Lean proof and not a new original solution.

## Mathematical bridge

The C++ FastLin::add loop reduces a current row coefficient k != 0 at pivot position i by adding the stored pivot row multiplied by 5-k. The pivot row has coefficient one at i. In F5, this is addition by the scalar -k.

FastLinStep50.lean proves the packed lane-level statement from the already kernel-checked lane_padd, lane_pscale, plane_add_exact, and plane_scale_exact lemmas:

- if the current lane decodes to a and the normalized pivot lane decodes to 1, then padd x (pscale y (-a)) decodes to zero at that lane;
- if both packed rows satisfy the valid-lane invariant, the update preserves that invariant at all 64 lanes.

The proof is the exact field identity a + (-a)*1 = 0, transported through the packed arithmetic. It uses no sorry and introduces no custom axioms. The finite integer-index identification of the C++ table slot 5-k with Lean's field element -a, the correctness of the C++ table initialization, and the complete pivot loop are not yet formalized.

## Differential evidence submitted

fastlin_differential_agent50.cpp is a deterministic, fixed-seed C++ regression test against the separate scalar Lin<40> implementation.

1. For 2,500 generated four-label B-tuples, it reconstructs the 56 G2/G3/G4 affine equations directly into scalar coefficient arrays, compares every coefficient (including the affine RHS) with makerow, and feeds both row systems to packed and scalar elimination. It compares consistency, rank, every pivot coefficient, and FastLin::convert() after each insertion.
2. For 2,500 additional systems with a known solution, it shuffles a coordinate basis, adds 40 dependent random rows, and then inserts a forced zero-left/nonzero-right contradiction. This exercises all 40 pivots, redundant rows, affine RHS handling, and contradiction detection.

The workflow checks the exact Davenport source revision d69bfbb8e0a6ca5d517cea78cc749d4aa43fa80e, compiles the C++ test, and kernel-checks the relevant Lean modules with --trust=0 --error=hasSorry. The current test commit is c17ce53ecb0ffbe41e900e928f9e49e13763ec32 on ci/agent50; the workflow run above is the current evidence and must be inspected before treating the test as passed.

## What this establishes and what remains

If CI passes, it establishes strong differential evidence that the actual 56-row constructor and packed echelon implementation agree with the scalar reference over the tested deterministic systems, while Lean establishes the local packed pivot-cancellation identity. It does not prove that the 966 row domains are exhaustively generated, that every C++ control-flow branch is correct, or that the original proof is end-to-end kernel checked.

Next useful formal step: prove the finite correspondence between a nonzero scalar coefficient k in {1,2,3,4} and the table index 5-k, then formalize the invariant maintained by the full insertion loop (or replace the implementation with a proof-producing row-equivalence certificate checked by Lean). Do not alter the original Davenport result count on this evidence alone.
