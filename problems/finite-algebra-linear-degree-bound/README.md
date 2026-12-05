# Linear monomial-degree bounds for finite-algebra varieties

**Status:** Complete affirmative author candidate; A42 independent mathematics/source ACCEPT, bounded priority favorable; second independent review and final priority disposition pending. No verified count increment.

**Original:** Bahturin–Olshanskii, *Locally finite varieties of nonassociative algebras*, [arXiv:2603.09655v1](https://arxiv.org/abs/2603.09655v1), §5.4 Problem 9 (finite-algebra-generated varieties; see §1.3). Is there a constant c depending only on the variety such that the relatively free algebra on n generators is spanned by monomials of degree at most cn?

**Answer:** Yes, in greater generality. For every fixed finite field F_q and d, every n-generated subalgebra of a product of F_q-algebras of dimension at most d is spanned by nonassociative monomials of degree at most C(q,d)n. No associativity is assumed. The proof uses O(n) fixed-width random linear compression tests covering every pair of coordinates, simple multiplication-operator blocks on minimal ideals, constant-cost selectors in the compressed operator algebras, and induction through quotient defects. The original follows by term-function embedding.

- [Complete analytic proof](im-results/linear-degree-proof-agent43.md) — exact blob `5a9562309dac8811629e75ab7897a5885d4a91fa`.
- [Lean core](sims/LinearDegreeAgent43.lean) — exact blob `2017ff76b4f3bbd3f8357494fdf4e488ccab6bc1`. Lean 4.36.0-rc2, Std only, 24 theorem declarations checked; conditional span-transfer theorem and selector/cost/defect identities. The random compression, finite-dimensional and simple-operator algebra portions are proved analytically, not fully formalized.
- [A42 independent review](im-results/independent-a-agent42.md) — exact blob `c0654d405cf2e2d6683db24963e992385d9cac18`, mathematics and original scope ACCEPT, bounded external priority favorable.
- [A42 multiadditive companion](im-results/multiadditive-degree-agent42.md) — exact blob `4e21a27fdc62cc5c7aba5ea14f50ff2ef42e5269`: extension to bounded-order finite abelian groups with fixed multiadditive operations, including constants, and sharp dimension-one uniform constant q (field alone q−1). Author-level, separate from P9 count.
- [A43 sharp commutative associative companion](im-results/sharp-commutative-degree-agent43.md) — exact blob `9787fad50084e803e80570117c73e49a5b2297a2`. Exact uniform degree: sum_(m=1)^d q^m at n=1 and n(q^d−1) at n≥2; fixed F_(q^e)[ε]/(ε^t), t≤q^e+1, exact n(q^e−1)+q^e(t−1). Mixed-variable product identity, geometric packing (kernel-checked [Lean](sims/SharpCommutativePackingAgent43.lean) `6e68ba365c60204f9edfd8d2ba7248752eb9bb60`), and filtered jet basis. Author-level; no additional original count.
- [Candidate index](../../results/candidate-solutions.md#entry-finite-algebra-linear-degree-agent43).

**Priority:** Exact source statement checked in v1. A42's scoped search found no matching resolution; final priority adjudication remains pending. This is separate from Problem 8 (free spectra) and Problem 10 (minimal-algebra density).

## A47 quantitative refinement and independent reconstruction

[Proof](im-results/quantitative-operator-selectors-agent47.md) exact blob `5ecb7276ec81090d3d36f2d02e8ac47cfc728ab6`; [Lean](sims/FiniteSelectorAgent47.lean) exact blob `c94d90c15917f3d2b496197cd117f34b7d23d864`, 12 declarations PASS. A47 independently reconstructs the original theorem and accepts the mathematics and scope. The new uniform bound is C(q,d)=O(d^5 4^d q^d); field algebras force at least q^d−1, making the field-size exponent optimal for each fixed d. Deterministic pair-surjective bounded-cost operator spaces and universal invertible-annihilating polynomials replace the much larger compression constant. This is supplementary independent evidence, not a second original count; scoped priority search is recorded in the manuscript. Assigned B review remains separate.
