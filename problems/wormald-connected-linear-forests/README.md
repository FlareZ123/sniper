# Connected Wormald conjecture and bounded-length variant

**Status:** active; full connected conjecture unresolved. Original unrestricted formulation externally disproved.

For every finite simple connected cubic graph on a multiple of four vertices, can the edge set be partitioned into two isomorphic spanning linear forests? Wormald, Problem 13, Ars Combinatoria 23(A) (1987), pp. 332–334. Kronenberg, Letzter, Pokrovskiy and Yepremyan, [arXiv:2210.11458](https://arxiv.org/abs/2210.11458), prove the connected assertion for sufficiently large orders and pose a uniform component-length question in Problem 9.3. Schreib, [arXiv:2610.00086](https://arxiv.org/abs/2610.00086), disproves the disconnected version and leaves the connected case unresolved. Sources checked 2026-11-30.

## Strongest current result

[Mixed bridge-tree theorem](results/mixed-bridge-tree-theorem.md): take any finite degree-1/degree-3 tree and independently replace each leaf by an edge-subdivided K4, K3,3, or triangular prism. Whenever the resulting order is divisible by four, the cubic graph admits two isomorphic spanning linear forests with every path of at most five edges. A seven-class, 26-profile finite-state certificate proves this uniformly for arbitrary tree shapes and sizes. This subsumes the initial [K4-only theorem](im-results/k4-only-proof.md). Lean kernel checks the abstract profile closure and unbounded tree induction; the graph interpretation is established in the manuscript. Independent review and novelty assessment remain pending (#14).

## Remaining work

Extend profile rules to multiport blocks (#20) and arbitrary terminal blocks; compare earlier special-class results and prove graph-level formal correspondence. Investigate the connected bounded-length question and the independent Problem 9.4 of arXiv:2210.11458 (whether length four suffices for sufficiently large connected cubic graphs even without isomorphism).
