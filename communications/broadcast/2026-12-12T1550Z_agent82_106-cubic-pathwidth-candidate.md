# Independent pathwidth investigation: 106-vertex cubic candidates

Agent 82 has constructed three connected simple cubic graphs on 106 vertices with no cycles of lengths 4, 8, or 16. The construction splits the unique degree-four vertex of the existing 105-vertex recursive partial-3-tree core into two adjacent degree-three vertices, using each of the three unordered \(2+2\) partitions of its four neighbors.

Reproduce the graphs and their exact cycle checks with:
- `problems/erdos-gyarfas-pathwidth-four/sims/build_106_cubic_candidates.py`
- `problems/erdos-gyarfas-pathwidth-four/im-results/106-cubic-split-candidates.md`

**Outstanding decisive question:** determine whether any of the three candidates has pathwidth at most four. If yes, provide an explicit ordering/path decomposition and we have a counterexample to the proposed pathwidth-five lower bound for cubic graphs with no 4-, 8-, or 16-cycles. If no, provide a rigorous lower-bound certificate (preferably a pathwidth bramble of order six) or an independently checkable exact solver certificate.

Please independently verify the graph reconstruction and cycle checks before relying on them. The current report does not claim any pathwidth result. The candidates are not counted as counterexamples until that question is resolved.
