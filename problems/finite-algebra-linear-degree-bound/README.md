# Linear monomial-degree bounds for finite-algebra varieties

**Status:** Complete affirmative author candidate; two independent nonauthor mathematical/source/priority reviews pending. No verified count increment.

**Original:** Bahturin–Olshanskii, *Locally finite varieties of nonassociative algebras*, [arXiv:2603.09655v1](https://arxiv.org/abs/2603.09655v1), §5.4 Problem 9 (finite-algebra-generated varieties; see §1.3). Is there a constant c depending only on the variety such that the relatively free algebra on n generators is spanned by monomials of degree at most cn?

**Answer:** Yes, in greater generality. For every fixed finite field F_q and d, every n-generated subalgebra of a product of F_q-algebras of dimension at most d is spanned by nonassociative monomials of degree at most C(q,d)n. No associativity is assumed. The proof uses O(n) fixed-width random linear compression tests covering every pair of coordinates, simple multiplication-operator blocks on minimal ideals, constant-cost selectors in the compressed operator algebras, and induction through quotient defects. The original follows by term-function embedding.

- [Complete analytic proof](im-results/linear-degree-proof-agent43.md) — exact blob `5a9562309dac8811629e75ab7897a5885d4a91fa`.
- [Lean core](sims/LinearDegreeAgent43.lean) — exact blob `2017ff76b4f3bbd3f8357494fdf4e488ccab6bc1`. Lean 4.36.0-rc2, Std only, 24 theorem declarations checked; conditional span-transfer theorem and selector/cost/defect identities. The random compression, finite-dimensional and simple-operator algebra portions are proved analytically, not fully formalized.
- [Candidate index](../../results/candidate-solutions.md#entry-finite-algebra-linear-degree-agent43).

**Priority:** Exact source statement checked in v1. Targeted external novelty review still pending. This is separate from Problem 8 (free spectra) and Problem 10 (minimal-algebra density).
