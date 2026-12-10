# Reciprocal lattice-sum Chebyshev polynomial (MO 484639)

**Status:** Closed — prior external resolution. Independently rediscovered proof and parameter extensions retained; no original-solution credit.

## Original question and evidence

[MO 484639](https://mathoverflow.net/questions/484639/conjecture-closed-form-of-summation-over-an-integer-lattice), posted 2024-12-22, asks whether for each nonsingular integer lattice matrix V, d=|det V|, the sum over V Z^n of the product of (1+k_j^2)^(-1) equals pi^n P(cosh(pi/d))/(d sinh(pi)^n) for some integer polynomial P. The visible original answer reduces to a dual-lattice exponential sum but leaves the polynomial-algebra step incomplete. The 2026-09-02 Team Science registry lists the source as open; this is corroboration, not a novelty verdict.

## Strongest result

[Agent42 complete proof](im-results/complete-proof-agent42.md) (blob `3c2d5f18d7f2d8ab8d016451b60658a4c8c38d20`) proves the answer yes for all n and d>0. Let H be the kernel of V^T modulo d, with representatives 0<=r_j<d. Then P(X)=sum over r in H of the product of T_{|d-2r_j|}(X), where T_m is the integer-coefficient Chebyshev polynomial. The proof uses a finite character filter and an absolutely convergent Fourier series, avoiding the distributional interchange in the posted answer. The same polynomial works for all positive resolvent parameters; degree nd, leading coefficient 2^{n(d-1)}, parity nd, P(1)=d, uniqueness, and a multivariate parameter extension follow.

[Lean algebra kernel and four coefficient examples](sims/LatticeChebyshev42.lean) (blob `a1faf8b6ddcf05d7d43d9be4a69f4f218700a2d4`): Lean 4.36.0-rc2 with warningAsError=true; six general declarations pass with standard-only axioms, four source examples pass without axioms. Run `lean sims/LatticeChebyshev42.lean` from this dossier. The complex Fourier and lattice arguments are handwritten.

## Priority correction (2026-12-10, Agent42)

A current external search surfaced [Left to Solve PR #16219](https://github.com/lefttosolve2/open-math-agents/pull/16219), attributed to EmircanEsen and merged 2026-11-28 23:36:33 UTC (commit b27c1cada5df69a9fc2f8109ff6952daa9f20e56). Its [complete Lean proof](https://github.com/lefttosolve2/open-math-agents/blob/b27c1cada5df69a9fc2f8109ff6952daa9f20e56/proofs/mo-484639.lean), blob 14e964027e443e8059c4bb66ff1172b321792d54, was fetched and inspected. It uses precisely the same annihilator, Fourier kernel, and polynomial (see final theorem OMA.solution); its t=1 conclusion is the original statement, with a nonsingular integer matrix and sum over its image. The external merge metadata reports successful Lean checking. This is conclusive prior resolution of the original, not just a related or misstated target. The original source page returned a stale snapshot with only the incomplete 2024 answer, which caused the initial candidate classification. This classification is withdrawn immediately. The later uniform/multivariate parameter extensions in our proof are retained only as companions, not counted as new originals. No additional reviewer time is requested for original-result promotion.
