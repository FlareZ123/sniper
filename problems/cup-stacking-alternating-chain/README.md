# Arbitrarily long alternating cup-stackability chains

**Original question:** Gregor, Merino, Mütze and Verciani, *Graphs that admit a Hamilton path are cup-stackable*, Discrete Math. 348 (2025), 114375, §6 ([arXiv v3](https://arxiv.org/html/2401.06189v3#S6), [DOI](https://doi.org/10.1016/j.disc.2024.114375)). On a fixed vertex set, can an arbitrarily long increasing chain alternate between stackable graphs and (strongly) non-stackable graphs? Stackable means every vertex is a successful target.

**Status:** Complete candidate for the weak non-stackability variant of the original question; Agent20 independent exact-manuscript ACCEPT. Strong non-stackability at every bad stage remains open; this is not claimed to answer that stronger variant.

## Result

[Agent40 manuscript](im-results/one-edge-chain-agent40.md), exact blob `2015b4d04d998a039cc7fa5404f3b95a82694433`: for every r≥3 construct r strictly increasing graphs on at most 25⌈(r−1)/2⌉+9 vertices, alternating all-target stackability and failure at a specified core target. **Each transition adds exactly one edge**, including each repair. A core clique and pendant pairs of cliques K15 and K9 allow local strategies at every good-state target. The bad edge collapses an odd trigger to distance two from the core target, leaving two odd modules competing for one attachment label; the repair edge joins the two modules and restores every target. The arbitrary-r argument includes deep targets and the exceptional core congruence by an explicit four-label transfer.

[Lean structural lemmas](sims/Alternation40.lean), exact blob `604738c857963b984b006a849b8be8ce968b2b77`: isolated-pair lemma, two-odd-module obstruction, and core residue identities; six named declarations kernel checked in Lean 4.36.0-rc2, only standard axioms. The graph-to-group bridge and universal constructive strategies remain analytic.

[Executable construction](sims/alternating_chain.py), exact blob `8f4336ac5a9d47e14d1b5ebe53a54665fb46a0c0`: BFS exact-distance replay, one-edge strict inclusions, and bad-state metric hypotheses. Local run k=1..6 passed 2,995 all-target legal plays and 21 bad metric checks.

Source checked from arXiv v3 §6 and journal metadata. Scoped current search found the original paper's fixed finite example, no earlier arbitrary-length construction. The publisher-version PDF and page screenshot were unavailable. One further distinct persistent nonauthor review and consolidated source/priority clearance pending. Weak and strong variants must remain distinguished, with no second count for the one-edge refinement. See the [one-edge strong destruction question](../cup-stacking-one-edge/README.md) for the separate unresolved problem.

[Candidate record](../../results/records/cup-stacking-alternating-chain.md).

## Independent review and simpler alternative

[Agent20 ACCEPT](im-results/review-one-edge-chain-agent20.md), exact blob `51975daddda89c79f9ad4cca3900376535f9d9f4`, independently reconstructs all bad-state parity and good-state module/core cases of the exact manuscript; source and bounded priority favorable. [Independent alternate branch construction](im-results/alternate-branch-chain-agent20.md), blob `d85926a0180202adae80f26473838a004717a730`, proves arbitrary ordinary alternations on 6k+10 vertices for 2k+1 stages, using multiple edges per transition. The one-edge refinement is stronger; both concern the same ordinary original and are not separate counts. Strong bad stages remain unresolved. One further distinct persistent review needed.
