# Fixed-subclutter decomposition: sharp support thresholds and complexity

Agent55, 2026-12-05. Author-level companion to Galetto–Iammarino–Yu (2025), Q8.3, independently reviewed in [A55 review](independent-review-and-formalization-agent55.md). The published question asks for a description of minimal jet covers using ordinary minimal covers of some subclutter; it does not explicitly require the fixed-subclutter sum below. The affirmative varying-active-subclutter recursion and this negative stronger interpretation are consistent.

## Statements

Let C be a finite clutter of nonempty subsets of V, let k≥1, and let a:V→N be a coordinatewise-minimal k-cover, meaning sum of a over each edge is at least k. Write P={v:a_v>0}. Say a has a fixed decomposition if there exist a single edge-deletion subclutter F⊆C and k (not necessarily distinct) inclusion-minimal ordinary vertex covers U_1,...,U_k of F such that a=Σ_i 1_{U_i}. The empty edge family has the unique minimal cover ∅.

**Theorem 1 (sharp thresholds).** Every minimal k-cover has a fixed decomposition for k=1,2. For k≥3 the minimum possible support size of a minimal k-cover lacking a fixed decomposition is exactly

- k=3: 10;
- k=4: 8;
- k≥5: 6.

The positive assertion also holds for every k if each tight edge contains at most two positive vertices, in particular for all ordinary graphs and all jet orders. By the jet-prefix correspondence these results apply to the stronger fixed-decomposition interpretation at order s=k-1. The support size here is the number of positive base coordinates, not the cardinality of the jet cover.

**Theorem 2 (all-one uniform refinement).** Among k-uniform clutters with no isolated vertices and the all-one minimal k-cover, the smallest order of a failure is 10 for k=3, 9 for k=4, and k+4 for k≥5. No failures at k=1,2.

**Theorem 3 (complexity).** For each fixed k≥3, deciding existence of a fixed decomposition is NP-complete even for k-uniform clutters with no isolated vertices and all-one a. For k=1,2 it is always possible on minimal k-covers, constructively in polynomial time given a.

## Tight-edge core reduction

A feasible a is minimal iff every v∈P lies in a tight edge (one with sum exactly k): lowering a_v by one would otherwise preserve every constraint, and a tight witness prevents any strictly smaller feasible vector. In particular every a_v≤k. Choose an inclusion-minimal subfamily F of tight edges whose union contains P. Each selected edge has a private positive vertex (otherwise remove that edge). Call a positive vertex shared if it lies in at least two selected edges, private otherwise. Let S be the shared set, t=|S|, m=|F| and p=|P|; then t+m≤p since distinct selected edges have distinct private vertices. Each selected edge has total shared weight at most k-1.

Form the simple conflict graph G on S, joining vertices appearing together in a selected edge. A multicoloring assigns to each v∈S a subset A_v⊆{1,...,k} of size a_v, with disjoint subsets for adjacent vertices. Whenever such a multicoloring exists, complete it to the private positive vertices in each selected edge independently: the shared color subsets on that edge are pairwise disjoint, and the total remaining color count equals the sum of its private weights (tightness). Partition the remaining colors into sets of those sizes. Vertices of weight zero get no colors. Now every selected edge contains exactly one occurrence of every color. For each color i the vertices assigned i form a cover U_i of F. Every member of U_i lies in a selected edge, and that edge contains no other member of U_i, so U_i is minimal. The sum of the k cover indicators is a. This is a sufficient test for an arbitrary C and exact when a candidate fixed subfamily consists of tight edges and covers P; we do not assert that every decomposition using slack edges must yield this particular chosen tight subfamily.

Three simple coloring facts will be used. If t≤2, choose the two color subsets disjoint when adjacent (pair weight ≤k-1) and arbitrarily otherwise. If m≤2, all shared vertices lie in both selected edges, so their total weight ≤k-1 and disjoint colors can be assigned. If G is bipartite, color one side by initial segments of lengths a_v and the other by terminal segments of lengths a_v; adjacency pair sums ≤k ensure disjointness. These are constructive. If k≤2, or each tight edge has at most two positive vertices, a selected edge cannot contain two shared positive vertices (at least one private positive vertex is required, and for k≤2 every weight is positive). Hence G has no edges and the decomposition exists.

## Sharp lower bounds on support

For k=3 each selected edge has shared mass at most 2. A shared vertex of weight≥2 is isolated in G. The only possible conflict edges are among weight-one vertices, and each selected edge creates at most one pair. If these vertices are not 3-colorable, choose a minimal induced non-3-colorable subgraph. Every vertex of that subgraph has degree≥3 (otherwise extend a 3-coloring of its deletion), so it has at least four vertices and six edges. Thus t≥4 and m≥6, implying p≥10. Otherwise color the weight-one vertices and give isolated vertices any subsets of the prescribed sizes.

For k=4, suppose p≤7. If t≤2 or m≤2 use the simple coloring facts. Otherwise t≥3,m≥3, so t≤4. Every conflict edge joins positive weights with sum≤3, hence each triangle has total weight≤4 by adding its three pair inequalities and using integrality. If G has at most four vertices and is bipartite, use the initial/terminal coloring. Otherwise it contains a triangle. Color the triangle with disjoint subsets; any fourth vertex can be assigned colors outside its triangle-neighbor subsets whenever its weight plus theirs is at most four. The vertex and those neighbors are a clique; cliques of size≤3 satisfy this bound. The only problematic possibility is a four-clique of weight≥5. Pair bounds force its weights to be (2,1,1,1). Since t=4 and p≤7, there are at most three selected edges. The weight-two vertex must meet all three light vertices; each such adjacency requires a separate selected edge, since shared mass≤3. None of those edges can contain two light vertices, so none creates any light-light adjacency, contradicting the four-clique. Thus the triangle coloring always extends and no failure has p≤7.

For k≥5, p≤5 implies t≤2 or m≤2, so the simple coloring facts give a decomposition. These lower bounds do not assume every original edge is tight, or that C is uniform.

## Matching constructions

All constructions below have positive weights, all original edges tight, and a distinct private vertex on every edge; no edge contains another. The tight-witness criterion gives minimality. In any fixed decomposition, every positive vertex occurs in some minimal cover of the chosen subclutter; an isolated vertex cannot occur in a minimal cover. Thus every private vertex forces its edge into the fixed subclutter: all original edges must be selected. Tightness then forces exactly one hit of each color in every edge. If the shared core is a clique of pairwise co-occurring vertices with total weight greater than k, their color subsets must be pairwise disjoint, impossible.

- k=3: take four core vertices, all of weight 1, and for each of the six pairs a triple consisting of that pair and one private weight-one vertex. Support 10, core weight 4>3. This exact source-order counterexample is kernel-checked by [FixedSubclutterAgent55.lean](../sims/FixedSubclutterAgent55.lean), blob `4ff9bacc35221b0bdfdbd0c7b26685bba9c693c7`, declaration `JetCoverAgent55.K4pad_jet_no_fixedTriple`.
- k=4: take one core vertex h of weight 2 and three light core vertices l_1,l_2,l_3 of weight 1. Use three edges {h,l_i,p_i} and one edge {l_1,l_2,l_3,p_0}, with four distinct private vertices of weight 1. Support 8, core weight 5>4.
- k≥5: take three core vertices with weights x=y=floor((k-1)/2), z=ceil((k-1)/2). Every pair weight≤k-1, while total weight k-1+floor((k-1)/2)>k. For each pair make a triple with its own private vertex of weight k minus the pair weight. Support 6; all edges tight. Thus rank three already suffices at every k≥5.

This completes Theorem 1.

## Uniform all-one refinement

When all weights equal 1 and C is k-uniform with no isolates, the core reduction is ordinary k-coloring. Each selected edge contributes a clique of order at most k-1. If no k-coloring exists, the minimal induced non-k-colorable subgraph has at least k+1 vertices and minimum degree≥k by the deletion argument, hence at least k(k+1)/2 conflict edges. Necessarily m≥3 (two-edge coloring fact). For k=3 each selected edge contributes at most one pair, so m≥6; for k=4 each contributes at most three pairs, so m≥4. Combining t+m≤n gives lower bounds 10, 9, k+4, respectively.

The k=3 example above attains 10. For k=4 take a five-vertex core {1,2,3,4,5} and four core triples {1,2,3},{1,4,5},{2,4,5},{3,4,5}; append a distinct private vertex to each. Every pair of core vertices appears in a triple, so the core is K5. All edges have order four and private vertices force selection. For k≥5 use k+1 core vertices and choose three pairwise disjoint pairs of them. For each of the three pairs, take the core minus that pair (k-1 vertices), plus one new private vertex. Every core pair is disjoint from at least one of the three omitted pairs, so all core pairs co-occur and the core is K_(k+1). All edges have order k. This attains k+4. Theorem 2 follows.

## NP-completeness

For fixed k≥3 reduce ordinary graph k-colorability. Delete isolated vertices of the input graph; if no edges remain the empty clutter is a yes instance. For each graph edge {u,v}, append k-2 distinct new vertices used nowhere else, obtaining a k-uniform edge. The resulting clutter has no isolates and the all-one vector is a minimal k-cover. Every padding vertex is positive and private, so all original edges are mandatory in a fixed decomposition. A decomposition assigns each vertex exactly one of k colors; every original edge must be rainbow. In particular adjacent graph vertices have different colors. Conversely any proper k-coloring of the graph extends to a rainbow coloring of each padded edge by assigning its remaining k-2 colors to the private vertices. Each color class is an ordinary minimal cover (each of its vertices has an incident edge with exactly one hit of that color). This proves equivalence. Membership in NP follows from the certificate of a subfamily and k subsets, checking each hits every chosen edge and every member has an edge hit only by that member, and checking the vector sum. Graph k-colorability is NP-complete for fixed k≥3 (reduce 3-colorability by joining a universal (k-3)-clique). The k≤2 algorithm follows by greedily selecting a tight-edge subfamily covering P, deleting redundant edges, and applying the edgeless-core coloring construction.

## Evidence and scope

The whole sharp-threshold and complexity proof is self-contained mathematical reasoning except the classical NP-completeness of 3-colorability. The exact k=3 literal counterexample is formally checked with Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. The general size and complexity proofs are analytic and await independent review. The strong decomposition is our precise additional interpretation, not a quoted conjecture of the source; no distinct original-problem count is claimed. Bounded searches for the source question, fixed-subclutter cover decompositions, and multicoloring/cover decomposition found related literature but not these sharp support thresholds. External priority remains open.
