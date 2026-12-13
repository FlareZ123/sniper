# Odake's nonorthogonal multi-indexed MP and continuous Hahn recurrences

**Status:** Complete candidate for Conjecture 1; independent mathematical reviews and source/priority clearance pending. Conjectures 2 and 3 of the same paper remain open research obligations here, not part of this candidate.

## Original question

Satoru Odake, *Recurrence relations of the multi-indexed orthogonal polynomials VI: Meixner–Pollaczek and continuous Hahn types*, J. Math. Phys. 61, 053505 (19 May 2020), [DOI 10.1063/1.5144338](https://doi.org/10.1063/1.5144338), [arXiv:1912.12381v1, 28 Dec 2019](https://arxiv.org/abs/1912.12381), Conjecture 1 (printed p. 12) extends Theorem 2 to every index set and parameter where the polynomials of §2.2.1 are defined with their stated degrees, even when not orthogonal. For denominator polynomial Xi of degree ell, arbitrary nonzero polynomial Y, and X the inverse central difference of Xi Y, deg X=L=ell+deg Y+1, the claim is X P_{D,n}=sum_{k=-L}^L r_{n,k} P_{D,n+k} with coefficients independent of x, n>=0, negative-index polynomials zero. Arbitrary mixed type-I/type-II cH sets are included. The source itself explicitly assumes the leading coefficients in (B.1)–(B.2), (C.1)–(C.2) nonzero. No condition that ell be even.

## Strongest result

[Finite-cut Darboux manuscript](results/finite-cut-darboux-agent77.md), exact blob `a43f0e3f17376ece0cf11a08da782630973b2354`: complete author-level proof of Conjecture 1 for both families. Work over the generic parameter field. For the forward Casoratian operator F and its rational reverse B, derive BF=pi(H) and the bilinear formal transpose relation by successive first-order Darboux factorizations. A finite cut in the product BF controls the poles of its partial row sum by the one consecutive seed determinant at the cut. For a base gamma-factor root, the type-specific gauge has one valuation jump; the exact normalization (2.25) cancels the unavoidable seed-row valuations, using the left prefix or right suffix according to orientation. Summation by parts therefore gives polynomial coefficients of BXF whenever the central difference of X is divisible by Xi, even with repeated or coincident denominator roots. The leading-coefficient formulas imply B injective on the entire polynomial ring, giving image membership and the upper band. Formal symmetry and contour shifts with only the classical Gamma weight give the lower band. Descending coefficient comparison specializes the identity to all source-defined degree-preserving parameters, without assuming deformed orthogonality or a nonzero-root strip.

This is not yet a verified solution. See [candidate record](../../results/records/odake-mp-ch-recurrence-c1.md). Independent reviewers should reconstruct the finite-cut valuation and check mixed normalization, generic-to-special parameter step, and source fidelity. No computational finite enumeration is used in the proof.

## Literature and open status

The source proves the recurrence in the orthogonal case and explicitly notes that some steps use orthogonality, which is why the extension is Conjecture 1. In fact §2.2.2 states no analytical proof of a suitable Hermitian parameter region in general; odd ell cannot be covered by such a region. [Odake's W/AW precursor, arXiv:1804.10352](https://arxiv.org/abs/1804.10352), Appendix B, uses an orthogonality step. On 2026-12-13, targeted searches for arXiv:1912.12381 and the nonorthogonal MP/cH recurrence returned the original paper and mirrors but no later full proof. The arXiv text was accessible, page-image retrieval failed. This is author-level scoped evidence, not independent novelty clearance. Check subsequent general exceptional/difference-bispectral results and the published edition.

## Next obligations

Two independent mathematical reviews and independent original-source/priority decision on C1. Separately investigate (3.21) (diagonal coefficient in the spectral variable, numerator degree bound) and (4.5) (generalized closure). The new polynomial operator BXF may help both. No duplicate count for family specializations or consequence theorems.
