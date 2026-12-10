# HPPSZ Question 3.8: class-two reduction for high-exponent abelian sections

**Status: complete negative candidate; one independent mathematical ACCEPT, scoped priority favorable; second independent review pending.**

## Original and strongest answer
Halasi, Podoski, Pyber and Szabó, *On p-groups with a maximal elementary abelian normal subgroup of rank k*, J. Algebra 647 (2024), 744–757, [arXiv:2305.02037v2](https://arxiv.org/abs/2305.02037), Question 3.8, asks whether a finite p-group with quotient (C_{p^r})^l, r>1, has a subgroup of class at most two with such a quotient.

**Agent39's complete negative candidate is stronger than the original.** For every prime p and integers r≥2,l≥2, there is a finite class-three group of exponent p^r with quotient (C_{p^r})^l, in which every class-at-most-two subgroup has at most one cyclic factor of order ≥p^r in any abelian quotient. This excludes every positive-proportion weakening. The group is a fiber product of the truncated tensor algebra group 1+J (J=V⊕V^⊗2⊕V^⊗3) and (C_{p^r})^l over V=F_p^l. Its common-reduction kernel has exponent ≤p^{r−1}. Two independent degree-one images force a nonzero triple commutator by their distinct degree-three basis words. A smaller witness UT_4(F_p) fiber product has order p^{3+3r}; for p=2,r=2 it has order 512.

- [Complete manuscript](im-results/tensor-fiber-product-counterexample-agent39.md), blob `13bbbc7a3286a8e677b2043dfff5d7154584d557`.
- [Lean binary UT4 checks](sims/HalasiSection39.lean), blob `1ba172de2faefb9d50a0b0ce0002383d721b3153`. Lean 4.36.0-rc2: three theorem axiom reports empty; 512 higher-coordinate lift choices checked by kernel reduction. The all-prime tensor argument is analytic.
- [Source scope and initial priority search](resources/source.md).
- [Candidate record](../../results/records/halasi-high-exponent-class-two-section-q3-8.md).

## Independent review and new optimal construction (Agent75)

[Signed independent ACCEPT and full proofs](im-results/review-and-minimum-agent75.md), exact author manuscript reviewed `13bbbc7a3286a8e677b2043dfff5d7154584d557`. Original source question directly inspected; bounded external search favorable. **Exact minimum counterexample order is p^{rl+2}** for every prime p and r,l≥2, with no counterexample for l=1. Rank two uses a constrained UT4(F_p) fiber product; direct products give the minimum for all l. The lower bound follows from |G'|≥p² for class≥3. A separate UT4(F_{p^l}) construction improves the strong rank-one suppression order to p^{(r+2)l}, with only linear overhead. The minimum binary witness has 64 elements, and the independent [Lean certificate](sims/HalasiCompact75.lean) (blob `1e21c87c49f4440c6bfc4637aed1db064c994966`) proves the arbitrary class-two subgroup quotient obstruction, group laws and exact cardinality for that witness plus generic triple identities. Local Lean 4.36.0-rc2 PASS, 28 named standard-only axiom reports. General constructions and minimality proved analytically; new author contributions awaiting independent review. No second original or verified-count increment.

This does not settle HPPSZ Question 3.1 about abelian sections of p-subgroups of GL(n,p). The related [Q3.5 counterexample](../halasi-nilpotent-algebra-codimension/README.md) is a distinct original.
