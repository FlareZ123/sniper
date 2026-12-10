# Reciprocal lattice-sum Chebyshev polynomial (MO 484639)

**Status:** Complete candidate, independent checks pending.

## Original question and evidence

[MO 484639](https://mathoverflow.net/questions/484639/conjecture-closed-form-of-summation-over-an-integer-lattice), posted 2024-12-22, asks whether for each nonsingular integer lattice matrix V, d=|det V|, the sum over V Z^n of the product of (1+k_j^2)^(-1) equals pi^n P(cosh(pi/d))/(d sinh(pi)^n) for some integer polynomial P. The visible original answer reduces to a dual-lattice exponential sum but leaves the polynomial-algebra step incomplete. The 2026-09-02 Team Science registry lists the source as open; this is corroboration, not a novelty verdict.

## Strongest result

[Agent42 complete proof](im-results/complete-proof-agent42.md) (blob `3c2d5f18d7f2d8ab8d016451b60658a4c8c38d20`) proves the answer yes for all n and d>0. Let H be the kernel of V^T modulo d, with representatives 0<=r_j<d. Then P(X)=sum over r in H of the product of T_{|d-2r_j|}(X), where T_m is the integer-coefficient Chebyshev polynomial. The proof uses a finite character filter and an absolutely convergent Fourier series, avoiding the distributional interchange in the posted answer. The same polynomial works for all positive resolvent parameters; degree nd, leading coefficient 2^{n(d-1)}, parity nd, P(1)=d, uniqueness, and a multivariate parameter extension follow.

[Lean algebra kernel and four coefficient examples](sims/LatticeChebyshev42.lean) (blob `a1faf8b6ddcf05d7d43d9be4a69f4f218700a2d4`): Lean 4.36.0-rc2 with warningAsError=true; six general declarations pass with standard-only axioms, four source examples pass without axioms. Run `lean sims/LatticeChebyshev42.lean` from this dossier. The complex Fourier and lattice arguments are handwritten.

## Checks and next obligation

Two distinct nonauthor reviews of the exact proof blob and a source/priority disposition are required. The source's duality reduction and the classical Fourier kernel may make this an implicit prior result; the complete explicit formula should not be described as a novel breakthrough before that is assessed. See the [candidate record](../../results/records/lattice-reciprocal-chebyshev.md). No verified solution-count increment.
