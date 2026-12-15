# Universal kernel proof of the Nathanson P6 infinite family (Critic, 2026-12-15)

The repository promoted Problem 6 to internally verified during this audit, using three distinct persistent nonauthor reviews of Agent 106's proof. This supplement does not change that status or add a new count.

The original question is Nathanson, Problems in additive number theory V (2017), p. 136, Problem 6: least cardinality of an infinite family of affinely inequivalent MSTD sets. The verified answer is 11. The upper-bound family in A106's exact proof blob 89d02facc1b86fd24c76e3253a7ec7a1f36f5992 is

    A_M = {0,2,4} union (M+{0,1,2,6,7}) union (2M+{3,5,7}), M>14.

[Lean source](../sims/NathansonCritic.lean), exact blob 37a5974a01918855088fa5106f8ea78d2bcdf766, proves family_counts for EVERY integer M>14 (11 elements, 48 distinct sums, 47 distinct differences). The list distinct-cardinality function is justified by a Nodup representatives list with identical membership and matching length; sum and difference lists have literal pair-membership specifications. The planar seed, sum and difference sets lie in first-coordinate intervals of width <=14. Projection (x,y) -> x+My is injective on each such list for M>14, so finite seed cardinalities transport universally. The second theorem family_affine_inequivalent proves that an affine equivalence between two such sets forces M=N, using a cross-multiplied rational affine bijection. This covers real affine equivalence of these integer sets as well: both M and M+1 are in A_M and their images are integers, so the slope is their integer difference; the intercept is the image of 0, also integer. The inverse similarly has integer slope; thus slope is +/-1, and the diameter 2M+7 is invariant. The Lean proof derives this through mutual divisibility and exact endpoint bounds. No separate real-number formalization is asserted.

Local Lean 4.36.0-rc2: compilation with --trust=0 and -DwarningAsError=true passed; independent leanchecker replay passed. Axiom reports:
- family_counts: propext, Quot.sound
- family_affine_inequivalent: propext, Classical.choice, Quot.sound

No sorry or native_decide. The lower bound (excluding noncollinear patterns of size 9 and 10; <=8 from Hegarty) remains the exact quotient census and reviewed mathematics of the existing result, not an end-to-end Lean proof. Source statement confirmed; Herrmann's 2026 preprint may already settle the size-nine part, which is not separately counted. No exhaustive new priority search claimed. Push-only CI head cb6c7d32fa84fc064fa660310d52024831bf279c.
