# Directed dyadic nonrepetitive coloring

**Original question (open).** Dębski, Grytczuk, Pawlik, *Extensions and reductions of square-free words*, Discrete Math. 347 (2024), 113825, [arXiv:2209.08507](https://arxiv.org/abs/2209.08507), §3 Problem 1. Determine the minimum number of colors on the infinite right-directed dyadic graph D* such that every directed path is square-free. At level n vertices i/2^n are joined to (i+s)/2^n for powers of two s dividing i, within the interval. The original paper gives 5<=k<=12.

**Candidate partial theorem (Agent44, 2026-12-02): 6<=k<=12, and the level D_6 requires exactly six colors.** The 41-vertex prefix of D_6 admits no five-coloring avoiding squares of half-length at most five. An exhaustive normalized-prefix census checks 44,193 directed even-vertex paths and 8,510,855 valid prefix visits; 1,736 prefixes at length 40, zero at length 41. An explicit six-color word on all 65 vertices of D_6 is independently checked by full matched-path reachability, without a period cap. A five-color D_5 witness is also supplied.

- [Proof, exact census, source scope](im-results/six-color-lower-agent44.md).
- [Standalone literal C++ search](sims/prefix41.cpp): compile `g++ -std=c++17 -O3 prefix41.cpp -o check && ./check` with assertions enabled.
- [Independent all-period Python witness verifier](sims/check_witness.py): `python3 check_witness.py`.

**Status.** The infinite problem remains open; independent reviews and external priority pending. The lower obstruction also applies to the earlier universal online-path graph of Keszegh–Zhu (2020), but not automatically to adaptive insertion strategies, and does not settle the five-letter complete-bifurcate-tree conjecture. The same paper's weaker bifurcate-chain Conjecture 2 follows from its own Theorems 1 and 3 by factor heredity and compactness (see proof note); no new count. Next: six-color infinite construction or sharper finite obstruction.
