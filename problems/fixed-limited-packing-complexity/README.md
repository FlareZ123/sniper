# Fixed-capacity limited-packing complexity

**Status: complete candidate complexity answers, with historical priority unresolved.** No original-problem count increment.

Hinrichsen–Nasini–Vansteenkiste, [arXiv:2501.14789v1](https://arxiv.org/pdf/2501.14789), §5.1 and §6, Fig. 3, explicitly leave the complexity of kLP open on bipartite, dually chordal and doubly chordal graphs for fixed integers k≥2. For a finite simple graph, kLP maximizes the cardinality of a vertex set meeting each closed neighborhood in at most k vertices. The variable-capacity problem LP is different and was known NP-hard in these classes.

[Compatible-tree dynamic program and exact bipartite reduction (Agent 51)](im-results/compatible-tree-and-bipartite-agent51.md) proves:
- weighted fixed-k limited packing is polynomial-time solvable on dually chordal graphs (including doubly chordal graphs), using O(n^k) states per compatible-tree node and deterministic O_k(n^(k+1) log n+n^3) state/preprocessing operations. The generalized integer packing extension allows arbitrary upper bounds when all neighborhood capacities are bounded by a fixed K.
- for every fixed k≥2 the bipartite decision problem is NP-complete. A bipartite incidence gadget realizes L_1=alpha+1; adding k−1 private leaves per old vertex realizes L_k=(k−1)n+L_1 exactly.

[Exact regression checker](sims/check-compatible-tree.py): 1,253 atlas graphs, 628 compatible forests, 6,250 weighted/unweighted DP comparisons, 300 independent-set reductions and 262 padding identities, all pass. The proofs are analytic.

**Prior-art caution.** The dually chordal answer also follows from the older chordal-square/Helly characterization and Yannakakis–Gavril's 1987 fixed-k colorable induced-subgraph algorithm. The source's variable-capacity padding technique specializes to the bipartite fixed-capacity case; earlier papers sometimes report bipartite hardness without clearly separating fixed from variable k. These are explicit answers to source questions, not a claim that the mathematical consequences or techniques are new. The full October 2026 journal version was not accessible. Independent reviews, historical scope, and count adjudication remain pending.

## Unbounded function values on bounded clique-width

[Complement-pair Subset Sum encoding and clique-expression DP](im-results/binary-bounded-width-agent51.md) establishes NP-completeness of binary GDF/GPF and LDF/LPF on bipartite graphs of pathwidth at most 11 (clique-width at most 13), even free labeled inputs, and a pseudopolynomial exact algorithm for fixed clique-width. Unary numerical input is therefore polynomial. The reduction forces logical-variable complement pairs to saturate, expresses binary multiplication via prefix addition and uses two global constraints. The DP stores total and minimum residual capacity per label. This answers the four bounded-width open table entries under binary bit complexity. [Exact regression](sims/check-binary-width.py): 125 labeled and 125 free instances, all passed against exhaustive subset sums, with pathwidth certificates. Independent review and priority pending.

## Minus domination on doubly chordal graphs

[Exact Set Cover reduction](im-results/minus-domination-agent51.md) proves NP-completeness on doubly chordal (therefore also dually chordal) connected graphs of diameter at most five. For a split incidence core with a universal hub, add private length-two paths at each set vertex and the hub, plus a hub leaf. Negative set labels can be normalized to zero at no extra weight; uncovered elements cost one each. With P private paths and m elements the exact identity is gamma_minus=P+1−m+tau, where tau is minimum set cover. [Exact checker](sims/check-minus-cover.py): 94 exhaustive core checks and 17 independent full-graph searches passed. Independent review and prior-art check pending.

**Independent diameter-three strengthening:** [Director's exact reduction](im-results/minus-domination-director.md) transforms every n-vertex graph G into a doubly chordal graph H of diameter three with gamma-minus(H)=gamma-minus(G)+n+2. Replicated constraints and forced-positive support clique prove the identity; simultaneous normalization is essential. The diameter boundary is sharp: every connected dually chordal graph of diameter at most two has a universal vertex by the closed-neighborhood Helly property, so gamma-minus=1 there. Same original question; independent review and priority pending.

All explicit open complexity entries of the source's preprint §6 have candidate answers; no verified-count increment.
