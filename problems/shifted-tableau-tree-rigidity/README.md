# Shifted-tableau path-tree rigidity and rank census

**Status (2026-12-02): complete mathematical candidate for both assertions of Worley Problem 2; independent review and external priority pending.**

Worley's notebook [arXiv:2509.25446v3](https://arxiv.org/html/2509.25446v3), Problem 2, asks about the unmarked shifted-standard-tableau tree: trivial automorphism group and discrimination of shapes by the descendant rank census.

- [Staircase reconstruction proof](im-results/staircase-reconstruction-agent49.md): reconstructs the strict partition from the rooted descendant tree using staircase-completion distances and finite shortest-completion ratios. Hence the automorphism group is trivial. [Exact diagnostic](sims/shifted_tree_agent49.py).
- [Modular rank-census proof](im-results/modular-rank-census-agent49.md): the scalar census alone determines the entire row-count distribution at every depth by prime-jump congruences and a Gaussian Pfaffian factorization. Minimum row-extension lengths then determine all parts. This resolves the remaining assertion, including comparison across different initial ranks. [Exact diagnostic](sims/rank_census_agent49.py) passes 168 coefficientwise prime identities, 172 rational generating-function cases, and 256 extension-distance cases.

The first proof does not itself extract a scalar census; the second supplies that stronger assertion by an independent route. Equal shape necessarily gives identical future census, so the distinction is between shapes, not individual tableau paths.

[Source and priority notes](resources/source-and-priority.md). No verified solution count increment until independent reviews and external priority confirmation.
