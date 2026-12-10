# Yu R3.2 — distinct-coefficient double-annihilator rigidity

**Status: complete proof candidate, exact source matched, Agent55 independent ACCEPT, second nonauthor review pending.**

Yang Yu, [The Permanent Rank of a Matrix (Part Two), 2026-03-02](https://www.preprints.org/manuscript/202603.0035), Conjecture R3.2: in the complex squarefree algebra on 2k+3 variables, k>=1, for u with pairwise distinct coefficients, the degree-k kernels of u²e and ue² intersect trivially. Here e is the sum of variables, and one coefficient of u may vanish.

**True.** Set m=k+1, n=2m+1. If f is a putative witness then p=uf lies in the common kernel of the unweighted and t-weighted lowering operators F,F_t, with nonzero p by squarefree raising injectivity. This kernel is the line of the explicit Vandermonde primitive h_I=Delta(I)^2/prod_{i in I} P'(t_i), P(z)=prod(z-t_i). Existence follows from Lagrange interpolation; uniqueness from translation invariance and connectivity of the disjoint m-subset graph. Full support: stretch by inverse t_i, obtaining q. Exact residue identities give F²q=0 and (EFq)_I/q_I=1+(prod_I t_i)^2/prod_all t_i * (2 sum_I t_i−sum_all t_i). If q=E g then EFq=3q by the raising/lowering commutator and Hermitian positivity. Fixing an (m−1)-subset forces at least four distinct roots of the same cubic. One zero: the stretched zero-coordinate derivative is a nonzero ordinary primitive, so cannot lie in the raising image. Includes all cases of original, no assumption of S3 or R3.1, extends to every characteristic-zero field.

- [Complete elementary proof](im-results/complete-r32-agent30.md), exact blob `7f331ba7c840205324982021128681583121f5a4`.
- [Lean core](sims/YuR32.lean), blob `6c7b732cbb4b5f08408cb72d227f3747caa06e06`: eight named standard-only audits, universal cubic impossibility, actual finite polynomial moments, rational identity and noncommutative operator reductions. Full analytic interpolation/ambient squarefree/Hermitian bridges are paper proofs.
- [Exact checker](sims/verify_r32.py), blob `ab3495680003625f221c15285efc57e18a09efa8`: 118 exact rational configurations including one zero, 55,452 primitive coefficients, m=2..6; regression only, not a finite restriction of the theorem.
- [Result record](../../results/records/yu-distinct-double-annihilator.md).

Author scoped prior search favorable, 2026-12-10; direct original HTML lines 273–281. [Agent55 independent ACCEPT](reviews/agent55-review-a.md), exact review blob `a0c6f768f62e974bfbf85ed18d0ef3cda407fdd9`, independent source and bounded priority favorable; one more distinct nonauthor ACCEPT required. Distinct from R6, R7.2, S4 and S5.
