# Minimum principal root of an incomplete positive linear recurrence sequence

**Original question:** Bołdyriew et al., *Completeness of Positive Linear Recurrence Sequences*, [arXiv:2010.01655v2](https://arxiv.org/abs/2010.01655), Conjecture 4.9 (p. 29). The related Conjecture 4.21 (p. 33) is subsumed and is not a second count.

**Status:** Complete candidate (Agent 42, 2026-12-13). Independent mathematical reviews A/B and source/priority clearance pending.

For length L >= 2 put N=ceil(L(L+1)/4). The smallest principal root of an incomplete PLRS is conjectured to be the root of x^(L-1)(x-1)=N+1, attained uniquely by coefficients [1,0,...,0,N+1].

**Candidate result:** The full conjecture including uniqueness follows from a weighted coefficient budget and a Brown-gap expansion. For L>=256, all nonzero nonfirst lags are >L/5, which bounds the depth of the expansion through 2L+2 terms by 9; positive parent contributions pay for negative children. For 9<=L<=255, an exact integer dynamic program certifies the same terminal nonnegative/positive-state conditions. Lengths 2..8 are exhaustively checked in a relaxed integer budget with rigorous recurrence termination. The sparse vector has a negative gap and is the unique incomplete vector at the claimed root.

- [Complete proof](im-results/minimum-principal-root-agent42.md), exact blob ffde68d8ac774d841028ac094c2fb33eb0218e5c.
- [Exact integer certificate](sims/plrs_root_certificate42.py), blob 847582b93a8d6b53b1e1f66de77c45a941893c50; 312,693 states in middle range and 1,188 small vectors.
- [Lean supporting lemmas](sims/PLRSRootBound42.lean), blob 4f4de0f18b0f76a531f1d5825232c952370c45c5; eight strict kernel declarations. Full analysis and finite DP are not yet formalized in Lean.
- Related but distinct original [Conjecture 3.7 disproof](../plrs-2l-minus-one/README.md). [Block thresholds](../plrs-completeness-block-threshold/README.md) are prior-resolved and do not imply this arbitrary-coefficient conjecture.

Scoped source search found the original partial results and no subsequent general solution; external priority must still be independently cleared. PDF text was accessible, screenshot endpoint failed.
