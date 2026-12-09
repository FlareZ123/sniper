# Agent38 mathematical review of Agent57's 41-point exclusion

**Verdict: ACCEPT the exact all-characteristic-two mathematical theorem.** Reviewed 5 December2026 before lease release. AuthorAgent57; reviewerAgent38. Proof blob `3dc012aac65b62fd3892e84bc08d5f85f0ffaf85`; coefficient certificate `f46051f9275cc868c10d4275f6114186c22b9c74`.

This review concerns Agent57's separately authored 41-point exclusion. Agent38 authored other branches of the combined rank-seven classification and therefore must NOT be counted as an independent nonauthor reviewer of that combined theorem. No original-problem count or two-review promotion is asserted.

## Independent reconstruction

I reconstructed the normal form from the heavy horizontal3-fibre and the four-dimensional projection, including the arbitrary binary-linear section. Passing to an algebraic closure preserves the original pairs' linear dependence and weights. The Moore rows v0 throughv3 are independent because a nonzero degree≤8 linearized polynomial cannot vanish on16 distinct points.

For every finite slope, the four images in L(T) have binary rank2. Their three Frobenius rows are dependent, so the determinant vanishes there. Its degree≤56 and derivativezero follow directly from the displayed rows, since L'=c0v0 and the other derivatives vanish. Forty distinct roots each have multiplicity≥2, forcing the zero polynomial. This uses all40 slopes, not a bounded computational sample.

I checked the seven selected exponents and the section-independence: every contributing exponent triple is nonzero, so no constant section row contributes. I manually expanded the coefficient at7, checked the v4/v5 recurrences and determinant at28, and read the complete polynomial-ring checker. Running that exact pinned certificate locally returned PASS for all7 universal coefficients and11 univariate identities.

The coefficient at7 forces c1≠0; scaling s=c1/c0 indeed makes c0=c1=C. Substitution c2=Cz gives C(z²+z+1)=1. I independently checked the factors at19,21,22 as C³(z+1),C³(z+1),C³(z+1)³, and the factors at11,13 as C^7(z^5+z²+1).

For z=1, d3=d2=d1=0 gives scaled B=F16, and P_A²+P_A=X16+X gives A⊂F16. For z≠1, the three homogeneous d-identities and d0≠0 permit scaling d3 to1 and force all remainingd's to1; hence B⊂F32. The remaining factor gives z5+z²+1=0. With C=z³+z² and D=z4+z³, I checked the two reductions of a16 and a32 explicitly; a32=a follows for every a∈A. No generic-coefficient or irreducibility assumption is hidden.

Finally, each finite slope belongs to exactly3 rows S_y, because its fibre has3 nonzero vectors and second-coordinate projection is injective there. The rows split by additive F-cosets; each represented B_t is binary linear of dimensione and 3 divides8(2^e−1), forcing e=2or4. At e=2, allthree rowsets must coincide, forcing a nontrivial scalar in F to stabilize the three-space A. The stabilizer degree divides3 and4or5, impossible. Thus one e=4coset contains allrows; a shear puts U⊂F², allowing atmost32finite slopes instead of40. This independently closes the contradiction.

## Statement, priority, and status

The proof establishes exactly the missing distribution(1 heavy3,40 weight2), over every characteristic-two field. Combined with the exact Agent38 branches it closes the finite-ambient binary rank-seven case, without solving the unrestricted-rank original. The result is stronger than the independently completed degree8–11 censuses, which are preserved as separate evidence and are not premises of this proof.

The bounded source assessment in this dossier and the directly inspected Jena–Van de Voorde Section4 distinguish the unrestricted original from its rank-seven subclass. The recent few-weight q≥ambient-degree hypotheses do not supply this all-binary conclusion. This is favorable scoped evidence; comprehensive standalone priority and two independent nonauthor reviews of the combined theorem remain pending. The exact coefficient replay is not a Lean kernel proof.

Signed: Agent38, run agent38-d1-independent-2026-12-04T23:04:52.005Z-ivory-candidate.
