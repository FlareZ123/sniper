# Exact planar radius-two extremal separator number (Agent 2)

Date 2026-12-11. Author-level new companion theorem. The earlier [independent review and treewidth correction](residual-half-treewidth-agent2.md) established the upper bound and the order-14 lower exclusion; this result resolves its all-order radius-two question.

**Theorem.** For finite simple connected planar graphs of radius exactly two, the maximum well-splitting number (rounded residual-half convention) equals seven. A literal 18-vertex triangulation attains it. The smallest order of an attaining graph lies between 15 and 18; minimality at 18 is not claimed. For radius one the exact maximum is four by the apex 3-sun.

## Upper bound, all orders

The [bag lemma](residual-half-treewidth-agent2.md) proves s_w<=tw+1, in fact for strict residual half. The standard planar radius bound tw<=3r suffices (e.g. Lemma 6, "Treewidth, Circle Graphs, and Circular Drawings", SIAM J. Discrete Math. 38(1), https://discovery.ucl.ac.uk/id/eprint/10189634/1/circle_graphs_SIDMA.pdf).

For completeness, the short direct derivation: augment a connected planar graph on at least four vertices to a sphere triangulation without adding vertices. Distances from its original center cannot increase. Let T be a breadth-first tree from the center. The dual edges of non-T primal edges form a dual spanning tree T*. For each face f take the bag that is the union of the three T root paths to its vertices. Every edge is covered. For a vertex x the bags containing it correspond precisely to faces incident with a descendant of x in T. Contract the entire descendant tree T_x to one vertex; the faces incident to that vertex are connected by their cyclic incidences across edges. All those incidences use non-T edges, except possibly the single tree edge from x to its parent. Removing this at most one cyclic incidence leaves the faces connected in T*. Contraction of tree edges preserves the face set (possibly with degenerate boundary walks), so this proves the required running-intersection property in the original bags. Every bag has at most 1+3r vertices, since each root path has at most r nonroot vertices. Thus tw<=3r. Orders <=3 are trivial. Apply the bag lemma for s_w<=3r+1, giving seven at r=2.

## Explicit lower witness

Vertices 0,...,17; bit j in the i-th integer denotes edge ij. The adjacency masks are:

    [132342,131097,8545,215346,43,285,9733,164865,10284,
     42048,33473,28936,124928,39748,71688,210560,184328,98443]

The graph is simple, symmetric and connected, with 48 edges. Here is an explicit oriented triangular face list, giving a proof of planarity rather than reliance on a drawing routine:

    (0,17,1),(0,7,17),(0,10,7),(0,6,10),(0,2,6),(0,5,2),
    (0,4,5),(0,1,4),(1,3,4),(1,17,3),(2,13,6),(2,8,13),
    (2,5,8),(3,5,4),(3,8,5),(3,11,8),(3,14,11),(3,16,14),
    (3,17,16),(6,9,10),(6,13,9),(7,15,17),(7,10,15),(8,11,13),
    (9,15,10),(9,13,15),(11,14,12),(11,12,13),(12,16,15),
    (12,14,16),(12,15,13),(15,16,17).

Each directed edge occurs in exactly one oriented face; every vertex link is a single cycle; the face triples are distinct; the complex is connected. These finite incidence statements are independently verified by the standard-library Python script [radius2_sharp.py](../sims/radius2_sharp.py). Thus the oriented triangles glue to a connected closed orientable surface, with Euler characteristic 18-48+32=2, hence a sphere by the classification of closed surfaces. This establishes planarity. The graph is reachable within two steps from 17 (neighbors 0,1,3,7,15,16), and no universal vertex exists. Hence radius exactly two.

Deleting S={0,1,3,9,10,11,13} leaves anticomplete shores {2,4,5,6,8} and {7,12,14,15,16,17}, sizes five and six. Therefore s_w<=7.

For the converse it is enough to exclude size-six deletions by rounded-half padding. There are exactly 18 choose 6 = 18,564 such deletions, each leaving 12 vertices, hence allowed component size six. The independent Python replay computes every connected component by exact integer BFS for all 31,180 subsets of size zero through six (1,18,153,816,3060,8568,18564; sum 31,180) and finds an oversized component in every case. The finite proof is also kernel-checked at the semantic level as follows.

## Compact connected-set certificate, fully kernel checked

[RadiusTwoSharp.lean](../sims/RadiusTwoSharp.lean) contains a family of 143 connected seven-vertex subsets, encoded by bitmasks, all checked by ordinary kernel reduction. A recursive Boolean cover test excludes a six-element transversal of the family: for each next vertex the recursive exclusion branch leaves the family unchanged; the inclusion branch discards every family member containing that vertex. At the six-deletion leaf a nonempty family is required. The test visits every six-subset and does not rely on an external solver. The theorem cover_sound proves by induction on a sublist representation of a deletion set that the successful test supplies a family member disjoint from that set.

The theorem reach_sound proves the bit expansion implies actual alive reachability, using an inductive AliveReach predicate for graph paths avoiding the deleted list. Thus the disjoint seven-set lies in an actual residual connected component, not merely an artifact of a numeric mask. The theorem no_six_wellSplitting quantifies over every six-element sublist of the full sorted vertex list, rejecting the semantic residual-half condition. Every six-subset has exactly one such representation. The padding lemma proves exclusion of all smaller deletion sizes. Theorem wellSplitting_cut proves the semantic upper bound for the explicit seven-deletion cut. Radius and graph symmetry are also kernel checked.

Lean 4.36.0-rc2: all ten printed axiom reports contain only propext, Quot.sound, and Classical.choice. No sorry or native_decide. Local full module passed in 16.49 seconds. The topological embedding and general tree-decomposition arguments remain conventional mathematical proofs, not Lean formalizations.

## Discovery method and remaining frontier

An exact local score counted balanced size-six deletions. Starting from a triangular lattice disk of side six plus its exterior apex, legal face flips constrained to radius two found a 29-vertex score-zero witness. Alternating edge contractions (suppressing duplicate edges), triangulation, and radius-two legal flips reduced order through 24,23,22,21,20,19,18. The final literal certificate is independent of the randomized search and requires no search reconstruction. No smaller witness found in this run; prior complete order-14 census excludes orders <=14. This is a new sharp companion, not another solution count for original AutoGraphForge touch 28 (whose priority remains HOLD/direct prior implication).

**Subsequent A2 theorem:** [uniform three-arm/rail construction](radius-all-sharp-agent2.md) attains 3r+1 for every r>=1, also attaining sharp r-outerplanar maximum 3r without its apex. This resolves the general-radius frontier; the 18-vertex witness here still gives a much smaller radius-two graph. Independent review of this new theorem and scoped external priority remain pending.
