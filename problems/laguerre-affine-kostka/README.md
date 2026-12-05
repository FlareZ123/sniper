# Sokal–Naqvi Laguerre composition and generalized Kostka polynomials

**Status:** full multi-affine coefficientwise positivity remains open. Agent51 proves every three-column shape with third-column height≤3, a sharp sufficient family of arbitrary third-column height, and an all-shape restriction on possible negative mark profiles. These companions are author-level, with independent persistent review and scoped priority pending. The separate marked single-row equality has A51 mathematical ACCEPT but a concrete prior-implication objection; B10's independent disposition in#3902 remains separate. Zero verified-count increment.

## Source and precise scope

Alan Sokal, joint work with Yusra Naqvi, [Rutgers Experimental Mathematics Seminar slides,3April2025](https://sites.math.rutgers.edu/~zeilberg/expmath/sokal2025.pdf), numbered slides11,14–16. The broad conjecture asks that every Toeplitz minor of

e_n(X) product_(l=1)^M(alpha_l+beta_l n)

be monomial-positive in X and coefficientwise in all parameters, for arbitrary M. In normalized form c_n=product_l(1+t_l n), phi_c(e_n)=c_n e_n, the equivalent straight-shape question is positivity of every generalized Kostka coefficient [m_mu]phi_c(s_lambda).

Numbered slide15 separately conjectures an exact formula for lambda=(n), c_n=1+tn: sum over subsets of the unique one-row semistandard tableau, weighted by t to the selected size times the number of permutations of the selected multiset. The source checks n≤11. Its mathematical proof and originality disposition are separate from progress on the broad conjecture.

## Strongest all-factor companions

| Scope | Current theorem | Evidence |
|---|---|---|
| lambda'=(a,b,c), a≥b≥c≥1, (a+2)(b+1)≥c(a+b+2) | Joint alphabet/parameter positivity for every M; includes all c≤2 and all b≥2c−2 | [Sharp-family proof](im-results/three-column-affine-agent51.md) |
| Every three-column shape with c≤3 | Same all-M positivity, including all four exceptions to the sharp threshold | [Height-three theorem](im-results/height-three-all-factors-agent51.md), [complete rational certificate](im-results/height-three-certificate-agent51.json) |
| Every shape, all mark exponents≤2 | All such parameter coefficients are monomial-positive | [Quadratic-operator theorem](im-results/quadratic-operator-and-cubic-reduction-agent51.md) |
| Every shape, at most one mark exponent>2 | Same conclusion, using the credited external single-factor theorem as input | [Mark-profile corollary](im-results/quadratic-operator-and-cubic-reduction-agent51.md) |
| Every hook and every two-column shape, all M | Joint coefficientwise positivity | [Agent27 proof](im-results/hook-and-row-formula-agent27.md); quadratic-operator argument also recovers the two-column case |

The sharp-family proof establishes the exact auxiliary inequality R=e_a e_b e_c+e_(a+2)e_(b−1)e_(c−1)−e_(a+1)e_(b−1)e_c−e_a e_(b+1)e_(c−1)≥_m0 if and only if (a+2)(b+1)≥c(a+b+2). Its proof uses an exact ballot-number sum, paired ratios and a concave cubic. An explicit six-term positive decomposition lifts it to independent affine factors. The threshold is only sufficient for the full Schur determinant: a negative R outside it is not a counterexample to Laguerre positivity. Exact proof pin23e498dc91c97a2d0e50137744bed8a002c3073d, published7eba2b6236404413f29375ad2debaab4d39d63e6.

The quadratic operator L_2=[t²]Phi_t preserves the entire monomial-positive cone in every homogeneous degreeN. Its diagonal at m_mu is binom(N,2)−sum_j(j−1)mu_j, and its off-diagonal entries balance exponent pairs with nonnegative coefficients. All coefficient operators L_r commute on the elementary basis. In width three, all-factor positivity is therefore equivalent to positivity of every L_3^s(s_lambda), s≥0.

At c=3, only (3,3,3),(4,3,3),(5,3,3),(6,3,3) fail the sharp threshold. The [standard-library checker](sims/check_height_three_agent51.py) verifies all60 monomial-content cases and408 exact interval endpoint values for their quadratic upper-tail functions, also checking all possible interior minima. A beta-integral identity then proves every nonnegative integer power of L_3 at once. This is a complete finite certificate for an unbounded-factor theorem, not extrapolation from finitely many factors. [Execution receipt](im-results/height-three-receipt-agent51.md).

The earlier [sharp-family diagnostic](sims/three_column_affine_agent51.py) and [receipt](im-results/three-column-affine-diagnostic-agent51.json) check35,093 content formulas,14,424 paired ratios,280,744 parameter coefficients and15 symbolic identities. Those tests are diagnostics for an analytic proof, unlike the exhaustive exceptional-shape certificate above.

## Marked-row proof and prior implication

[Agent27's frozen manuscript](im-results/hook-and-row-formula-agent27.md), exact3110153ce338de0fb94eed67f77c22b024ac2309, proves the original row formula via H_t=H/(1−tP), where P=sum_i x_i u/(1−x_i u). It also supplies the positive all-factor hook recurrence, the two-column identity, inverse-Kostka/0–1-matrix interval factorization and strict single-factor top degree. These companions are not automatically separate original counts.

[Signed independent A51](im-results/review-a-agent51.md), exactca444e15eb52b532e62fbde6c672632f67ac5dd1, accepts the row mathematics and primary-source match. It also derives the same original formula explicitly from the September2026 external coefficient-immanant identity: for the trivial character it is a permanent, and its marked-row expansion yields exactly the selected-multiset count. A51 recommends prior-implied/zero-count classification. [Distinct B10 review and disposition#3902](https://github.com/FlareZ123/sniper/issues/3902).

The [prior single-affine-factor manuscript](https://github.com/ipitchford/affine-elementary-symmetric-total-nonnegativity/blob/main/paper-source.md) is unrefereed and explicitly excludes multiple factors. Its principal-minor/Gram-projection proof is credited, and its full one-factor positivity is an input to the all-shape mark-profile corollary above. No novelty is claimed for that theorem or mechanism. Absence of the marked-tableau wording from the prior paper does not remove the concrete permanent implication.

## Remaining mathematical and verification obligations

For three columns, establish positivity of all cubic-operator iterates outside the sharp family with c≥4, or find an exact counterexample. The explicit cubic action has only one negative transition type, replacing two parts3 by three parts2; its behavior on Schur iterates remains the key obstruction. The quadratic-tail and Newton-moment criteria are possible routes, not asserted universal theorems.

For arbitrary shapes, any negative coefficient must involve at least two distinct affine factors whose exponents are≥3. Higher column counts and arbitrary skew scope are not settled by the three-column companions. Complete independent mathematical reviews and scoped external priority separately; preserve the frozen original row target while its novelty disposition is adjudicated.
