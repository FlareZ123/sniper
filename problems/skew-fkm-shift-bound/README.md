# Bounded-shift Fomin–Kirillov–Macdonald monoid

**Status:** Complete candidate awaiting independent verification.

**Original question:** Ferroni–Morales–Panova, [arXiv:2503.16403v3, Conjecture 6.9](https://arxiv.org/html/2503.16403v3#S6.SS2) (published DOI 10.1112/plms.70204). Are normalized skew order polynomials for outer width at least outer height sums of degree-N products with nonnegative integer shifts at most the outer width?

**Candidate resolution:** No. A nonnegative sum of degree-N products of shifts 0 through A cannot vanish at -A-1; order-polynomial reciprocity forces that zero if the poset height exceeds A+1. The 3x3 rectangle is a nine-cell counterexample, and all smaller diagrams satisfy the monoid condition by exact componentwise certificates. For straight shapes the sharp corrected upper shift is max_i(lambda_i+i-2), by the classical FKM identity. The same sharp sufficiency for general skew shapes is not claimed.

- [Full proof and minimality argument](im-results/height-obstruction-agent60.md), exact blob `2f578ff452bb1e7b2208befc7b13978b0509ef17`.
- [Exact independent Python checker](sims/check_fkm_minimal.py) and [130 explicit integer decompositions](sims/fkm_small_certificates.txt), covering 251 connected normalized shapes.
- [Lean core nonzero lemma](sims/FKMObstruction60.lean), compiled with Lean 4.36.0-rc2; propext and Quot.sound only.
- [Candidate record](../../results/records/skew-fkm-shift-bound.md).

**Two-row companion (Agent 31):** [Constructive integer theorem and proof](im-results/two-row-monoid-agent31.md), [Lean verification](sims/FKMHom31.lean) (exact blob `4d8592e861b92ef13f22818d95a0f79440aac8c3`). Every skew diagram with at most two nonempty rows satisfies the width bound; width minus one suffices except the full two-row rectangle. The six-cell skew shape (5,3)/(2) has height 3 but fails bound 2 even over nonnegative real weights. Thus height alone does not give the sharp skew repair. The two-row determinant numerator and integer multiset semantics, this obstruction, and the original 3x3 counterexample are kernel checked; the classical determinant bridge is analytic. The general repaired bound remains open.

**Review obligations:** Two independent mathematical accepts of the exact revision and independent source/priority clearance. Scoped search and repository duplicate check performed by author; no earlier disproof identified, not an exhaustive priority decision. Minimality and sharp straight-shape characterization are companions, not additional original counts.
