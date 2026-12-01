# Reversible f-Critical Set

**Status:** complete candidate resolution of the explicit polynomial-kernel question in Marcilon–Silva, *Parameterized complexity of the f-Critical Set problem*, Discrete Applied Mathematics 388 (2026), 222–236, plus tight running-time bounds. Independent nonauthor review and scoped priority confirmation pending.

- [Kernel lower bound](results/kernel-lower-bound.md): no polynomial compression in solution size k unless NP⊆coNP/poly, even on bipartite diameter-four and split diameter-two graphs; also for k+vertex-cover. Polynomial parameter transformation from Set Cover parameterized by universe size. [Lean incidence equivalence](im-results/CriticalCover.lean).
- [Tight ETH complexity](results/tight-eth-complexity.md): deterministic 2^{O(k²)} input-polynomial upper bound via forced vertices, residual demand, connected stable blocks, deterministic color coding, capped-vector DP. Under ETH no 2^{o(k²)} input-polynomial algorithm even on bipartite diameter-four graphs, by square-root block grouping of bounded-occurrence SAT.
- [Exact checker](im-results/check_critical.py): 16,081 algorithm/brute comparisons, 328 Set Cover instances, 160 SAT instances and 10,200 assignment patterns.

The kernel statement is the distinct explicit original question. Running-time sharpening is a companion, not counted as another numbered question. [Source and priority](resources/source-and-priority.md).

- [Sparse graphs and approximation](results/sparse-and-approximation.md): planar bipartite subcubic NP-completeness and tight square-root ETH dependence in graph size/bounded-degree solution size; arbitrary planar parameter algorithm 2^{O(sqrt(k)log(k+1))}; connected bipartite superpolylogarithmic Min-Rep approximation barrier and logarithmic NP-hardness. Exact gadget checks in [check_sparse_approx.py](im-results/check_sparse_approx.py). Companion directions only.
