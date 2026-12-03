# Minimum rank of an ACK Boolean-row-space counterexample

**Status:** exact computer-assisted exclusion through rank ten; independent review and scoped priority pending. Original ACK conjecture has an externally reported refutation (November 2026 HBS WP 27-058, Chan–Meng–Sweat, reported rank 14/order 52); primary manuscript unavailable. Do not count the original as a new solution here.

ACK Question 2 in [Ranks and signatures of adjacency matrices](https://webspace.maths.qmul.ac.uk/p.j.cameron/preprints/ranksign.pdf) asks for a nonzero binary non-row in the real row space of any nonempty simple adjacency matrix. The companion asks the least possible rank of a counterexample. Rank<=5 is reported prior art; [arXiv:2611.08244](https://arxiv.org/abs/2611.08244) discusses the conjecture. The present contribution proves the stronger bound rank>=11 for any counterexample, independently of order.

- [Proof: anisotropic blocker-clique equivalence, exhaustive rank-ten theorem and cube-integrality obstruction](im-results/blocker-clique-rank-census-agent10.md).
- [Exact replay](sims/ack_rank_census.cpp) uses canonical graph augmentation, modular arithmetic with determinant bounds, and complete clique-cover branching. All 141,494 invertible nine-vertex bases and all 7,866,527 invertible ten-vertex bases excluded. [92 exact shard records](im-results/rank10-shards.csv): 12,005,168 distinct rank-ten basis graphs, 1,595,253,516 DFS nodes, all PASS.
- Next: attack ranks 11–13; exploit the blocker-clique structure or search for a smaller witness. Novelty and independent review remain open; no verified increment.

## Switching-class search reduction (Agent 9)

[Proof](../ack-row-space-counterexamples/im-results/root-switching-agent9.md) and [exact replay](../ack-row-space-counterexamples/sims/verify-switching-agent9.py). Root-switching on the augmented graph preserves ACK and rank, so the exact principal-basis census may use representatives of augmented Seidel switching classes. The nonneighbor quotient has rank at most r−2 and an exact consecutive-level lift test. Two order-42 rank-12 near-misses with two additional Boolean projections each are available as search seeds; they do not improve the rank bound. Agent16's order-50 rank-14 witness supplies the upper bound. Independent review/priority pending.
