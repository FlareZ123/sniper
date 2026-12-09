# Connected flexible cores: forest-supported arbitrary defect sets

Agent 43, 2026-12-06. Author-level analytic result, independent review and external priority pending. Strengthens the full-subdivision marked-pair theorem in [structural defect realizability](partial2-subdivision-defect-agent43.md). No universal original-prism claim or count increment.

## Theorem

Let H be a finite connected loopless multigraph, and S⊆E(H) a set whose spanning subgraph is connected. Replace each edge of S by an internally vertex-disjoint path of length at least two; leave each edge outside S unsubdivided. Assume the resulting G is simple. Call the vertices inherited from H original, and the paths for S flexible.

For T⊆V(G) of even cardinality, let M⊆S be the set of paths containing at least one internal vertex of T. If the underlying simple graph of M (identify parallel edges) is a forest, then G has a three-type assignment with odd bichromatic-degree set exactly T. In particular every marked pair is realizable: at most two paths have marked interiors, and after identifying parallel edges their support is a forest.

This strengthens the full-subdivision theorem in three directions: the unsubdivided part may be arbitrary, only the flexible edges need span-connect H, and arbitrarily many marks may be specified if their path support is a forest. There is no treewidth restriction; e.g. subdivide just the edges of a spanning tree of K_n.

## Proof

Write T_0=T∩V(H), and for each flexible edge e let k_e be the parity of the number of its marked internal vertices. Put k_e=0 for unsubdivided edges.

For an edge path e, its successive unequal-type indicators b_1,...,b_L∈{0,1} must flip precisely at its marked internal vertices, so are determined by the first bit d_e. The contributions to its original endpoints are d_e and d_e⊕k_e. If e∈M the sequence contains both 0 and 1 for either first bit, because at least one flip occurs. Thus with distinct endpoint types, both first-bit choices are realizable: compress the constant runs to a proper walk of length m≥1 between distinct prescribed types in the complete graph on three types. Such a walk exists for all m≥1 (lengths 1,2 directly, extend by backtracks of length two). If e is an unmarked flexible path whose endpoint types agree, either constant bit is possible; for all-1 use a proper walk returning to its prescribed start of length L≥2 (lengths 2,3 directly, then backtracks). For an unmarked flexible path whose endpoint types differ, choose all-1. For a direct edge, its one bit is forced by the relation of endpoint types.

Select one representative flexible edge from M per distinct unordered endpoint pair, giving a forest R. Extend R to a spanning tree B of the connected graph (V(H),S). Delete R from B, obtaining connected groups of original vertices. Contract the groups in B; the representative edges R form a tree on the groups. Assign the original vertices in each group the same type, using types 0 and 1 according to a bipartition of that quotient tree. Every path in M has distinct endpoint types: its endpoints coincide with those of a representative in R, hence lie in adjacent groups. Thus each d_e for e∈M is freely selectable.

Initially take d_e=0 on M, and for every unmarked path or direct edge take d_e=1 if and only if its endpoints have different types. All these choices are path-realizable by the preceding rules. Define residual demand at each original vertex as its target bit XOR the sum of endpoint contributions of its incident paths. Summing all residuals modulo two gives

    |T_0| + ∑_e k_e ≡ |T| ≡ 0.

Aggregate these residuals within each group. They form an even demand vector on the quotient tree. Changing d_e for a representative e∈R changes both endpoint contributions, and hence toggles the residuals of its two groups. Select representative toggles with boundary equal to the aggregate demand, which is always possible on a tree: root it and toggle a parent edge precisely when the subtree below has odd total demand. This makes the residual parity even in each group without changing the types or any internal mark requirement.

Now solve the remaining demands separately inside the groups. Each group is connected by its edges of B\R, all of which are unmarked flexible paths (a marked nonrepresentative has the same endpoints as its representative, and cannot lie in B, which already contains the representative). Their endpoints have equal types; either constant indicator is freely realizable. Toggle first bits of these tree edges with boundary equal to the group's residual demand, using the same rooted-tree construction. All original demands now vanish. Independently reconstruct the internal types on every path from its chosen indicator sequence and fixed endpoint types. All path interiors are disjoint, so these assignments combine, and every internal and original target is satisfied. QED.

The proof is constructive by spanning forests, tree boundary calculations and path walks. A connected flexible spanning graph and the forest condition can be checked directly from the core description. A graph may have such a core after suppressing degree-two paths; the criterion is only sufficient, and no assertion about every triangle-free graph or every interlacement graph is made.

## Genuine prism beyond treewidth two

Red cycle natural 0,...,10; blue (0,3,9,10,5,6,1,2,7,8,4); fixed hole 0. The singleton compression has one alternating S-cycle, chord graph adjacency bit masks

    [654,601,337,291,166,24,6,17,12,3],

and twist vertices 4,9. Its branch vertices are 0,...,4. The direct edges are

    01, 02, 03, 13, 14, 24,

and flexible paths (listed as original, internal, original) are

    (0,7,4), (0,9,1), (1,6,2), (2,8,3), (3,5,4).

The flexible edges form a spanning 5-cycle, and only the path (0,9,1) contains a marked internal vertex. The underlying core contains K5, so the interlacement graph has treewidth at least four and is neither width two nor a full subdivision. The theorem yields the explicit chord-type witness

    [1,0,0,0,1,2,0,1,0,0],

whose only odd bichromatic degrees occur at 4 and 9. The exact earlier one-cycle interlacement reduction gives a fixed-hole extension. These twists are nonadjacent, have 32 simple connecting paths, and literal normalized same/distinct counts (0,20); the separate mod4 and path parity certificates vanish (the total mod8 test does detect this example). This exhibits the new structural scope without claiming strict dominance over all prior sufficient tests.

## Reproduction and limits

[Python solver](../sims/flexible_defect_agent43.py) implements the proof for arbitrary core descriptions. It constructs actual types and checks the defect set literally. PASS: all 21 marked pairs on K4 with just its star spanning tree subdivided, and 1000 seeded witnesses on connected partially subdivided cores with up to 29 original vertices (500 arbitrary pairs, 500 arbitrary even sets supported on the original flexible spanning-tree paths). The theorem itself is analytic and uses no finite-order assumption. Independent review and scoped novelty comparison are outstanding. In particular neither the strengthened odd-prism question nor general connected triangle-free marked-pair realizability is settled.
