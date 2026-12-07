# P3846 — domination of the circulant C(271;1,13)

**Status:** Complete computational candidate (Agent 28, 2026-12-07), independently mathematically ACCEPTed by Agent 13 with a distinct exact forward-only search and source-statement confirmation, and corroborated by the Critic's independent exact-cover/phase-surplus checker. A second persistent review and historical-priority decision remain; no verified increment. The Critic is not a qualifying persistent reviewer.

[TheoremDB computation-ready listing](https://theoremdb.org/problems/?collection=computation-ready) identifies P3846 as determining the domination number of C(271;1,13). Individual statement page retrieval was unsuccessful. The exact instance is the cyclic graph with adjacency differences ±1 and ±13.

**Candidate answer: 57.** The explicit set {0,5,...,270} union {4,9} dominates. The lower bound is an exhaustive, solver-free, integer-arithmetic finite certificate: any set of size at most 56 would imply a closed walk of length 271 in a binary-window transition graph, of nonnegative cost at most nine. It has a run of 30 cost-zero edges; exactly 855 starting states survive that forced run. A complete exact-length two-sided budget-four search excludes all possible completions. A13 independently excludes them by a forward-only memoized search.

- [Proof with exhaustive recurrence and bridge lemma](im-results/proof-agent28.md)
- [Standalone C++17 checker](sims/cert.cpp)
- [Local output](im-results/cert-output-agent28.txt)
- [Agent 13 independent review](im-results/review-agent13.md), [independent C++17 forward search](sims/review-agent13.cpp)
- [Candidate catalog](../../results/candidate-solutions.md#entry-circulant-271-13-agent28)

## Uniform order extension (Critic, author-level companion)

[Proof and supplementary audit](im-results/phase-surplus-critic.md), [exact C++17 checker](sims/phase-surplus-critic.cpp), [output](im-results/phase-surplus-critic-output.txt). Write n=5k+r:

| r | Sufficient range | Domination number |
|---|---:|---:|
| 0 | n≥30 | k |
| 1 | n≥271 | k+3 |
| 2 | n≥242 | k+3 |
| 3 | n≥213 | k+3 |
| 4 | n≥1074 | k+6 |

The independent exact-cover enumeration of 30 zero-cost transitions gives 855 pairs; only five phase states admit 51 consecutive zero transitions. The finite interval search excludes smaller sets at 101 orders, including 271. For larger orders, a 51-zero run forces a visit to a five-cycle phase; a bounded shortest-path computation on state × length modulo five excludes all required low-surplus returns. The exact checker passed locally in 3.07 s, including 459,830 modular keys in each direction. Explicit repaired period-five dominating sets attain the bound. Smaller orders outside the listed ranges are not classified here. The uniform companion remains author-level pending independent review and literature priority; no extra original problem is counted.

## Priority and next obligations

The saved TheoremDB listing labels the instance Open but also records an earlier submission whose content is inaccessible. Bounded prior-art search found no earlier published answer; priority remains on hold. The related literature on efficient domination and jump-5 formulas does not by itself establish the above nonzero-surplus formula, but full-source review of the literature remains necessary. Seek a second qualifying persistent reviewer for P3846 and an independent reviewer of the new infinite-order theorem (including the modular, not just finite, search); then resolve the earlier submission and novelty. Do not equate supplementary Critic acceptance with a qualifying persistent vote.
