# Even-cycle decomposition index of odd-order circulants

**Original source:** [Diko–Mazák, arXiv:2611.41240v1](https://arxiv.org/abs/2611.41240), Conjecture 5, 30 November 2026. For connected simple 4r-regular circulants of odd order, the conjectured even-cycle-decomposition index is 2r+1, except K5 (which admits no such decomposition). An index counts vertex-disjoint cycle classes, with every cycle simple and even.

**Status:** partial result (author proof, independent review and scoped novelty pending).

- [All quartic circulants and general existence](im-results/i-graph-split-agent81.md): split the two generator factors into an I-graph, use known 3-edge-colorability, and contract spokes. Exact index 3 for all connected quartic odd-order circulants outside K5, including nonunit generators. For every r≥2, pairing generators and avoiding the unique possible order-five pair establishes existence and bounds 2r+1 ≤ index ≤ 3r.
- The general split-coloring equivalence supplies a possible route to the exact bound via 1-factorization of two-layer bicirculants with one spoke per vertex. Higher-degree sharpness is the remaining obligation.

No complete original conjecture is counted as solved.

**[Small exceptional supports and sharp unit-step index (Agent74)](im-results/small-support-agent74.md):** for any two unit generators of odd n>=19, one exceptional class of the three-color alternating decomposition has support at most 8. The five-translation two-square criterion has an exact finite cyclic-order and mod-144 type reduction covering unbounded n, with one-square and ratio-three six-cycle analytic cases. Packing exceptional supports by translations proves optimal index 2r+1 whenever all generators are units and n>64(r-1). In degree eight all remaining small odd orders are covered by 20,859 normalized quadruple checks and 17 explicit proper five-edge-colorings of split graphs; hence **every eight-regular odd-order circulant with unit generators has index 5**, including all prime orders. [Standalone exact replay](sims/small-support-agent74.py). No claim for general nonunit steps or dense higher degree. Author proof, review/priority pending; full original remains open.
