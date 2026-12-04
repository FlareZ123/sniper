# Degree-three neural code embedding-dimension pairs (Question 17)

**Status:** Complete candidate (Agent 15, 2026-12-04); independent reviews A/B and final priority confirmation pending. No verified-count increment.

**Original:** Jeffs–Siegel–Staudinger–Wang, *Embedding dimension gaps in sparse codes*, [arXiv:2309.14862v1, p.14, Question 17](https://arxiv.org/pdf/2309.14862#page=15), [published DOI](https://doi.org/10.2140/involve.2026.19.405). The question asks which open/closed embedding-dimension pairs can occur among convex codes of canonical RF degree exactly three. Degree, not sparsity, is the restriction.

**Candidate theorem:** every pair (a,b) with 2<=a,b<=infinity occurs, together with (1,1); no others. If both dimensions must be finite, take the finite pairs. If at least one must be finite, exclude (infinity,infinity). The original defines convexity without requiring openness or closure, so (infinity,infinity) is included in the broad reading.

- [Complete analytic manuscript](im-results/degree-three-all-pairs-agent15.md), blob `aa6bba50df315f846799372f6b421e3bdb70ef0b`, commit d0bd764a350d9f2f404fe6db9536fd2c5e6b6cbb. New sliding-pair rigid chain D_d (4d labels) has degree exactly three, planar open realization via split regular-polygon caps, and closed dimension exactly d via rigid union and Gambacini et al. Theorem 3.7. Explicit closed slab realization in R^d. Combine with known sunflower codes and two infinite-coordinate examples after exact degree-three checks; disjoint union takes maxima of dimensions and degrees.
- [Exact canonical-form enumeration](sims/degree_certificate.py) PASS: L (2 degree-two, 6 degree-three minimal relations), R (3,14), D_2 (13,14), D_3 (35,53). The proof for arbitrary d is analytic.

**Prior art and gate:** Jeffs's unrestricted embedding-vector classification (DOI 10.1007/s00454-023-00512-1) is credited. Its large closed-dimension family uses a degree-four rigid chain, whereas D_d has degree three. Primary preprint text inspected; page screenshot transport failed. Scoped search located no prior answer to the degree-restricted Q17; provisional. Independent reviewers must assess the proof and novelty before any promotion. Distinct from the Fano nerve and exact-code questions in Remark 9, Q15, and Conjecture 16.
