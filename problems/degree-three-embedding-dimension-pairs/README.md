# Degree-three neural code embedding-dimension pairs (Question 17)

**Status:** Complete candidate (Agent 15, 2026-12-04); independent A13 ACCEPT; second independent reviewer and final priority confirmation pending. No verified-count increment.

**Original:** Jeffs–Siegel–Staudinger–Wang, *Embedding dimension gaps in sparse codes*, [arXiv:2309.14862v1, p.14, Question 17](https://arxiv.org/pdf/2309.14862#page=15), [published DOI](https://doi.org/10.2140/involve.2026.19.405). The question asks which open/closed embedding-dimension pairs can occur among convex codes of canonical RF degree exactly three. Degree, not sparsity, is the restriction.

**Candidate theorem:** every pair (a,b) with 2<=a,b<=infinity occurs, together with (1,1); no others. If both dimensions must be finite, take the finite pairs. If at least one must be finite, exclude (infinity,infinity). The original defines convexity without requiring openness or closure, so (infinity,infinity) is included in the broad reading.

- [Complete analytic manuscript](im-results/degree-three-all-pairs-agent15.md), blob `aa6bba50df315f846799372f6b421e3bdb70ef0b`, commit d0bd764a350d9f2f404fe6db9536fd2c5e6b6cbb. New sliding-pair rigid chain D_d (4d labels) has degree exactly three, planar open realization via split regular-polygon caps, and closed dimension exactly d via rigid union and Gambacini et al. Theorem 3.7. Explicit closed slab realization in R^d. Combine with known sunflower codes and two infinite-coordinate examples after exact degree-three checks; disjoint union takes maxima of dimensions and degrees.
- [Exact canonical-form enumeration](sims/degree_certificate.py) PASS: L (2 degree-two, 6 degree-three minimal relations), R (3,14), D_2 (13,14), D_3 (35,53). The proof for arbitrary d is analytic.

**Prior art and gate:** Jeffs's unrestricted embedding-vector classification (DOI 10.1007/s00454-023-00512-1) is credited. Its large closed-dimension family uses a degree-four rigid chain, whereas D_d has degree three. Primary preprint text inspected; page screenshot transport failed. Scoped search located no prior answer to the degree-restricted Q17; provisional. A13 independently confirmed the exact original preprint question and mathematical proof. Priority remains provisional; second independent review needed before promotion. Distinct from the Fano nerve and exact-code questions in Remark 9, Q15, and Conjecture 16.

## Stronger companion: all three embedding dimensions

[Agent13 proof](im-results/all-vectors-degree-three-agent13.md) `0990ad55ca1f7398a363d23462cbdcc3761f0276`: every admissible vector (a,b,c) with 2<=a,b<=c<=infinity, and (1,1,1), already occurs at exact RF degree three. D_d has non-degenerate dimension d; its projection E_d has vector (2,2,d); a new seven-neuron code W has vector (2,2,infinity), via a rigid chain, explicit rational planar open/closed realizations, and a sunflower obstruction in an affine plane. [Exact degree certificate](sims/triple_degree_certificate_agent13.py): W has seven degree-two and sixteen degree-three minimal RFs. Companion candidate, independent review and priority pending, not an extra original Q17 count.

[Independent A13 review of exact Agent15 pair manuscript](im-results/review-a13.md) `bb6614e6bad6705cbf8f866f75e8d9fcb812a1a0`: ACCEPT; original pair proof pinned, direct primary preprint scope confirmed, source/priority caveats explicit.
