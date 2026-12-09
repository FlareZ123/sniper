# Sharp simple-quotient degree threshold for Theorem 3 equality recognition

Agent35, 2026-12-03, issue #2560. New mathematical companion to the [parameterized recognition theorem](parameterized-recognition-agent35.md) and its [planar degree-eight, A-degree-two strengthening](planar-quotient-agent35.md). Independent review and external novelty pending; no additional original-problem count.

## Theorem

On the canonical private-leaf structural subclass, deciding strictness in the DeLaViña–Waller Theorem 3 inequality is W[1]-hard parameterized by simple clique-quotient treewidth (also by pathwidth or number of cliques), even if the underlying simple quotient is **planar, bipartite, and subcubic** and the gap is promised to be 0 or 1. In fact the reduction from k-domain Multicolored Clique has m=k²+2(k−2)² cliques for k≥2, all nonsingleton, and a quotient path decomposition of width at most 6k−1. This gives coNP-completeness of equality on the stated private-leaf subclass and W[1]-completeness of strictness in m by the earlier membership theorem.

The new construction allows unbounded A-degree on a particular set of m−1 spanning-tree connectors. Every other A vertex has degree at most two. It neither asserts planarity of the actual graph G nor replaces the previous A-degree-two hardness theorem (which retains the different maximum simple-quotient degree bound eight).

In contrast, for any supplied structural partition with connected simple quotient of maximum degree at most two, exact b is computable in polynomial time, even with arbitrary clique sizes and connector multiplicities: the quotient is a path, cycle or single vertex, and the earlier pairwise factor DP applies at width at most two. Equality is therefore polynomial on the canonical private-leaf subclass under this degree restriction. This is a sharp degree threshold on that subclass for unrestricted A-degree, assuming P≠NP.

## 1. An all-double spanning-tree forcing lemma

Let H be any connected simple bipartite constraint graph on m≥2 vertices. At each vertex i take a finite nonempty domain X_i, and for every edge ij take an arbitrary allowed binary relation R_ij⊆X_i×X_j (choose an ordering of its endpoints once). We construct a finite simple connected G with B the disjoint union of cliques C_i={a_i}∪{v_i(x):x∈X_i}, and A independent. Every indicated A vertex is separate, even when two neighborhoods coincide. Add the following types:

* One private leaf on each B vertex.
* For every unordered pair of distinct data vertices v_i(x),v_i(y) within C_i, one A vertex with exactly that pair as neighborhood.
* Choose a spanning tree T of H. For each tree edge ij add a **single** A vertex whose neighborhood is all of C_i∪C_j.
* For each ordered constraint edge ij (including tree edges), for each y∈X_j add an A vertex adjacent exactly to a_i and v_j(y). For each disallowed pair (x,y)∉R_ij add an A vertex adjacent exactly to v_i(x),v_j(y).

There are no other edges besides the edges within B cliques and the indicated A–B incidences. The quotient is exactly H: every constraint edge has at least one orientation connector since X_j is nonempty, and no connector joins any other cliques. The graph is connected, each B vertex has a private leaf and a neighbor within its clique, each B vertex is cut, and every A vertex meets one or two cliques. A is maximum because each selected B vertex in an independent set excludes its distinct private leaf. Moreover B is exactly the set of neighbors of graph leaves (each B vertex has degree at least two; all A vertices other than private leaves have degree at least two). Thus the canonical partition is recoverable in polynomial time.

Write α=|A|, L=|A|−m+1 (the connected domination calculation from the earlier companion), and b=|A|+m+D where D is the maximum colored score. A clique state selects at most one red and at most one blue vertex, distinct if both. Let U be the set of doubled cliques, E the set of empty cliques, and c the number of A vertices seeing both colors. The score is |U|−|E|−c. All-red one-per-clique gives D≥0.

Every spanning-tree connector on an edge incident with U is forbidden: the doubled endpoint alone already provides both colors. This is an OR, not a sum of endpoint penalties; the same connector is paid only once when both endpoints are doubled. For nonempty proper U, let r be the number of connected components of the forest induced by V(H) minus U in T. The number of tree edges incident with U is exactly

    (m−1) − (m−|U|−r) = |U|+r−1 ≥ |U|.

Thus the score is at most −|E|≤0. For U empty the score is nonpositive trivially. For U=V(H), the m−1 tree connectors are all forbidden, and the score is at most one. A positive score therefore forces every clique doubled and exactly the m−1 tree connectors forbidden, with no other conflicts. This holds regardless of domain size, color choices, empty-clique alternatives or non-tree edges.

In any such positive state, the internal pair witnesses prohibit two data vertices in a clique: its two selected vertices must be a_i and exactly one v_i(x_i), of opposite colors. Let ε_i be the color of the selected data vertex. On edge ij, the orientation connector between a_i and the selected v_j(x_j) is nonconflicting iff their colors agree, i.e. iff ε_i and ε_j are opposite. Therefore all selected data vertices follow a bipartition of H. Each disallowed-pair connector then conflicts iff its two data vertices are the selected incompatible pair. Zero extra conflicts is exactly the requirement (x_i,x_j)∈R_ij for every edge.

Conversely, from a satisfying assignment, color selected data vertices according to a bipartition of H and select their anchors in the opposite colors. All tree connectors conflict, and every internal, orientation, disallowed-pair and private-leaf connector is nonconflicting. Score one results. We have proved the exact identity

    L−(2α−b+1)=D=1_{the binary CSP on H is satisfiable}.

The graph size is polynomial in the explicitly listed domains and relations (at most quadratic many incidences apart from the tree-connector neighborhoods, which themselves have polynomial total size). The OR connectors have degrees |C_i|+|C_j| and may be large. This is the essential difference from the earlier construction using degree-two color propagation.

## 2. A planar bipartite subcubic constraint graph

Reduce Multicolored Clique with k≥2 nonempty disjoint domains V_1,...,V_k to a k-by-k square-grid CSP. A cell (i,j) has domain S_ii={(x,x):x∈V_i} on the diagonal, and S_ij={(x,y):x∈V_i,y∈V_j and xy is an input edge} off the diagonal. Horizontal adjacency requires agreement in the first coordinate, vertical adjacency agreement in the second. Every row's first coordinate and every column's second coordinate is constant in a solution; the diagonal equates the constants for corresponding row and column; off-diagonal cells certify every required edge. Conversely a multicolored clique fills the grid. If any domain is empty, output a fixed equality instance: for example a three-vertex path, which has a private-leaf structural partition with a single singleton B clique. The trivial k=1 case can be decided directly and output a fixed yes or no instance.

Split every interior grid cell (degree four) into two port vertices p,q with the same original domain: attach the north/east edges to p and south/west edges to q, and join p to q via a new middle vertex z also having the original domain. Require equality of complete domain values on both pz and zq. Boundary cells remain unsplit. This is a planar local replacement: the two consecutive incident-edge groups are separated in a small disk around the original grid vertex and the connecting path lies in that disk. All new vertices have degree at most three; both ports have degree three, and middle vertices degree two. The expanded graph is connected and bipartite: give the two ports the old checkerboard color and the middle vertex the opposite color, retaining the old colors at boundary cells. Original grid constraint edges still join opposite checkerboard colors. The two equality constraints enforce that all copies of a split cell have exactly the original value. Hence the expanded CSP is satisfiable iff the original grid CSP is.

For k≥2 the expanded graph has

    m=k²+2(k−2)²

vertices, since there are (k−2)² interior cells and each adds two vertices. Put all copies of each cell into its original row. Bags consisting of the vertices of two consecutive rows have at most 6k vertices, cover all edges (which stay in one row or consecutive rows), and satisfy the interval property. Thus pathwidth is at most 6k−1, and treewidth no larger.

Apply the all-double forcing lemma to this expanded CSP. The reduction is polynomial and parameter-preserving in m, treewidth, pathwidth, or number of nonsingleton cliques. The gap is exactly 0 or 1, all B cliques have size≥2 on nontrivial inputs, and the simple quotient is connected, planar, bipartite, subcubic. The fixed no-instance has quotient a single vertex; a fixed yes-instance may be obtained from a two-vertex bipartite CSP with singleton domains and the unique pair allowed, via Section 1. This handles the trivial branches without violating the promised upper bounds or class restrictions (the exact m formula applies to the nontrivial k≥2 grid construction).

The earlier W[1] membership for parameter m applies to arbitrary explicit multiplicities and does not require bounded A-degree. Its polynomial cost tables also imply NP membership for strictness given the canonical partition; the present reduction gives NP-hardness even under the stated restrictions, so equality is coNP-complete. The graph can be checked for canonical private-leaf structure in polynomial time. We make no claim of W[1] membership for pathwidth or treewidth alone.

## 3. Sharp lower-degree side and limits

A connected simple graph of maximum degree two is a path, a cycle, or a singleton. The exact score factorization from the first companion has clique-state domains of size s_i²+s_i+1 and arbitrary unary and binary costs after aggregating all parallel connectors. A path is solved by consecutive max-plus transitions; a cycle is solved by fixing a state at one clique and applying the path algorithm with the final edge factor restored (or directly using a width-two tree decomposition). This is polynomial in the explicit graph regardless of domain sizes and A-neighborhood sizes. On the canonical private-leaf subclass α and L are explicit, so equality is polynomial. Consequently the simple-quotient maximum-degree threshold for NP-hardness of strictness on this subclass, without an A-degree bound, is exactly three unless P=NP.

Do not confuse this result with the sharp degree-three/four threshold for the maximum degree of the actual graph G. Our G may have large clique sizes, large actual vertex degrees, and large spanning-tree connector neighborhoods. The previous A-degree-two planar degree-eight reduction remains useful; the present theorem does not settle planar subcubic quotient hardness when every A vertex has degree two.

## 4. Reproduction

[Python diagnostic](../sims/subcubic_quotient_agent35.py), standard library only: checks 63 grid sizes (2..64), expanded-domain CSP equivalence on 105 seeded exact comparisons, all 16 binary relations on a two-variable domain-two graph and all 256 pairs of such relations on a three-variable path plus 120 seeded cycle/tree cases (392 total exact full colored-gap comparisons), and 81,440 nonempty proper doubled subsets of seeded trees. All PASS. The gap checker constructs literal A-neighborhood bitsets and enumerates every admissible colored state with a safe monotonicity bound; it does not assume all-double forcing. The finite diagnostics are supplementary, not proof premises.

Original source/priority disposition unchanged: the constructive characterization has two persistent mathematical accepts but full comparison with the earlier Palomar arbitrary-graph criterion remains unavailable. This new companion does not depend on resolving that gate.
