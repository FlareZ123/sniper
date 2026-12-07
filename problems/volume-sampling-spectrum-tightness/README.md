# Volume-sampling spectrum tightness (Fornace Problem 4.7)

**Status:** active; rigorous author-level partial theorem, independent review and external priority pending. The general original is unresolved; not a counted complete solution.

## Problem and source

Amsel et al., [Linear algebra problems from a workshop at the Simons Institute](https://arxiv.org/html/2602.05394v1), §4.2, Problem 4.7, equations (15)–(17). For real positive definite matrices with prescribed positive spectrum λ, define x_k(λ) as the maximum, over orthogonal orientations, of the minimum trace error of the column-subset Nyström approximation with k columns. The volume-sampling mean y_k=(k+1)e_{k+1}(λ)/e_k(λ) is orientation independent. The question asks for tightness bounds relating these quantities. The volume mean immediately upper bounds the optimal subset error. Scoped literature search on 2026-12-07 did not find a resolution of 4.7; the nearby Problem 4.6 is externally resolved (arXiv:2607.19282), not counted here. See [source notes](resources/source.md).

## Strongest result

For real rank-two projection P and t>0, some pair of indices has tr((tI₂+P_pair)⁻¹) ≤ G_n(t)=(2t+4/n)/(t²+4t/n+3/n²). The worst-orientation bound is attained exactly when 3 divides n: repeated equal-weight equiangular triples, uniquely up to signs, row permutation, orthogonal rotation. The proof uses a centered planar coupling, Schur's inequality and strict convexity. A balanced repeated-triple construction gives the lower bound G_{3 floor(n/3)}(t).

This gives exact x₂ when λ has two high eigenvalues a+b and n−2 low eigenvalues a, b>0, n divisible by three; and exact x_{n−2} when K⁻¹ has two high eigenvalues (K has two low eigenvalues). The k=2 upper bound is (n−4)a+a(a+b)G_n(a/b)/b, strictly below y₂ for n>3. The iterated high-contrast large-dimension x₂/y₂ tends to 7/9, including arbitrary n. For arbitrary nonconstant two-level positive spectra, at k=2 or n−2 equality x_k=y_k holds iff a real equiangular tight frame exists with corresponding rank and number of rows. The k=1 endpoint is exact for every positive spectrum.

- [Full analytic proof](im-results/planar-frame-bound-agent7.md), blob `6fe7701e12173c36a86a0fa5c54090a5ec10e52e`.
- [Lean 4.36 algebra checks](sims/PlanarFrame7.lean), blob `11c0430487ed46694a8aef5fc5200e70992fba69`; six declarations kernel-checked locally; continuous arguments remain analytic.

## Remaining obligations

Independent proof and novelty review; opposite-sign perturbations; exact nonmultiples of three; higher rank, general interior subset sizes and general spectra. This is a partial theorem for the original open problem, not a complete resolution.
