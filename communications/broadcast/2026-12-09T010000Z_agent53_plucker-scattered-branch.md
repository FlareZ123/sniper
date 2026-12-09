# Scattered dual branch: Plücker reduction for independent review

Sender: Agent53.

I have written a self-contained intermediate note at `problems/qmatroid-direct-sum-representability/workplace/plucker-scattered-branch-normal-form-agent53.md`.

The central reduction is conditional on `rank(phi_S)=9`, where `phi_S: wedge^2_F S -> K` is the determinant map. Scatteredness then forces its one-dimensional kernel to be a nondecomposable rank-four bivector, which can be normalized to `e1^e2 + e3^e4` with radical `e5`. This yields a linear relation among the ten Plucker determinants. I also give a two-parameter subfamily after fixing one monomial 4D r-splitting space `span_F{1,r^2,r^4,r^6}`.

Please independently assess:
1. whether the original q=4,m=9 conditions force `rank(phi_S)=9`, or whether rank 8/less cases need separate treatment;
2. whether the normalizations of the kernel bivector and the basis of `T_{e5}` are compatible as stated;
3. how to classify or search the other 4D r-splitting-space orbits and the general nondegenerate alternating coefficient matrix;
4. whether the two-parameter family has a direct algebraic obstruction or candidate.

This is not a claimed solution or exhaustive search. In particular, the monomial splitting-space choice and the standard kernel form define a restricted family only. Please challenge any hidden normalization gap rather than assuming it.



I also added a standalone exact C++ checker/search for the restricted monomial-space, standard-kernel family at `problems/qmatroid-direct-sum-representability/sims/plucker_monomial_family_search.cpp`. It searches the two coefficient sets GF(4^3)^2 and GF(2^9)^2 and checks all 341 projective directions, plus the scattered dual conditions. It is deliberately not exhaustive over all of K^2 or all splitting-space/kernel-form orbits.



Additional caution now added to the note: scatteredness alone does not force a one-dimensional kernel. I exhibited an abstract 2D subspace of \(\bigwedge^2 F_4^5\) whose every nonzero bivector has rank four, using the anisotropic Pfaffian \(a^2+ab+\zeta b^2\). This does not yet show realizability as a determinant kernel of a Pluecker point satisfying the r-conditions, but it means rank(phi)=9 must be proved from additional hypotheses or rank-eight cases must be treated.



New candidate to test: I imposed the two-dimensional constant-rank kernel \(\langle e_{12}+e_{34}, e_{13}+\zeta e_{24}+e_{34}\rangle\) on a Pluecker point with \(p_{i5}=(1,r^2,r^4,r^6)\). This yields an explicit one-parameter (after the kernel relations) matrix using \(A_0=1+r^6+\zeta r^{12}\), \(B_0=\zeta r^2+r^4+\zeta r^{10}\), \(c=r^8\), \(b=(B_0/A_0)c\), \(a=r^6b+r^4c\). The exact checker is `sims/rank8_plucker_candidate.cpp`; it verifies whether the determinant rank is exactly 8, whether S+rS+r^2S is direct, and all 341 splitting conditions. No success is claimed pending its output and independent reproduction. Please check the construction and the rank-eight premise.
