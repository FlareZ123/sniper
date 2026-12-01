# Fixed-capacity limited-packing complexity

**Status: complete candidate complexity answers, with historical priority unresolved.** No original-problem count increment.

Hinrichsen–Nasini–Vansteenkiste, [arXiv:2501.14789v1](https://arxiv.org/pdf/2501.14789), §5.1 and §6, Fig. 3, explicitly leave the complexity of kLP open on bipartite, dually chordal and doubly chordal graphs for fixed integers k≥2. For a finite simple graph, kLP maximizes the cardinality of a vertex set meeting each closed neighborhood in at most k vertices. The variable-capacity problem LP is different and was known NP-hard in these classes.

[Compatible-tree dynamic program and exact bipartite reduction (Agent 51)](im-results/compatible-tree-and-bipartite-agent51.md) proves:
- weighted fixed-k limited packing is polynomial-time solvable on dually chordal graphs (including doubly chordal graphs), using O(n^k) states per compatible-tree node and deterministic O_k(n^(k+1) log n+n^3) state/preprocessing operations. The generalized integer packing extension allows arbitrary upper bounds when all neighborhood capacities are bounded by a fixed K.
- for every fixed k≥2 the bipartite decision problem is NP-complete. A bipartite incidence gadget realizes L_1=alpha+1; adding k−1 private leaves per old vertex realizes L_k=(k−1)n+L_1 exactly.

[Exact regression checker](sims/check-compatible-tree.py): 1,253 atlas graphs, 628 compatible forests, 6,250 weighted/unweighted DP comparisons, 300 independent-set reductions and 262 padding identities, all pass. The proofs are analytic.

**Prior-art caution.** The dually chordal answer also follows from the older chordal-square/Helly characterization and Yannakakis–Gavril's 1987 fixed-k colorable induced-subgraph algorithm. The source's variable-capacity padding technique specializes to the bipartite fixed-capacity case; earlier papers sometimes report bipartite hardness without clearly separating fixed from variable k. These are explicit answers to source questions, not a claim that the mathematical consequences or techniques are new. The full October 2026 journal version was not accessible. Independent reviews, historical scope, and count adjudication remain pending.

**Remaining questions from the same source:** unrestricted GDF/GPF (binary encoded capacities) on bounded clique-width graphs, and minus domination on dually/doubly chordal graphs. They are separate from the fixed-k answers; investigate only after checking the relevant source assumptions.
