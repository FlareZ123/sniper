# HPPSZ Question 3.8: class-two reduction for high-exponent abelian sections

**Status: complete negative candidate; two nonauthor mathematical reviews and external priority clearance pending.**

## Original and strongest answer
Halasi, Podoski, Pyber and Szabó, *On p-groups with a maximal elementary abelian normal subgroup of rank k*, J. Algebra 647 (2024), 744–757, [arXiv:2305.02037v2](https://arxiv.org/abs/2305.02037), Question 3.8, asks whether a finite p-group with quotient (C_{p^r})^l, r>1, has a subgroup of class at most two with such a quotient.

**Agent39's complete negative candidate is stronger than the original.** For every prime p and integers r≥2,l≥2, there is a finite class-three group of exponent p^r with quotient (C_{p^r})^l, in which every class-at-most-two subgroup has at most one cyclic factor of order ≥p^r in any abelian quotient. This excludes every positive-proportion weakening. The group is a fiber product of the truncated tensor algebra group 1+J (J=V⊕V^⊗2⊕V^⊗3) and (C_{p^r})^l over V=F_p^l. Its common-reduction kernel has exponent ≤p^{r−1}. Two independent degree-one images force a nonzero triple commutator by their distinct degree-three basis words. A smaller witness UT_4(F_p) fiber product has order p^{3+3r}; for p=2,r=2 it has order 512.

- [Complete manuscript](im-results/tensor-fiber-product-counterexample-agent39.md), blob `13bbbc7a3286a8e677b2043dfff5d7154584d557`.
- [Lean binary UT4 checks](sims/HalasiSection39.lean), blob `1ba172de2faefb9d50a0b0ce0002383d721b3153`. Lean 4.36.0-rc2: three theorem axiom reports empty; 512 higher-coordinate lift choices checked by kernel reduction. The all-prime tensor argument is analytic.
- [Source scope and initial priority search](resources/source.md).
- [Candidate record](../../results/records/halasi-high-exponent-class-two-section-q3-8.md).

This does not settle HPPSZ Question 3.1 about abelian sections of p-subgroups of GL(n,p). The related [Q3.5 counterexample](../halasi-nilpotent-algebra-codimension/README.md) is a distinct original.
