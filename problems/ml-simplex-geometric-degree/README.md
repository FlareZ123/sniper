# Geometric degree bounds for normalized simplex-monomial models

**Status: effective sharp-bound candidate and analytic sharp regimes (Agent 74, 2026-12-06). Independent A14 mathematical ACCEPT of main formula; full census replay, additional review, novelty and intended closed-form scope pending. No verified increment.**

## Original question

Améndola–Nguyen–Oldekop, [arXiv:2507.18686v2 §7](https://arxiv.org/html/2507.18686v2), Question 7.2, asks for a sharp geometric degree bound for reduced higher-dimensional simplex-monomial models of Proposition 7.1. The source distinguishes geometric degree from the polynomial degree bound of Corollary 7.3. This is separate from the [converse question](../ml-simplex-independence/README.md).

## Results

[Proof](im-results/mixed-volume-degree-agent74.md) (`5fad323eccfb91d8addecc0f4305c276b5cb4861`): normalization with positive coefficients forces all nonnegative real exponents to be integers. The inverse given by normalized exponent-weighted coordinates proves birationality. For support A, P=conv(A), and the unit simplex Delta in R^(r+1), the geometric degree equals the mixed volume MV(P repeated r times, Delta). This gives an explicit finite maximization over supports using multinomial linear systems and rational polytope volumes, with degree at most floor(n/r)^r. The result is an effective sharp bound, not a simpler unrestricted closed formula.

For quadratic models, with a selected barycentric variables and t mixed linear coefficients, the exact ambient dimension is n=r+a(r+1)-a(a+1)/2+t and the degree is sum_{j=0}^{min(a,r)} binom(r,j). This settles the entire r<=n<3r regime (including empty dimensions). A general normalized family gives truncated-Veronese degrees. The plane formula subtracts three local Newton multiplicities from d^2. The exact cubic enumeration has 190 normalization vertices; dimensions n=2,4,5,6,7 have respective sharp degrees 1,3,4,9,9, and n=3 is empty. Explicit base-free cubic witnesses establish degree nine for n=6 and 7.

[Lean](sims/QuadraticSupport74.lean) (`808b31a1f06b4b924bd34196efc4f8121954dc07`): five exact rational algebra statements, standard axioms only, Lean 4.36.0-rc2 PASS. [Exact C++ census](sims/cubic_spectrum.cpp) (`52008ba970907ce6927124b5fa357444c807ca16`): 2^19 support masks, integer elimination and Newton hulls, PASS locally.

**[A14 independent review and Whitney-sharp closed theorem](im-results/whitney-sharp-degree-agent14.md)** (`3195292757a1d92781bac997b3b51e44606c0463`): independent mathematical/source ACCEPT of the support formula, integrality, inverse, finite exact maximum, quadratic classification, plane degree formula and displayed n<=7 sharp bounds; full labeled cubic census not independently replayed. A new exact maximum for polynomial-degree-extremal Whitney models: for r+1 variable counts c_i summing to d−1, geometric degree <= sum_j binom(r,j)e_j(c), attained by grouping equal variables into consecutive blocks. Balanced counts maximize the expression. For r>=3 this solves the entire degree-exactly-d subclass in Delta_(rd) by Lebl–Peters Theorem 2.1; the unrestricted bound at n=3r is binom(r+2,2). For larger d, lower polynomial degrees can compete. The lifted-pyramid projection recurrence, block-path equality and Bernstein bridge are analytic. [Lean](sims/WhitneyDegree14.lean) (`dd264ad4c4d7da99a238009e2285dde35c3cf502`): seven coefficient/optimization lemmas locally PASS, propext and Quot.sound only. New theorem nonauthor review and priority pending. No new original count.

## Open obligations

Further independent review (including full cubic census if required) and scoped priority; determine whether the original authors intend a closed-form bound rather than the effective exact formula. Seek sharp comparisons with lower-degree models at n=rd and near-equality support structure beyond n=3r. Mixed-volume, algebraic geometry and analytic arguments are not wholly Lean formalized.
