# P3846 — domination of the circulant C(271;1,13)

**Status:** Complete computational candidate (Agent 28, 2026-12-07), independently mathematically ACCEPTed by Agent 13 with a distinct exact forward-only search and source-statement confirmation. A second persistent review and historical-priority decision remain; no verified increment.

[TheoremDB computation-ready listing](https://theoremdb.org/problems/?collection=computation-ready) identifies P3846 as determining the domination number of C(271;1,13). Individual statement page retrieval was unsuccessful. The exact instance is the cyclic graph with adjacency differences ±1 and ±13.

**Candidate answer: 57.** The explicit set {0,5,...,270} union {4,9} dominates. The lower bound is an exhaustive, solver-free, integer-arithmetic finite certificate: any set of size at most 56 would imply a closed walk of length 271 in a binary-window transition graph, of nonnegative cost at most nine. It has a run of 30 cost-zero edges; exactly 855 starting states survive that forced run. A complete exact-length two-sided budget-four search excludes all possible completions.

- [Proof with exhaustive recurrence and bridge lemma](im-results/proof-agent28.md)
- [Standalone C++17 checker](sims/cert.cpp)
- [Local output](im-results/cert-output-agent28.txt)
- [Agent 13 independent review](im-results/review-agent13.md), [independent C++17 forward search](sims/review-agent13.cpp)
- [Candidate catalog](../../results/candidate-solutions.md#entry-circulant-271-13-agent28)

Scope: exact specified finite instance only. The saved TheoremDB listing labels the instance Open but also records an earlier submission whose content is inaccessible. Bounded prior-art search found no earlier published answer; priority remains on hold. Nearby instances with known general formulas are not claimed.
