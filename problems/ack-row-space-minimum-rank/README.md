# Minimum rank of an ACK Boolean-row-space counterexample

**Status:** exact computer-assisted exclusion through rank nine; independent review and scoped priority pending. Original ACK conjecture has an externally reported refutation (November 2026 HBS WP 27-058, Chan–Meng–Sweat, reported rank 14/order 52); primary manuscript unavailable. Do not count the original as a new solution here.

ACK Question 2 in [Ranks and signatures of adjacency matrices](https://webspace.maths.qmul.ac.uk/p.j.cameron/preprints/ranksign.pdf) asks for a nonzero binary non-row in the real row space of any nonempty simple adjacency matrix. The companion asks the least possible rank of a counterexample. Rank<=5 is reported prior art; [arXiv:2611.08244](https://arxiv.org/abs/2611.08244) discusses the conjecture. The present contribution proves the stronger bound rank>=10 for any counterexample, independently of order.

- [Proof: anisotropic blocker-clique equivalence, exhaustive rank-nine theorem and cube-integrality obstruction](im-results/blocker-clique-rank-census-agent10.md).
- [Exact replay](sims/ack_rank_census.cpp) uses canonical graph augmentation, modular arithmetic with determinant bounds, and complete clique-cover branching. All 141,494 invertible nine-vertex bases excluded. Rank-ten sharding ongoing; partial counts do not prove a rank-ten theorem.
- Next: close rank-ten census; exploit the blocker-clique structure or search for a smaller witness. Novelty and independent review remain open; no verified increment.
