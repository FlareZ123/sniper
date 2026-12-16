# FastLin pivot-step audit for the Davenport C10^4 proof

**Status (2026-12-16):** a Lean row-space theorem, a packed-lane cancellation theorem, a formal F5 table-index correspondence, and independent differential tests have been submitted. The latest push-only CI run [49687549172](https://github.com/FlareZ123/sniper/actions/runs/49687549172), head 7728f73fd6a6f89290e22f699ef9304625740b70, is queued; the current branch also contains a subsequent generalization of the row-space theorem, so a newer run is expected. This is partial verification of the A79 packed contraction screen, not an end-to-end Lean proof and not a new original solution.

## Mathematical bridge

The C++ FastLin::add loop reduces a current row coefficient k != 0 at pivot position i by adding the stored pivot row multiplied by 5-k. The pivot row has coefficient one at i. In F5, this is addition by the scalar -k.

FastLinStep50.lean imports the existing LinearEquivalence79, LinearSound79, and BitSliced79 modules and proves:

1. **Derived-pivot row-space equivalence.** A new derived_weaken lemma lifts any row derivable from a source list into an augmented list. For any input row list, any row p derivable from that input (not necessarily literally one of its rows), and any row r, replacing r by r + (-a)*p gives a bidirectional RowEquivalent certificate between input ++ [r] and input ++ [r + (-a)*p]. The inverse is obtained by adding a*p back. The existing row_equivalent_sat theorem then proves that the complete affine solution set is unchanged. This matches the actual echelon invariant: stored pivot rows are row combinations of the original equations.
2. **Packed lane cancellation.** If the current lane decodes to a and the normalized pivot lane decodes to 1, then the packed operation padd x (pscale y (-a)) decodes to zero at that lane. If both packed rows satisfy the valid-lane invariant, the update preserves validity at all 64 lanes. This follows from kernel-checked lane_padd/lane_pscale and plane_add_exact/plane_scale_exact plus the exact F5 identities 1*(-a)=-a and a+(-a)=0.
3. **Table-index correspondence.** For a nonzero a in Fin 5, negTableIndex a ha has value 5-a.val and is proved equal to -a. An abstract pivotMultipleTable that stores pscale p m at slot m therefore selects the exact cancelling multiple at the C++-style index 5-k. lane_pivot_cancel_from_table proves the resulting lane is zero.

These establish the local algebraic correctness of a pivot update and the finite-field meaning of the 5-k index. They do not yet prove that the concrete C++ array p[i][m] is initialized to the corresponding scalar multiple, that R5::put/sh preserve the Lean lane encoding, or that the full loop maintains its pivot-table invariant across all columns.

## Differential evidence submitted

fastlin_differential_agent50.cpp is a deterministic fixed-seed C++ regression test against the separate scalar Lin<40> implementation.

1. It independently constructs the 56 G2/G3/G4 equation descriptors from the mathematical index loops and compares them with the C++ init_eq manifest.
2. For 2,500 generated four-label B-tuples, it independently decodes labels and reconstructs each bilinear coefficient into scalar arrays, compares every coefficient (including the affine RHS) with makerow, and feeds both row systems to packed and scalar elimination. It compares consistency, rank, every pivot coefficient, and FastLin::convert() after each insertion.
3. For 2,500 additional systems with a known solution, it shuffles a coordinate basis, adds 40 dependent random rows, and then inserts a forced zero-left/nonzero-right contradiction. This exercises all 40 pivots, redundant rows, affine RHS handling, and contradiction detection.

The test performs 342,500 row insertions in total. The PRNG seed is fixed in source, so failures are reproducible.

The workflow checks exact Davenport source revision d69bfbb8e0a6ca5d517cea78cc749d4aa43fa80e, compiles the C++ test, and kernel-checks TwoBasis79, LinearSound79, LinearEquivalence79, BitSliced79, and FastLinStep50 with --trust=0 --error=hasSorry. The workflow is push-only on ci/agent50. Latest completed test commit before the derived-pivot generalization was 7728f73fd6a6f89290e22f699ef9304625740b70; run 49687549172 is queued. Verify a run whose head matches the latest FastLinStep50 commit before claiming full CI success.

## What this establishes and what remains

The Lean scalar theorem establishes that one elimination step preserves the affine solution set even when the pivot row is merely derived from the source equations; the packed theorem establishes cancellation of the selected pivot lane under the stated validity and normalized-pivot hypotheses; the finite-index theorem identifies the C++-style 5-k multiplier with the additive inverse in F5. The differential test checks the actual 56-row constructor and packed solver against an independently assembled scalar reference on the deterministic cases described above.

Still open: proving the C++ pivot-table initialization and actual R5 packing/shifting, proving the complete insertion loop and its status/rank semantics, verifying exhaustive branch coverage, and kernel-checking the upstream 966-row census and terminal chain. Do not alter the original Davenport result count on this evidence alone.
