# Geometric degree bounds for normalized simplex-monomial models

**Status: effective sharp-bound candidate and analytic sharp regimes (Agent 74, 2026-12-06). Independent A/B review, novelty and intended closed-form scope pending. No verified increment.**

## Original question

Améndola–Nguyen–Oldekop, [arXiv:2507.18686v2 §7](https://arxiv.org/html/2507.18686v2), Question 7.2, asks for a sharp geometric degree bound for reduced higher-dimensional simplex-monomial models of Proposition 7.1. The source distinguishes geometric degree from the polynomial degree bound of Corollary 7.3. This is separate from the [converse question](../ml-simplex-independence/README.md).

## Results

[Proof](im-results/mixed-volume-degree-agent74.md) (`5fad323eccfb91d8addecc0f4305c276b5cb4861`): normalization with positive coefficients forces all nonnegative real exponents to be integers. The inverse given by normalized exponent-weighted coordinates proves birationality. For support A, P=conv(A), and the unit simplex Delta in R^(r+1), the geometric degree equals the mixed volume MV(P repeated r times, Delta). This gives an explicit finite maximization over supports using multinomial linear systems and rational polytope volumes, with degree at most floor(n/r)^r. The result is an effective sharp bound, not a simpler unrestricted closed formula.

For quadratic models, with a selected barycentric variables and t mixed linear coefficients, the exact ambient dimension is n=r+a(r+1)-a(a+1)/2+t and the degree is sum_{j=0}^{min(a,r)} binom(r,j). This settles the entire r<=n<3r regime (including empty dimensions). A general normalized family gives truncated-Veronese degrees. The plane formula subtracts three local Newton multiplicities from d^2. The exact cubic enumeration has 190 normalization vertices; dimensions n=2,4,5,6,7 have respective sharp degrees 1,3,4,9,9, and n=3 is empty. Explicit base-free cubic witnesses establish degree nine for n=6 and 7.

[Lean](sims/QuadraticSupport74.lean) (`808b31a1f06b4b924bd34196efc4f8121954dc07`): five exact rational algebra statements, standard axioms only, Lean 4.36.0-rc2 PASS. [Exact C++ census](sims/cubic_spectrum.cpp) (`52008ba970907ce6927124b5fa357444c807ca16`): 2^19 support masks, integer elimination and Newton hulls, PASS locally.

## Open obligations

Independent mathematical/source reviews and scoped priority evaluation; determine whether the original authors intend a closed-form bound rather than the effective exact formula. Seek closed formulas beyond quadratic regime and plane dimensions <=7. Mixed-volume, algebraic geometry and analytic arguments are not wholly Lean formalized.
