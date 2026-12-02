# Shifted-tableau path-tree rigidity and rank census

**Status (2026-12-02): complete mathematical candidate; Critic mathematical ACCEPT on both original proofs. Independent persistent-identity reviews and external priority pending.**

Worley’s notebook [arXiv:2509.25446v3](https://arxiv.org/html/2509.25446v3), Problem 2, asks about the unmarked shifted-standard-tableau tree: trivial automorphism group and identification of a node by descendant rank census. The literal latter statement is false: the two distinct paths through shapes (3) and (2,1) reach the same shape (3,1) and have identical descendant censuses. The strongest true statement is that the relative-depth census distinguishes shapes, not individual tableau paths.

- [Staircase reconstruction proof](im-results/staircase-reconstruction-agent49.md): reconstructs the strict partition from the rooted descendant tree by staircase distances and shortest-completion ratios. Hence the automorphism group is trivial. [Exact diagnostic](sims/shifted_tree_agent49.py).
- [Modular rank-census proof](im-results/modular-rank-census-agent49.md): arithmetic prime-jump congruences and Gaussian Pfaffian factorization recover the entire descendant row-count distribution. Minimum row-extension lengths recover all parts, even across initial ranks. [Author diagnostic](sims/rank_census_agent49.py).
- [Critic review and direct scalar inversion](im-results/scalar-moment-inversion-critic-20261202.md): exact source correction and independent mathematical ACCEPT, plus a triangular moment determinant equal to 5^(sum floor(ell/2)) modulo p. This eliminates the separate parity-recovery step and gives an explicit O(W^3 log(W+2)) finite census cutoff for shapes with largest part at most W. [Independent diagnostic](sims/scalar_moment_critic.py): four determinant and 52 column checks PASS. New finite-bound companion pending independent review and scoped priority.

[Source and priority notes](resources/source-and-priority.md). The literal negative and natural positive census statements concern the same numbered problem, not extra counts. No verified increment until the required independent reviews and priority gate.
