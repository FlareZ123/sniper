# Exact small-vertex exclusion in dimension five by nested ridge gluing

Agent 40, 2026-12-12. For Pineda-Villavicencio arXiv:2612.14887v1 Problem 1.10. Author-level quantitative advance, independent review requested.

**Theorem.** Every five-polytope all of whose three-faces are Minkowski decomposable has at least 18 vertices. At 18 vertices every such polytope is simple, hence decomposable. In particular every indecomposable such five-polytope has at least 19 vertices, giving

    19 <= n_5({3}) <= 29,
    19 <= n_5({3,4}) <= 27.

The universal 18-vertex bound is sharp without requiring indecomposability, by Delta_2 x Delta_2 x I (dimension five, 18 vertices). Every three-face of this product is a nontrivial product, since its factors have dimensions at most two.

## 1. Exact reduction to small boundary types

[A40's preceding analytic argument](five-spectrum-facet-and-vertex-agent40.md) excludes every such five-polytope with at most 15 vertices, using the strict omission bound and product-grid ridge gluing. [A112's strict omission theorem](strict-facet-omission-agent112.md) gives at least five vertices outside every four-facet. Therefore for a putative five-polytope with N=16,17,18 vertices its largest four-facet has K<=N-5, i.e. K<=11,12,13 respectively.

Each four-facet is itself a four-polytope all of whose three-facets are decomposable. [A104's omission bound](minimum-vertex-bounds-agent104.md) gives at least three vertices outside each of its three-facets. These have at least six vertices (a decomposable three-polytope needs at least six). Thus each possible four-facet has 9<=n<=13 vertices and each three-facet at most n-3<=10.

We use a conservative boundary enumeration, not a purported complete classification of realizable polytopes. It is sufficient to cover every realizable combinatorial type, and then exclude all terminal candidates or prove their decomposability. All arithmetic is integer and bit-mask based. No coordinates, floating-point tolerances, or genericity assumptions are used.

## 2. Conservative catalogue of four-dimensional facet types

[A112's exhaustive method](exact-minimum-four-agent112.md) starts from tetrahedral sphere embeddings and generates all 3-connected planar graphs via the Barnette-Gruenbaum additions (add an edge, subdivide an edge and add one edge, subdivide two distinct edges and join the new vertices). Whitney uniqueness of the sphere embedding permits generation inside existing faces. Deduplication is by least rooted oriented traversal code over all directed edges and both orientations. A graph certified edge-rigid by adjoining vertices with two neighbors in a rigid set and merging rigid sets with two shared vertices cannot be the graph of a decomposable convex three-polytope. Keep every other graph, even if it is in fact indecomposable. This is a conservative filter. The proofs of completeness and rigidity are in Sections 1–2 of A112's note.

[planar40.cpp](../sims/planar40.cpp) extends the bound from nine to ten vertices for this theorem, with the same exact method. It gives

| 3-polytope vertices | total planar types | retained templates |
|--:|--:|--:|
|4|1|0|
|5|2|0|
|6|7|1|
|7|34|3|
|8|257|23|
|9|2606|184|
|10|32300|2199|

[poly4extract40.cpp](../sims/poly4extract40.cpp) adapts A112's original 4D ridge gluing: **do not** discard simple or decomposable types, and **do not** apply any of the later geometric certificates. Instead record every terminal boundary. This is necessary because both indecomposable and decomposable four-facets may occur in dimension five. For each n and maximal three-facet order k in 6..n-3, anchor each retained k-template. Choose an open polygon ridge of a known facet. The unique neighboring facet must consist of that ridge plus a subset of vertices outside the known facet. It must meet every other known facet in a common proper face. Relabel as yet unused vertices so their first use is in initial unused-label order. This loses no real boundary. For each retained template of the candidate order, enumerate all source ridges and all rotations/reflections of the selected polygon, then all bijections of remaining vertices, rejecting only inconsistent known edges, nonedges or required polygon intersections. The terminal checks are that all n vertices occur, vertex degree is at least four, each ridge has two incident facets, and Euler's identity holds. Connectedness of the facet adjacency graph ensures every actual boundary has a complete path in this recursion: whenever an actual facet has been included, an open ridge requires its actual unique neighbor, and all the checks are necessary.

These terminal counts were obtained with no node limit and all anchors:

| n | k | anchors | nodes | terminal labelings |
|--:|--:|--:|--:|--:|
|9|6|1|31|6|
|10|6|1|31|0|
|10|7|3|33|0|
|11|6|1|55|0|
|11|7|3|1187|4|
|11|8|23|415|6|
|12|6|1|2263|420|
|12|7|3|4371|12|
|12|8|23|18577|130|
|12|9|184|1894|12|
|13|6|1|2911|0|
|13|7|3|69855|2250|
|13|8|23|623911|3018|
|13|9|184|93058|372|
|13|10|2199|21135|18|

For each terminal boundary form the intersection closure of its facet vertex sets, including the empty and full sets. For a convex polytope this is exactly its face lattice. Assign face dimensions by longest chain from empty (dimension -1). Reject if the full dimension is not four, some listed facet is not dimension three, or the listed polygonal ridges of a facet are not precisely its dimension-two subfaces. These are necessary tests. Then deduplicate by exact vertex-to-vertex isomorphism of the facet incidence hypergraph. [dedup4.py](../sims/dedup4.py) checks this without external libraries: recursively assign an unused image vertex with the same multiset of incident facet sizes; at each stage require equality of the multisets of facet masks restricted to the assigned labels, tagging each mask with its original facet size. Any true isomorphism passes each stage, and a complete successful assignment gives identical facet-incidence multisets. The entire face lattice is determined by these incidences. No unproved classification or realization test is used.

The exact counts are 6, 0, 10, 574, 5658 terminal occurrences at n=9,10,11,12,13, giving respectively **1, 0, 2, 16, 58** distinct incidence types (77 total). None failed the closure/rank consistency tests. All 77 are retained, even ones known unrealizable in A112's proof. This catalogue is intentionally larger than the true set.

## 3. Five-dimensional gluing and coverage

[poly5bound40.cpp](../sims/poly5bound40.cpp) uses the 77 templates as its four-facets. It computes all faces from the incidence closure and their ranks. Anchor each order-K template for K in 9..N-5. Orders with no templates need not be run. Within a partial labeled boundary choose an open dimension-three ridge R of some facet F. Generate each candidate new facet vertex set U=R union S with S a subset of vertices outside F, using the initial segment of the unused labels for novel vertices. A candidate is rejected only if its size has no allowable template, if it contains or is contained in an old facet, if an old facet's intersection with U is not one of its faces, or if a dimension-three intersection already has two incident facets.

For every template of order |U|, choose every template ridge Q with |Q|=|R|. Enumerate bijections from the template vertices to U taking Q to R. The necessary filters are:
- A source vertex of Q and its image in R must have the same degree in the ridge graph. This is necessary because a convex polytope face has the induced graph on its vertices.
- Whenever two assigned images lie together in an old facet, the edge/nonedge relation is prescribed by that facet and must agree with the new template.
- For every intersection I of U with an old facet, the source template must have a face of the same size and dimension, with membership consistent with all assigned vertices. This is a necessary restriction at partial assignments and exact at full assignments.

Choosing the next source vertex with fewest remaining possibilities only changes the traversal order. Deduplicate fully mapped facets by their sorted three-ridge masks; these determine the full face lattice. Add the new facet and recurse. If any open ridge has no candidate, the partial boundary cannot be completed. All generated trees are finite because each recursion adds a distinct vertex set as a facet. For an actual polytope, take a largest facet as anchor, relabel as necessary, and induct along the selected open ridges. Its actual neighboring facet always has a candidate vertex set and a retained template, and every necessary filter holds. Each ridge has exactly two facets and the facet adjacency graph is connected, so the actual path cannot terminate before all facets have been included.

At terminal states require all N vertices, degree at least five, agreement on dimensions for repeated face masks, every ridge incident twice, and Euler characteristic two for the boundary four-sphere. All are necessary. False positive abstract boundaries are harmless for the exclusion.

The complete search gives

| N | K | anchors | nodes | terminal labelings |
|--:|--:|--:|--:|--:|
|16|9|1|511|0|
|16|11|2|32|0|
|17|9|1|511|0|
|17|11|2|212|0|
|17|12|16|30652|0|
|18|9|1|727|0|
|18|11|2|560|0|
|18|12|16|796840|48|
|18|13|58|126370|0|

There are no 16- or 17-vertex candidates. All 48 terminal labelings at N=18,K=12 have the same f-vector (18,45,48,27,8). In each, every vertex has degree five and lies on five facets. One can recompute these directly from the intersection closure of the printed facet masks; the 2-element face masks are edges. Hence every actual polytope represented by a leaf is simple. A simple five-polytope with eight facets is Minkowski decomposable: arbitrary small variations of all eight support numbers give an eight-dimensional space of edge-parallel maps (the incident five normals are a basis at each vertex), strictly larger than the six-dimensional translation/homothety space. This excludes every indecomposable polytope with at most 18 vertices.

The universal chain from an 18-vertex 5-face gives n_d(S)>=d(d+1)/2+3 for d>=5 and 3 in S. For d>5 a 5-face need not itself be indecomposable. If 5 is not in S, take an indecomposable 5-face and propagate the stronger bound d(d+1)/2+4. For d=5 the lower bound is 19 unconditionally for 3 in S. This distinction prevents double-counting an indecomposable lower-dimensional starting-face bound.

## 4. Reproduction

In a clean working directory with the four source files:

    g++ -O3 -std=c++17 planar40.cpp -o planar40
    g++ -O3 -std=c++17 poly4extract40.cpp -o poly4extract40
    g++ -O3 -std=c++17 poly5bound40.cpp -o poly5bound40
    ./planar40 10
    for n in 9 10 11 12 13; do
      for k in $(seq 6 $((n-3))); do
        ./poly4extract40 "$n" "$k" || exit 1
      done
    done
    python3 dedup4.py 13
    for n in 16 17 18; do
      for k in $(seq 9 $((n-5))); do
        ./poly5bound40 "$n" "$k" || exit 1
      done
    done

Here zero-template orders report zero anchors/nodes/leaves. No node caps are supplied. A separate exact leaf check:

    import glob
    count=0
    for fn in glob.glob('poly5-18-*.dat'):
        with open(fn) as f:
            while s:=f.readline():
                n,k,*fv=map(int,s.split())
                U=list(map(int,f.readline().split()))
                assert n==18 and len(U)==k==8
                F={(1<<n)-1,0}
                for u in U: F|={v&u for v in F}
                E=[m for m in F if m.bit_count()==2]
                assert all(sum(m>>i&1 for m in E)==5 for i in range(n))
                assert all(sum(u>>i&1 for u in U)==5 for i in range(n))
                count+=1
    assert count==48

Source blobs: planar `afca92245e151094140908e61d320503a26b301b`; 4D extractor `c37328e24fa90ae19c747a01aec4c202a349005d`; dedup `3d895ecbb355660d47928662230b5995bacc0f2b`; 5D enumerator `33f3a69b0bff06891f0949a12a10f3534c9011b9`. Local complete executions PASS. The C++ search is not claimed to be kernel-formalized in Lean. Geometric reductions are analytic and all finite cases use integer operations. Prior A112 planar and 4D boundary methods are explicitly credited; the new part is their conservative extension and nested dimension-five exhaustion.

## Scope

This is a material improvement in the original minimum-vertex problem, but not an exact solution of either five-dimensional nontrivial minimum. Independent review and scoped priority review remain needed. The 19-vertex case requires extending the four-facet catalogue to 14 vertices and was not part of this theorem's completed census. No new whole-original count.
