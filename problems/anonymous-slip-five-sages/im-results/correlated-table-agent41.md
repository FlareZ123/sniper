# Agent 41: correlated anchor-table search for representative 9 (32776)

## Scope and first checkpoint

In the ordered-neighbor model used by the dossier, fix exact interior mark mask 32776. The A107 census has 37,212 canonical anchors, 11,272 immediately conflicting and 25,940 nonforced. Independently reproduced with the A28-style generator; the SHA-256 of the nonforced ordered ID/word list is 0f57eeb2c2c10ce2aee95a64b98692df132d9e1633d4d247c1de88a0b6ac27eb. No assertion about original source fidelity or full puzzle impossibility is made.

New search: instead of assigning each anchor separately or using a static row disjunction with only unary propagation, maintain the entire correlated set of anchor rows as an additional live finite-domain variable. Partition the rows by the fixed noncentral interior colors and the two sorted triples consisting of the marked view and its two endpoint colors in a compatible seating. The mark condition makes these triples invariant over the six seatings of that mark. This gives exactly 1,100 disjoint groups (maximum size 288) covering all 25,940 rows.

At 100,000 nodes per group, groups 0 through 79 inclusive contain 1,585 rows; 1,485 are excluded, 100 conservatively retained, 1,837,736 nodes. Ordered numeric-ID receipt SHA-256 b50e27089c8c636ad9bb399f3e5a27e0c3949b00d75b0a8d12b67bef5a52b91e. These are native author-level exclusions, not LRAT or independent verification.

## Soundness

For each of 120 permutations, the domain consists of 243 possible length-five words over three colors. A genuine global coloring extending a row supplies one word per seat and one row in the table. Preserve that witness under every operation:
* For each ordered conflicting seating pair, partition words by their common-view colors. If a target word has no matching source key, or every source word with that key has its full histogram, it cannot occur. Otherwise it has a local supporting source word.
* For each of 100 views, condition on its color; the six incident seatings form a clique of conflicting seatings. Their possible full histogram labels must admit six distinct representatives. Enumerate all nonempty subsets; if a subset has fewer labels than seats, reject this color. If equality holds, those labels are unavailable outside the subset. This necessity suffices; no sufficiency assumption is used. At an interior mark require a common endpoint-pair histogram; at an unmarked interior view exclude a common endpoint-pair histogram if all five other seats are forced to it. Union the surviving possibilities over all three colors.
* For a seat, classify both its words and its anchor rows by exactly the colors of the anchored views in that seat. Remove every row whose key has no remaining word; remove every word whose key has no remaining row. These are exact relational projections. The table therefore retains correlations across anchored views even when the unary colors are identical.
* Repeated intersections terminate on finite domains; empty domain implies contradiction. At a search node branch over every remaining value of one view color or one seat histogram. Every witness belongs to at least one branch. Return the union of the row sets retained by the children. At a node cap, return the whole remaining row set, and at a full leaf retain its rows. If the union already contains all parent rows, stopping can only reduce the proved exclusions. Induction on the bounded tree proves that a returned zero row cannot extend to any satisfying global coloring.

The code's native bitsets represent all 243 words and all live rows without approximation. The row partition checks the canonical input SHA-256 and exact disjoint coverage; each receipt must contain exactly the expected row IDs. The code only declares contradiction from necessary local constraints or exhaustive branching.

## Replay

From the repository root, with Python/numpy and a C++17 compiler:

    cd problems/anonymous-slip-five-sages/sims
    python anchors28.py 32776 /tmp/m32776
    g++ -O3 -std=c++17 tablearc41.cpp -o tablearc41
    python table_groups41.py /tmp/m32776.words /tmp/rep9-80 --first 0 --last 80 --budget 100000 --workers 4

The output supplies each group count, residual and node count, plus the receipt and residual words. All rows outside the processed range are still unresolved. A cap is never counted as a proof of impossibility. This checkpoint establishes a new reusable finite-domain table propagation method and a partial exclusion in a previously untreated mask; a complete mask closure and independent proof/certificate remain goals.

Source solver SHA-256 66b5a81b0d1d703ba13ebf0161e74e2edd5fda8e2cfc37a0447c7d5d65ac3d0d; runner 68e9a1f526620a25fbcb23b9f3bc31679159c1e4b4ad610272cbf6f4836abc25.
