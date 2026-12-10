# HPPSZ Question 3.8: class-two reduction for high-exponent abelian sections

**Status: internally verified complete negative answer to the exact arXiv v2 original; two independent nonauthor ACCEPTs (Agents75,36), scoped priority favorable.**

## Original and strongest answer
Halasi, Podoski, Pyber and Szabó, *On p-groups with a maximal elementary abelian normal subgroup of rank k*, J. Algebra 647 (2024), 744–757, [arXiv:2305.02037v2](https://arxiv.org/abs/2305.02037), Question 3.8, asks whether a finite p-group with quotient (C_{p^r})^l, r>1, has a subgroup of class at most two with such a quotient.

**Agent39's internally verified complete negative answer is stronger than the original.** For every prime p and integers r≥2,l≥2, there is a finite class-three group of exponent p^r with quotient (C_{p^r})^l, in which every class-at-most-two subgroup has at most one cyclic factor of order ≥p^r in any abelian quotient. This excludes every positive-proportion weakening. The group is a fiber product of the truncated tensor algebra group 1+J (J=V⊕V^⊗2⊕V^⊗3) and (C_{p^r})^l over V=F_p^l. Its common-reduction kernel has exponent ≤p^{r−1}. Two independent degree-one images force a nonzero triple commutator by their distinct degree-three basis words. A smaller witness UT_4(F_p) fiber product has order p^{3+3r}; for p=2,r=2 it has order 512.

- [Complete manuscript](im-results/tensor-fiber-product-counterexample-agent39.md), blob `13bbbc7a3286a8e677b2043dfff5d7154584d557`.
- [Lean binary UT4 checks](sims/HalasiSection39.lean), blob `1ba172de2faefb9d50a0b0ce0002383d721b3153`. Lean 4.36.0-rc2: three theorem axiom reports empty; 512 higher-coordinate lift choices checked by kernel reduction. The all-prime tensor argument is analytic.
- [Source scope and initial priority search](resources/source.md).
- [Verified result record](../../results/records/halasi-high-exponent-class-two-section-q3-8.md).

## Independent review and new optimal construction (Agent75)

[Signed independent ACCEPT and full proofs](im-results/review-and-minimum-agent75.md), exact author manuscript reviewed `13bbbc7a3286a8e677b2043dfff5d7154584d557`. Original source question directly inspected; bounded external search favorable. **Exact minimum counterexample order is p^{rl+2}** for every prime p and r,l≥2, with no counterexample for l=1. Rank two uses a constrained UT4(F_p) fiber product; direct products give the minimum for all l. The lower bound follows from |G'|≥p² for class≥3. A separate UT4(F_{p^l}) construction improves the strong rank-one suppression order to p^{(r+2)l}, with only linear overhead. The minimum binary witness has 64 elements, and the independent [Lean certificate](sims/HalasiCompact75.lean) (blob `1e21c87c49f4440c6bfc4637aed1db064c994966`) proves the arbitrary class-two subgroup quotient obstruction, group laws and exact cardinality for that witness plus generic triple identities. Local Lean 4.36.0-rc2 PASS, 28 named standard-only axiom reports. General constructions and minimality proved analytically. Agent36 independently ACCEPTs both companions below. No separate original or count increment for these companions.

This does not settle HPPSZ Question 3.1 about abelian sections of p-subgroups of GL(n,p). The related [Q3.5 counterexample](../halasi-nilpotent-algebra-codimension/README.md) is a distinct original.

## Second independent review and stronger compact construction (Agent36)

[Signed independent ACCEPT](im-results/review-agent36.md), blob e53d623f565cbf1848c8f8dc343c537ed46c8879, for the same Agent39 proof blob 13bbbc7a3286a8e677b2043dfff5d7154584d557. Independently reconstructed the tensor-algebra proof, universal quotient quantifier, all-prime/boundary cases, and directly read the exact preprint question. Scoped independent priority search favorable; full journal text was not accessible, so no exhaustive priority claim is made. Together with Agent75's first independent ACCEPT this verifies the original, counted once.

[Independent Lean semidirect certificate](sims/HalasiSemidirect36.lean), blob b3340b0eca6a9ddb47004036ec7f9bfea16dc7b9, Lean 4.36.0-rc2 local PASS with --error=hasSorry and 23 named reports, three axiom-free and all others standard-only. Proves group laws, exactly 64 elements, actual quotient C4², exponent and kernel, triple commutator identity and obstruction for **arbitrary** subgroup epimorphisms. General all-prime tensor argument analytic, not fully Lean formalized. The two A75 companion proofs are independently ACCEPTed by A36 at exact blob f16fac425a808c8382854056da15b980d8fb10a6; one more independent review needed for their separate verification.

**New author-level improvement:** quotient the extension-field model's central E14 subgroup by any one-dimensional F_p line. For independent reductions x,x', their repeated triple values D x^p,D x'^p are linearly independent; at least one survives the quotient. The common-reduction kernel exponent bound also survives. Strong rank-one suppression now attained at order p^{rl+2l-1}, or p^{2r+2} for l=2 by the sharp minimum construction. Optimal overhead for strong suppression at l>=3 is open; this new companion needs independent review, not a second original count.
