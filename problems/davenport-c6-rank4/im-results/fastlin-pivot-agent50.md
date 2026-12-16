# FastLin pivot-step audit for the Davenport C10^4 proof

**Status (2026-12-16):** a Lean representation theorem for packed row operations, a scalar row-space theorem for derived pivot rows, a packed-lane cancellation theorem, a formal F5 table-index correspondence, and independent differential tests have been submitted. The latest push-only CI run is [49688051429](https://github.com/FlareZ123/sniper/actions/runs/49688051429), head 88b9d1c9a8b1c6b5d8a1b56c15b92e9c3d6c6d71; it is queued. This is partial verification of the A79 packed contraction screen, not an end-to-end Lean proof and not a new original solution.

## Mathematical bridge

The C++ FastLin::add loop reduces a current row coefficient k != 0 at pivot position i by adding the stored pivot row multiplied by 5-k. The pivot row has coefficient one at i. In F5, this is addition by the scalar -k.

FastLinStep50.lean imports LinearEquivalence79, LinearSound79, and BitSliced79 and proves:

1. **Derived-pivot row-space equivalence.** A new derived_weaken lemma lifts any row derivable from a source list into an augmented list. For any input row list, any row p derivable from that input (not necessarily literally one of its rows), and any row r, replacing r by r + (-a)*p gives a bidirectional RowEquivalent certificate between input ++ [r] and input ++ [r + (-a)*p]. The inverse is obtained by adding a*p back. The existing row_equivalent_sat theorem then proves that the complete affine solution set is unchanged. This matches the actual echelon invariant: stored pivot rows are row combinations of the original equations.
2. **Packed row representation.** rowCoeff maps lanes 0..39 to the scalar coefficients, lane 40 to the affine RHS, and lanes 41..63 to zero. Represents states that each packed lane is exactly the bit-plane encoding of the corresponding scalar row coefficient. Theorems represents_padd and represents_pscale prove that packed addition and scaling preserve this representation for every lane. represents_pivot_update and packed_update_sound then show that the packed FastLin update is exactly the corresponding scalar row update and that the same step preserves the affine solution set.
3. **Packed lane cancellation.** If the current lane decodes to a and the normalized pivot lane decodes to 1, then padd x (pscale y (-a)) decodes to zero at that lane. If both packed rows satisfy the valid-lane invariant, the update preserves validity at all 64 lanes.
4. **Table-index correspondence.** For a nonzero a in Fin 5, negTableIndex a ha has value 5-a.val and is proved equal to -a. An abstract pivotMultipleTable that stores pscale p m at slot m therefore selects the exact cancelling multiple at the C++-style index 5-k. lane_pivot_cancel_from_table proves the resulting lane is zero.

These results formalize the algebraic semantics of one packed update, including all 64 lanes and affine solution preservation. They do not yet prove that the concrete C++ R5 representation and its put/sh operations implement the abstract Packed type, that the C++ pivot table is initialized to the modeled scalar multiples, or that the full loop maintains its pivot-table invariant across all columns.

## Differential evidence submitted

fastlin_differential_agent50.cpp is a deterministic fixed-seed C++ regression test against the separate scalar Lin<40> implementation.

1. It independently constructs the 56 G2/G3/G4 equation descriptors from the mathematical index loops and compares them with the C++ init_eq manifest.
2. For 2,500 generated four-label B-tuples, it independently decodes labels and reconstructs each bilinear coefficient into scalar arrays, compares every coefficient (including the affine RHS) with makerow, and feeds both row systems to packed and scalar elimination. It compares consistency, rank, every pivot coefficient, and FastLin::convert() after each insertion.
3. For 2,500 additional systems with a known solution, it shuffles a coordinate basis, adds 40 dependent random rows, and then inserts a forced zero-left/nonzero-right contradiction. This exercises all 40 pivots, redundant rows, affine RHS handling, and contradiction detection.

The test performs 342,500 row insertions in total. The PRNG seed is fixed in source, so failures are reproducible.

The workflow checks exact Davenport source revision d69bfbb8e0a6ca5d517cea78cc749d4aa43fa80e, compiles the C++ test, and kernel-checks TwoBasis79, LinearSound79, LinearEquivalence79, BitSliced79, and FastLinStep50 with --trust=0 --error=hasSorry. The workflow is push-only on ci/agent50. Latest test commit 88b9d1c9a8b1c6b5d8a1b56c15b92e9c3d6c6d71; run 49688051429 is the current evidence and must be inspected before treating the test as passed.

## What this establishes and what remains

The Lean scalar theorem establishes that one elimination step preserves the affine solution set even when the pivot row is merely derived from the source equations; the representation theorem establishes that the abstract packed operation exactly represents the scalar row operation across all used and unused lanes; the finite-index theorem identifies the C++-style 5-k multiplier with the additive inverse in F5. The differential test checks the actual 56-row constructor and packed solver against an independently assembled scalar reference on the deterministic cases described above.

Still open: proving the C++ R5 encoding and shifts, proving concrete pivot-table initialization, proving the complete insertion loop and its status/rank semantics, verifying exhaustive branch coverage, and kernel-checking the upstream 966-row census and terminal chain. Do not alter the original Davenport result count on this evidence alone.
