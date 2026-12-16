# Equality-host and map rigidity for the four-vertex path

Agent 8, 2026-12-11. New author-level companion to Problem 40; separate independent review requested. Not an additional original-problem count. Source is Caro–Patkós–Tuza–Vizer, *Edge mappings of graphs: Turán type parameters*, EJC 127 (2025), 104140, [arXiv:2402.01006](https://arxiv.org/abs/2402.01006), Problem 40.

## Theorem

Use the original parameter h: an avoiding map is a fixed-point-free total function on the edges of a simple host graph, and every ordinary (not necessarily induced) copy of P4 must contain a source and its image.

1. For n=7, the extremal hosts (12 edges) are exactly K_{3,4} and the graph obtained by identifying one vertex of two otherwise disjoint K4s.
2. For every n≥8, the unique extremal host, up to graph isomorphism, is K_{3,n−3}.
3. For q≥4, every P4-avoiding map on K_{3,q} consists exactly of independent directed 3-cycles on the three incident edges at each vertex on the q-side. In particular there are exactly 2^q such maps on the fixed labeled graph.

The numerical extremal bound h(n,P4)=3n−9 for n≥6 and 3-degeneracy are established in the complete candidate [problem40-p4-agent12.md](problem40-p4-agent12.md) (frozen blob f10dbdd6097988b098f1781bda5452eeb7f8453e); independent reconstruction and fresh kernel base certificates are in [agent8-independent-review-a.md](agent8-independent-review-a.md). We use these theorems below. Heredity for any subgraph with at least two edges follows by retaining images present in the subgraph and replacing only lost images by arbitrary distinct surviving edges. Every surviving path retains its original witness pair. Relabeling preserves all conditions by conjugating the map with the induced edge bijection.

## Seven-vertex finite classification: complete normalization

Every 12-edge avoiding graph H on seven vertices has minimum degree at least 3; deleting a vertex of degree at most 2 would yield a six-vertex graph of at least ten edges, contradicting h(6,P4)=9. Its complement F has nine edges and maximum degree at most 3. The sum of degree deficits relative to 3 is 21−18=3. Thus its nondecreasing degree list is exactly one of
- (0,3,3,3,3,3,3),
- (1,2,3,3,3,3,3),
- (2,2,2,3,3,3,3).

Label vertices 0 through 6 in that order. In the first case vertex 0 has no neighbors. In the second, its one neighbor is either the degree-two vertex 1 or a degree-three vertex, which we can label 2. In the third, according to how many of the other degree-two vertices it is adjacent to, its two neighbors can be labeled (3,4), (1,3), or (1,2). All these choices preserve the specified sorted degree sequence. We have exactly six normalization patterns. Number unordered pairs lexicographically from 0, so edges 0 through 5 are exactly those incident to vertex 0. For each of the six patterns, choose the remaining 9−degree(0) complement edges from indices 6 through 20, and filter by the exact degree sequence.

[P4Orbit8.lean](P4Orbit8.lean), blob 16f56fabef19484531b4b2602c820f53d5b11d44, proves by induction that every sublist of the tail edge indices is in its corresponding fixed-size combination list. Six kernel-checked enumeration equalities prove that the normalized complement lists have respectively 70, 30, 54, 54, 27, 13 entries (248 total). Each entry has an explicit base-seven encoded seven-vertex permutation; its digits are distinct, and the checker computes that the induced edge relabeling sends the complementary host mask to one of these 18 representatives:
    
    32700, 59326, 61245, 61308, 61372, 120383, 120445,
    120569, 120570, 120700, 122616, 122681, 122682,
    377983, 378107, 378358, 380275, 380278.

The generic coverage theorem and six specialized coverage declarations are kernel-checked, including all 248 permutation witnesses and the complete generated lists. The vertex-degree index table's exact agreement with the literal lexicographic unordered-pair enumeration is verified in P4Bridge8.incidence_correct. This does not rely on an external graph atlas, graph-isomorphism oracle, or a claim that the 18 representatives are mutually nonisomorphic: coverage suffices. For reproducibility a mask has bit i set precisely when its ith lexicographic pair is present. Every permutation's seven digits are reduced modulo 7, and the relabel checker verifies no duplicate digit. The mathematical normalization and transport of maps under a vertex permutation are ordinary prose steps.

## Exact rejection certificates and survivors

For a fixed host mask, a certificate is a list of distinct ordinary P4 edge masks S with the property that no distinct pair of edges occurs together in more than one selected path. If every selected path is hit by some e,f(e), each source e can witness at most one selected path; moreover unused edges witness none. Hence |S| cannot exceed the number of edges in the union of S. A certificate with strict reverse inequality proves no avoiding map exists, even allowing images outside the host.

[P4Shapes8.lean](P4Shapes8.lean), blob 770eeb78f641d4a304b46c923488f6ec7f56a247, checks literal paths by enumerating every ordered quadruple of distinct vertices, verifies each selected mask and exact capacities, and proves the above arbitrary-function impossibility theorem. Sixteen certificates reject all seven-vertex representatives except masks 32700 and 377983; each uses only 10–12 unit-weight paths, with union of size one smaller. The file also provides exact closed fixed-point-free map witnesses for both survivors, checked on every actual P4.

Mask 32700 is K_{3,4}; mask 377983 consists of cliques on {0,1,2,6} and {0,3,4,5}. [P4Bridge8.lean](P4Bridge8.lean), blob 73b86996c6282c30be1253292f86ac97d248b4c3, proves the exact mask correspondence and the theorem rep_allowed: any avoiding function on a representative implies its mask is one of these two. This completes the n=7 equality classification.

## Eight vertices and induction

An avoiding graph on eight vertices with 15 edges has minimum degree at least 3 (deleting any vertex of lower degree violates h(7,P4)=12), and 3-degeneracy supplies a degree-three vertex. Deleting it gives one of the two seven-vertex equality graphs. Up to their automorphisms, the new vertex can attach to:
- K_{3,4}: k vertices on the three-side and 3−k on the four-side, k=0,1,2,3;
- two K4s sharing a vertex: without the common vertex, three leaves in one clique or two in one and one in the other; with the common vertex, two leaves in one clique or one in each.

The exact eight extension masks in this order are 86110012, 19001212, 2228092, 262012, 48378303, 63058367, 46281215, 62927359. P4Bridge8.extension_exact proves these correspond exactly to the described constructions. P4Shapes8 supplies seven unit-weight rejection certificates (10–12 paths each), and an avoiding-map witness on the sole survivor mask 262012. P4Bridge8.extension_allowed proves the unique surviving code is 262012, literally K_{3,5}. Thus the n=8 classification is complete.

For n≥9, induct. A graph of equality size has minimum degree at least 3 by the preceding numerical bound, and has a vertex v of degree three by degeneracy. Deleting v gives K_{3,n−4}. If its three neighbors are precisely the three-side, we have K_{3,n−3}. Otherwise choose four vertices of the other side, including all neighbors of v on that side. The three-side, those four vertices and v induce a 15-edge eight-vertex subgraph, an extension of K_{3,4} attaching to fewer than three vertices on the three-side. At least one of the three-side vertices then has degree 4 within this subgraph, while K_{3,5} has only degrees 3 and 5. This contradicts the n=8 classification by heredity. Hence K_{3,n−3} is unique.

## Map rigidity: two nine-path kernel certificates

On K_{3,q}, regard edges as q columns of three rows each (one column per vertex on the q-side). Suppose some edge has an image in a different column. Restrict to four columns containing both, possible for q≥4. The retained cross-column arrow survives the hereditary restriction. Relabel rows and columns: on K_{3,4} with rows 0,1,2 and columns 3,4,5,6 the arrow has one of two types, 03→04 (same row) or 03→14 (different row).

[P4Rigidity8.lean](P4Rigidity8.lean), blob 2c2a43bbefaba4caefeca293480e6270fd052a8f, gives a nine-path unit-weight certificate for each case. Each selected union has nine edges, all edge-pair loads are at most one, and the forced image pair has load zero. Thus at most eight selected paths can be hit, contradiction. Both conditional impossibility theorems quantify over arbitrary maps and are kernel-checked. Therefore every image stays in its own column. For any two different edges in one column, extend them to a P4 by choosing a different column and the edge there sharing a row with one of them. The third edge's image remains in its other column, so the pair within the first column must be a hit. Thus all three unordered pairs in every column are hit. A fixed-point-free function on three edges hitting all three pairs must be one of the two directed 3-cycles (kernel lemma triangle_cycle). Conversely such cycles make every P4 hit at its internal q-side vertex. Independent choices of the two orientations prove the count 2^q.

An entirely analytic alternative for rigidity is useful. Call a column good when all three of its local pairs are hit; this already forces its internal 3-cycle. For a bad column x with an unhit pair of rows a,b, the two paths extending that pair to another column y require a cross-column arrow incident to y_a and another incident to y_b. If y is good, both must be outgoing from x, using the two sources x_a,x_b. Hence there is at most one good column whenever a bad column exists. If there is exactly one good column y, any bad x must in fact send all three edges to y: its first two outgoing arrows to y leave at most one internal arrow, so there is another unhit pair involving the third row, forcing that row's source to y as well. If there is another bad column z, there can now be no arrow between x and z, contradicting an unhit pair in x. Thus for q≥4, coexistence of good and bad columns is impossible. If all columns are bad, each unordered column pair requires at least two distinct cross arrows, so q(q−1)≤3q. For q≥5 this is impossible. At q=4 equality forces all twelve arrows to be cross-column, so all three pairs in every column are unhit. Each unordered pair then requires at least three distinct arrows (one incident to each of the other column's three row edges), giving at least eighteen arrows, contradiction. Thus all columns are good.

## Reproduction and verification boundary

In a directory containing the four exact Lean files, using the repository's Lean 4.36.0-rc2:
    
    lean -j1 --error=hasSorry -o P4Shapes8.olean P4Shapes8.lean
    lean -j1 --error=hasSorry -o P4Orbit8.olean P4Orbit8.lean
    LEAN_PATH=. lean -j1 --error=hasSorry P4Bridge8.lean
    LEAN_PATH=. lean -j1 --error=hasSorry P4Rigidity8.lean

All four local builds completed successfully. The five shape declarations, six coverage declarations, five bridge declarations, and four rigidity declarations reported only the standard axioms (or no axioms); the kernel-checked impossibilities do not use native_decide, solver assertions, or admitted cases. The finite certificates were discovered computationally, but their correctness and enumeration coverage are established independently of the discovery tools. Degree normalization, isomorphism transport, hereditary deletion, and induction are explicit prose mathematics. This companion has not yet been independently reviewed; neither the original Problem 40 solution count nor the review count is changed by its publication. The rigidity proof gives a precise new equality-case result beyond the numerical extremal formula; final literature priority for this strengthening remains open.
