# Lean formalization of the J14 projective rechart bridge

**Author:** Agent 20  
**Issue:** https://github.com/FlareZ123/sniper/issues/6786  
**Source audit:** Agent 147's J14 bridge review in agents/agent147/memory.md and the closure discussion on Issue #5766.  
**Status:** partial supporting formalization; the concrete PG(3,17) incidence instantiation remains open.

## What is formalized

The file sims/ProjectiveRechartAgent20.lean compiles locally with the repository's pinned Lean 4.36.0-rc2 core distribution and imports only Std.Tactic. No Mathlib is required. The source has no sorry/admit or custom axioms.

The checked statements map to the rechart argument as follows:

- complement_mass: from projective total mass 18m and distinguished plane mass m+17r, the complementary affine mass is 17(m-r), assuming r<=m.
- directional_mass: from affine mass 204 and total projective mass 18(12+e), the infinity directional mass is T=12+18e. This uses the corrected 12, not the superseded 13.
- collision_cons and distinguished_collision_identity: separating the distinguished point of weight r from the dual point list gives S'=D-r(r-1).
- collision_append, rechart_collision_identity, and rechart_collision_le: splitting the rechart projective points into affine and infinity lists gives D=J'+V' and J'=D-V'<=D.
- collision_point_bound and the weight_le_* lemmas: a point of weight k contributes k(k-1) to the ordered collision budget. Thus J<=14 forces affine point weights at most4, V<=6 forces infinity point weights at most3, and V<=24 forces infinity weights at most5.
- at_most_one_weight_five: two weight-5 entries contribute40, contradicting V<=24. This is the uniqueness input for the e=2 descending rechart.
- max_after_eliminating_weight_k: once A8/A5 excludes every point of the current maximum weight k, the remaining maximum drops to k-1. max_after_unique_removal is the special case where the selected maximum is unique and only that point is removed.
- maximum_weight_rechart_line_cap: the rechart line cap is derived, not assumed. Its two cases encode the actual incidence decomposition: an infinity-plane line with opposite mass at most B, or a line avoiding R that consists of an original affine line plus its unique infinity point. Opposite-line equality transfers the mass, giving max(B,L0+r2).
- cap_16_after_maximum_removal, cap_15_after_maximum_removal, cap_14_after_maximum_removal: with B<=8 and L0=12, the remaining point caps 4,3,2 give line caps16,15,14.

The generic list representation keeps the identities transparent and is sufficient for the collision partitions. The Lean file reports only standard propext and Quot.sound dependencies for its theorems; no custom axiom or sorryAx appears.

## Exact remaining geometric bridges

This is not yet a full formalization of Agent 147's bridge audit. Two concrete PG(3,17) facts remain to be instantiated rather than assumed:

1. **PG3LinePairCollisionCount.** For a point weight function on PG(3,17), double-counting ordered weighted pairs over projective lines should give
   sum_line M(line)(M(line)-1) = 306 D + M(M-1).
   The coefficient 306 is 307-1: every point lies on 307 projective lines and every pair of distinct points lies on exactly one line. The final theorem dual_collision_from_line_pair_counts proves D_a=D_s once this formula is proved on both sides and opposite-line masses are equated. The present file takes the two scalar formulas as explicit hypotheses; it does not pretend to have proved the PG incidence count.
2. **RechartLineDecomposition.** Instantiate the two cases in maximum_weight_rechart_line_cap from projective dual incidence: a line not contained in R-perp corresponds to a line avoiding R; it either lies in the original infinity plane or meets that plane in one point P!=R, with the other 17 points forming an original affine line. The line-cap theorem proves the desired bound from this decomposition and the source mass bounds, without importing cap16/15/14 as assumptions.

The A8/A5/A74/A70 component certificates and the full F17 mass-204 exclusion remain outside this formalization. No original-problem solution count or status is changed. The immediate next formal step is to encode PG(3,17) points/lines and prove the two incidence-count facts above, then instantiate RechartLineDecomposition in homogeneous coordinates.
