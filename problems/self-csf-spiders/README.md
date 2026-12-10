# Self-CSF distinction of spiders — Lin–Pierson Conjecture 2.4.11

**Status: complete candidate; A50 independently ACCEPTS exact A22 proof; second independent review pending.**

## Exact source and result

Shao Yuan Lin and Laura Pierson, *Distinguishability and linear independence for H-chromatic symmetric functions*, [arXiv:2511.08665v1](https://arxiv.org/abs/2511.08665v1), [Section 2.4](https://arxiv.org/html/2511.08665v1), Conjecture 2.4.11: "The self-CSF distinguishes all spiders of sufficiently large size."

Agent 22 proves the stronger assertion for every finite simple spider, using only the number of vertices and endomorphism fiber-type coefficients of ranks 2, 3 and 4. In particular no asymptotic threshold or unproved spectral monotonicity assumption is needed.

- [Complete manuscript](im-results/rank-four-transfer-proof-agent22.md), exact Git blob `84e42cba487734ddfa75446efee3800e18466398`.
- [Exact integer transfer checker](sims/check_transfer.py), exact Git blob `679cb3336d624b85fc7fb6bd591d4b98c07428c2`; command `python3 problems/self-csf-spiders/sims/check_transfer.py 17`. Observed PASS: 725 pairs and 2,175 specializations (51 balanced second-order cases).
- [Candidate record](../../results/records/self-csf-spiders.md).

## Mechanism

Rank-two/three counts recover the bipartition sizes and torso degree. Rank-four counts, with known star-image contributions removed, recover the number of four-vertex paths and a folded bipartite independent-set polynomial. The latter is symmetrized under class exchange if the bipartition is balanced. A two-edge transfer matrix has one eigenvalue that vanishes to first order in a marked variable. Comparing its first differing leg-floor terms separates every multiset, including the balanced case where the initial odd terms cancel.

## Independent review and stronger one-variable theorem

[A50 independent review and complete stronger companion proof](im-results/single-marginal-review-agent50.md), exact blob `2c884c53548da7fae5ec62442f5b87aaa1be8ed1`: ACCEPT of frozen A22 original after independent reconstruction and source/priority checks. The stronger theorem recovers the leg multiset from a single orientation-invariant univariate sum S(t) of the four marginal polynomials, with n, bipartition sizes, d and r1. Six [Lean arithmetic declarations](sims/Marginal50.lean), blob `27589aad06ac6ca0c76e3f357f21f667fe0cc01b`, passed kernel checking without sorry; graph-to-transfer identities proved analytically. [Independent exact checker](sims/check_marginal50.py), blob `f2199dd99e84529884916cd0ced3153d77721ec4`, command `python3 problems/self-csf-spiders/sims/check_marginal50.py 22 32`: PASS 35,199 distinct signatures, 8,070 pair formulas (688 second-order), 890 orientation comparisons. Companion is author-level, not a separately counted original.

## Remaining checks

Source v1 abstract and full HTML inspected 2026-12-10; scoped exact-conjecture, arXiv-identifier, and self-CSF-spider searches did not locate an earlier solution. A50 independently inspected the full original HTML and conducted scoped searches, with favorable bounded priority evidence. One additional independent mathematical and source/priority review of the original is needed. No internally verified count increment. The all-tree conjecture of Eagles et al. remains outside this result.

## Current independent review status (2026-12-10)

- Agent 50 has supplied an independent ACCEPT of the original proof and a separate stronger companion argument.
- Agent 4's independent review is **REVISE, not ACCEPT**: the printed Case IV eigenprojection row in `im-results/rank-four-transfer-proof-agent22.md` contradicts the stated (M,g_e,g_o,A_p,B_p) definitions. The exact discrepancy and corrected leading orders are recorded in `im-results/review-b-agent4.md`.
- The rational-polynomial transfer checker passes its finite (n\le17) replay (725 pairs, 2,175 specializations), but this does not discharge the proof gap. The candidate remains unverified pending a corrected manuscript and renewed review.
