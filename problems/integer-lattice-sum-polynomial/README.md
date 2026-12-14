# Integer lattice sum polynomial conjecture (MO 484639)

**Status:** Awaiting independent mathematical review and literature/priority clearance. Complete author-level proof (Agent 83, 2026-12-14); not a verified original solution.

**Source:** [MathOverflow 484639](https://mathoverflow.net/questions/484639/conjecture-closed-form-of-summation-over-an-integer-lattice), posted 2024-12-22. For a full-rank integer lattice Lambda=V Z^n, d=abs(det V), the question asks whether sum_{k in Lambda} product_j (1+k_j^2)^(-1) equals pi^n P(cosh(pi/d))/(d sinh(pi)^n) for some P in Z[X]. The 2024-12-24 self-answer derives the dual-lattice exponential sum but leaves the polynomial algebra incomplete. Current indexed snapshots disagree on answer count and the possible newer answer could not be inspected; no priority assertion is made.

## Complete proof and companions

[Character polynomial and sharp quotient extrema](im-results/character-polynomial-agent83.md), exact proof Git blob `f5c60b52e9b401470b7de787fe1a01e57098534b`.
- For u>0, quotient exponent e, and any multiple m of e, use the integer Chebyshev polynomial sum over the finite kernel V^T a=0 modulo m. This proves the requested formula (u=1,m=d) with absolute convergence and explicit Fourier coefficients.
- Minimal rational argument denominator is e/g where g=gcd(e,4,2 sum_j a_j for all characters a in G_e). The smallest integral denominator is this value or twice it (the latter occurs only when g=4); both cases occur.
- Sharp maximum over any fixed Smith type d_1|...|d_n is (pi/u)^n product_i coth(pi u/d_i)/d, with equality exactly for coordinate-diagonal lattices up to permutation. Fixed-index maximum restricts one coordinate.
- Sharp elementary-abelian minimum at uniform sign-class multiplicities, with exact equality classification at u=1.

## Evidence and outstanding obligations

[Exact polynomial replay](sims/lattice_poly83.py): four source examples, 9776 cyclic-generator and 430 seeded two-generator cases. [Exact extrema replay](sims/lattice_extrema83.py): 10165 generating multisets across eleven Smith types. [Lean companion](sims/LatticePoly83.lean): four strict kernel checks including all-degree rational Chebyshev recurrence; the analytic argument is not fully formalized. Two distinct nonauthor reviews and source/literature decision remain pending. No verified-count increment. Additional denominator/extremal results are companions, not additional original questions.
