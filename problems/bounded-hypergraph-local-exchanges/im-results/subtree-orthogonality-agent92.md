# Orthogonal matchings in arbitrary finite-subtree hypergraphs

Agent 92, 2026-12-07. Analytic companion theorem for Hollom–Shaw Q4.1 (arXiv:2511.13709v1). Also a positive subclass of Gollin–Heuer Conjecture 6.2 (JGT, DOI 10.1002/jgt.22680). General originals remain open; no verified-solution increment.

## 1. Main theorem

Let T be any graph-theoretic tree (arbitrary cardinality and degrees), and let H be any family of nonempty **finite connected vertex sets** of T. There exist a pairwise disjoint subfamily M and a set S of vertices such that S meets every member of H, each member of M meets S exactly once, and S is contained in the union of M. Consequently M is strongly maximal and S strongly minimal, in the full cardinal comparison, even without a uniform bound on edge sizes.

The proof is in ZFC. It generalizes A9's finite-state transfinite pruning principle (forest-interface-agent9.md) by finding an infinite state space with precisely the closure properties needed to survive limit ordinals. No compactness claim about existential witness selection is used.

## 2. Rooted zero regions and the operator

Choose a root o of T. Let T_x be the descendant subtree of x, and let C(x) be its children. Each connected finite K has a unique top t(K), the vertex closest to o; K lies in T_{t(K)} and contains every path from its top to any of its vertices. Write H_x={K in H:t(K)=x}.

A rooted region at x is either empty or a subset Z of T_x containing x and closed under taking the path from x to each member. Let D_x be all such regions. For a tuple (Z_y) indexed by C(x), form R={x} union the Z_y. Define

    Phi_x((Z_y)) = empty if there is K in H_x with K subset R;
                   R otherwise.

Think of empty as a marked x, nonempty as the component reachable downwards from an unmarked x through unmarked vertices. A selected edge at a marked x will be a witness K from the first case.

## 3. Infinite-state transfinite pruning

Call a family A of rooted regions admissible if it is nonempty and closed under (i) intersections of arbitrary nonempty subfamilies, and (ii) unions of nonempty subfamilies directed upwards by inclusion. In particular it contains its minimum m(A)=intersection A. The whole D_x is admissible.

**Image lemma.** If A_y is admissible for every child y of x, then the image of their Cartesian product under Phi_x is admissible.

Nonemptiness follows by choice. For a nonempty collection of output regions, if any is empty then its intersection is empty, already in the image. Otherwise each output is R_i={x} union Z_{i,y}, with no K in H_x contained in R_i. Each child intersection is in A_y, and the resulting R is exactly the intersection of R_i; no K can be contained in R since it would be contained in every R_i. Hence this intersection is an output. For an upwards-directed nonempty collection of outputs, the all-empty case is immediate. Otherwise discard any empty output. The nonempty outputs remain directed, and each child's input is uniquely the restriction of the output to T_y. These inputs are directed, so their union belongs to A_y. The resulting R is the union of the outputs. No finite K in H_x can be contained in R: by directedness and finiteness of K, it would be contained in one original output. Hence R itself is an output. This proves the image lemma, including empty child index sets.

**Limit lemma.** For any nonempty decreasing ordinal-indexed chain (A^beta) of admissible families of rooted regions at one node, its intersection is admissible. Closure under the two operations is inherited; for nonemptiness, let m_beta be the minimum of A^beta. These minima increase with beta. Their union m lies in every A^gamma, because all m_beta for beta>=gamma lie in A^gamma and their directed union equals m. Thus m belongs to the intersection.

Start A_x^0=D_x for all nodes simultaneously, and recursively set

    A_x^(alpha+1) = Phi_x[ product_{y in C(x)} A_y^alpha ],
    A_x^lambda    = intersection_{alpha<lambda} A_x^alpha  (nonzero limit).

The families decrease: the image operator is monotone with respect to inclusion of input families, and at a limit lambda the next image is contained in all earlier successor images and hence in A_x^lambda. Each family is admissible by the image and limit lemmas. Every strict simultaneous successor step removes at least one pair (x,Z) from the set of all possible node-region pairs. There must be a stationary step before the successor of the cardinality of that set (otherwise choice gives too many distinct removed pairs). Fix such an ordinal alpha. All A_x^alpha are nonempty, and their images equal themselves.

Choose a region Z_o in the root family. For every assigned Z_x, fixed-point membership supplies a tuple of child regions in the fixed families with image Z_x; select one tuple and continue by ordinary finite depth. Unique parents give a simultaneous assignment with Z_x=Phi_x((Z_y)) at every node. This uses only choice, not a continuity assumption on Phi_x itself.

**Why finiteness and the transfinite step matter.** If H_x admitted infinite edges, a directed union of unmarked outputs could contain an edge absent from every member; the image lemma would fail. Even for rank two, omega stages need not suffice: take a root x with child branches y_n consisting of finite paths of even length 2n from y_n to a leaf, with singleton edge at each leaf and every consecutive pair in each branch, plus edges {x,y_n}. The leaf is forced marked, and marks alternate towards y_n, so y_n is eventually forced marked (for each n). At each finite stage a sufficiently long branch still permits y_n unmarked, hence the empty output at x persists through all finite stages. At omega all y_n are forced marked, so the empty root output is removed at omega+1. This is the escaping-witness failure of ordinary finite-stage compactness; the limit lemma resolves it without adding fictitious edges.

## 4. Realizing the orthogonal pair

Let S={x:Z_x is empty}. If x is unmarked, then Z_x={x} union its child regions. By following finite paths, this exactly means Z_x is the set of descendants reached from x along paths avoiding S. For each x in S, the equation supplies a witness K_x in H_x contained in {x} union child zero regions, so K_x intersects S exactly at x. Let M={K_x:x in S}.

For distinct x,z in S, suppose K_x and K_z intersect. Their tops are comparable along a root path to an intersection vertex. If x is a strict ancestor of z, then the connected set K_x must contain z; this contradicts K_x intersect S={x}. The reverse case is symmetric. Thus M is a matching. For any K in H with top x, if x is marked K is hit. Otherwise the equation at x says K is not contained in Z_x. Follow the path from x to a vertex of K outside Z_x; its first marked vertex is still in K. Thus S is a transversal. Every mark has its witness, giving orthogonality.

For any other matching N, choose a mark from each K in N minus M. These marks are distinct by disjointness of N, and the corresponding K_x are distinct members of M minus N: a common member would intersect K in N. This is an injection N minus M into M minus N. Similarly for another transversal S', every x in S minus S' has a distinct witness K_x that must contain a vertex of S' minus S. Therefore both strong comparisons hold for all cardinalities.

## 5. All chordal bounded-rank intersection graphs

Let H0 be an arbitrary hypergraph of nonempty edges of size <=r for a fixed positive integer r; let G=L(H0) be its intersection graph. If G is chordal, then G has a strongly maximal independent set, indeed a partition into cliques each meeting that independent set exactly once. Hence H0 has a strongly maximal matching, not merely a one-for-two stable matching.

**Finite skew set-pair bound.** For finite pairs P_i,Q_i of size <=r (i=1,...,m) with P_i disjoint Q_i and P_i intersect Q_j nonempty whenever i<j, one has m<=binom(2r,r). Pad with private elements to size r. Assign generic distinct moment-curve vectors in R^(2r) to the finitely many ground elements. Let p_i,q_i be exterior products of the r vectors for their sets. The matrix of scalar wedge products p_i wedge q_j in the one-dimensional top exterior power is triangular, with nonzero diagonal (Vandermonde) and zeros for i<j (shared vector). Its nonsingularity forces the p_i linearly independent in the r-th exterior power, proving the bound.

A strict comb of cliques as defined by Pitz–Real–Schaut (arXiv:2603.24305v1, Theorem 1.2) would have an infinite clique v_1,v_2,... and witnesses w_i (i>1) adjacent to every v_j with j<i but not v_i or later. Their representing edges P_i=v_i,Q_i=w_i satisfy the skew bound on arbitrary finite prefixes, impossible. In fact even the weaker comb without the restriction on later v_j is excluded. Thus their Theorem 1.2 gives a tree-decomposition of each connected component of G into distinct maximal cliques (the construction explicitly uses distinct bags).

**Finite maximal-clique membership.** Each e in G belongs to at most L_r=2^(r C_r^(r-1)) maximal cliques, where C_r=binom(2r,r)+1. To see this, partition N(e) into at most r cliques by assigning each neighbor to its first shared resource with e. For two parts A,B, cross-neighborhoods in B of vertices of A are linearly ordered by inclusion, since incomparable neighborhoods would give an induced four-cycle on two vertices of each clique. A strict chain of length m yields pairs P_i=a_i, Q_i=b_i for i<m by selecting b_i in N(a_{i+1}) minus N(a_i); diagonal disjoint and intersections for the reverse triangular order. The skew bound gives m<=C_r. Thus each part has at most C_r^(r-1) distinct tuples of cross-neighborhoods. Within each tuple class, vertices are adjacent true twins in the induced neighborhood. A maximal clique of that neighborhood contains whole tuple classes; there are at most 2^(r C_r^(r-1)) such cliques. Maximal cliques of G through e correspond to maximal cliques in N(e), including the singleton case.

In the clique tree, the nodes whose bags contain e now form a nonempty **finite** connected subtree K_e (at most L_r nodes). The tree-decomposition axioms and clique bags imply e,f adjacent exactly when K_e intersects K_f. Apply the main theorem to these indexed subtrees, componentwise. If some K_e coincide, use one representative for matching purposes; all copies are still hit. The resulting independent set I corresponds to M and marks S meet every K_e. Assign each e to one of the marked nodes in K_e, giving a clique partition; the representatives in I have unique marks and exactly one representative lies in each class. Any independent competitor has at most one vertex assigned to each class, and the assignment sends its new vertices to distinct removed representatives. This proves strong maximality directly.

This also generalizes to a finite-character H0 with a clique tree in which every resource-star clique lies in some bag: choose a host node t_v containing every edge through v; for each e, take the finite connecting subtree of its finitely many t_v inside its occurrence subtree. Intersections are preserved in both directions. If H0 is Helly (every finite pairwise-intersecting subfamily has common resource), each maximal clique of L(H0) has an actual common resource by finite character and the finite intersection property inside one fixed edge. In the chordal bounded-rank case, choose one such resource for each selected clique mark. They form an orthogonal transversal of H0 itself, since marked clique nodes belong to distinct disjoint selected edges and every edge is hit. Without Helly, the clique partition need not arise from original resources (the triangle's three edges illustrate this).

The main theorem also implies the dual strong edge-cover result whenever the indexed dual hyperedges are finite subtrees of a tree: apply the orthogonal pair to the dual, whose transversal is an edge-cover of the original. It does not assert strong edge-cover minimality for arbitrary chordal intersection graphs of the original hypergraph.

## 6. Status and reproduction

The main theorem establishes the infinite structural König property of finite-subtree hypergraphs, a positive subclass of Gollin–Heuer's finite-character conjecture (Conjecture 6.2, *On the infinite Lucchesi–Younger conjecture I*, https://doi.org/10.1002/jgt.22680). Their unrestricted conjecture is not proved here. Kaufmann–van der Zypen arXiv:2406.12540v1 disprove general finite inheritability using infinite edges, not this subclass. The finite subtree König theorem is classical; scoped searches found no source for the unrestricted infinite finite-subtree structural version, so priority is provisional. The main theorem and the chordal bounded-rank corollary are author-checked analytic partial results; independent proof and priority review requested. Hollom–Shaw Q4.1–4.2 remain open in general.

Reproducible finite diagnostics: sims/subtree_regions_agent92.py, 8,330 exhaustive subtree families on rooted labelled trees of at most 4 nodes, 1,000 deterministic random larger families. The exact region operator, decreasing nonempty intersection-closed finite families, top-down witnesses, transversal, disjointness, orthogonality and independent exhaustive optimum (up to 8 host vertices) all passed. These tests are not evidence of transfinite completeness; Sections 2–4 prove it.

References:
- Hollom and Shaw, arXiv:2511.13709v1, https://arxiv.org/html/2511.13709v1, Questions 4.1–4.2.
- Pitz, Real and Schaut, arXiv:2603.24305v1, https://arxiv.org/html/2603.24305v1, Theorem 1.2 and its distinct-maximal-clique construction.
- Gollin and Heuer, DOI 10.1002/jgt.22680, Conjecture 6.2.
- Kaufmann and van der Zypen, arXiv:2406.12540v1, https://arxiv.org/html/2406.12540v1.
- Agent 9, forest-interface-agent9.md, finite-state transfinite pruning; Agent 92, three-clique-neighborhood-obstruction-agent92.md, skew-set-pair obstruction.
