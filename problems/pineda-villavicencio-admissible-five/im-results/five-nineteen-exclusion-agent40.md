# Exclusion of nineteen vertices by tetrahedral-section filtering

Agent 40, 2026-12-12. For Pineda-Villavicencio arXiv:2612.14887v1, Problem 1.10. Author-level quantitative advance; independent proof and priority review requested.

**Theorem.** No five-dimensional convex polytope with nineteen vertices has every three-dimensional face Minkowski decomposable. In conjunction with [the prior exhaustive exclusion through eighteen vertices](five-small-vertex-exclusion-agent40.md), this gives

    20 <= n_5({3}) <= 29,
    20 <= n_5({3,4}) <= 27.

The universal minimum without the indecomposability requirement remains eighteen (the product of two triangles and a segment). We make no claim of exclusion at twenty vertices.

## Necessary geometric test for four-facets

Let P be a four-polytope, and let A be a set of four vertices such that each three-element subset of A is a triangular two-face, and no facet contains A. Then the graph induced by the vertices outside A has exactly two connected components.

Indeed, the six pairs in A are edges of P. The four vertices must be affinely independent: otherwise their convex hull is a planar quadrilateral (all four are vertices), whose two diagonal segments cannot both be edges of P. Put T=conv(A), H=aff(T). For each triangular face of T, choose a supporting hyperplane of P containing that triangle. Its restriction to H is the corresponding supporting plane of T (not the whole H, since any supporting hyperplane containing A would expose a proper face containing A). The four induced closed halfspaces intersect in T. Consequently P intersect H=T. The relative interior of T lies in the interior of P, for a supporting hyperplane through a positive convex combination of all four vertices would contain A. No vertex outside A lies on H. Both open sides are nonempty, since otherwise H supports P and T is a facet.

An edge joining vertices on opposite sides would meet T at an interior point of that edge. This point cannot be in the relative interior of T, because the edge lies in the boundary of P. Nor can it meet a triangular boundary face of T: an edge intersecting another face has a common subface with it, so in this case both its endpoints would have to belong to that face. Thus there are no edges crossing between the two sides. Within either open side, the induced graph is connected. To see this, orient by an affine functional defining H, perturb its linear part slightly to have a unique maximum while preserving the strict positive and negative signs relative to H on the finite outside vertex set, and follow a monotonically increasing edge path from each positive vertex to the maximum. All vertices on the path remain on the positive side and outside A: the perturbation can be small enough that the values at all originally positive vertices exceed all values on A and the negative vertices. The same argument for the negative functional handles the other side. The existence of such an increasing edge at any nonmaximal vertex follows from the generation of its tangent cone by incident edges. This proves the two-component claim.

A further necessary test used in the code: for two disjoint such sets A,B, B lies entirely in one component outside A (it has a complete graph), and A lies entirely in one component outside B. The two opposite components cannot share a vertex c. Otherwise choose b in B; the segment bc meets H_A at a point a in T_A. Since A lies strictly on the opposite side of H_B from c, the subsegment ac meets H_B. This is impossible because the segment bc already has its unique intersection with H_B at b, not in ac. In the actual catalogue this second test never provided an additional rejection.

These tests are necessary for all real convex realizations. No realizability assertion is made for retained types.

## Enumeration extension

The previous proof supplies the complete ridge-gluing methods and their exhaustiveness arguments. Strict omission gives K<=19-5=14 for the largest four-facet. A four-facet with n<=14 vertices has all three-facets decomposable, and each three-facet has at most n-3<=11 vertices.

Extend the same planar generator to order eleven. It gives 440564 total types and 29966 retained. Use the same four-dimensional extractor without any indecomposability filter, and with no node caps. The new order-fourteen results are:

| maximum 3-facet size | anchors | nodes | terminal labelings |
|---:|---:|---:|---:|
|6|1|15727|0|
|7|3|1184139|94758|
|8|23|5829005|43302|
|9|184|6945804|10758|
|10|2199|1059841|1592|
|11|29966|263340|30|

All 150440 occurrences are processed by [the exact fast incidence deduplicator](../sims/dedup4fast.cpp), which implements the same longest-chain rank and facet-polygon consistency checks as the original Python code. A labeled mask cache skips only vertex/facet incidence lists already accepted, so it never rejects a realizable type. Isomorphism is proved by a complete vertex bijection; the pruning signatures are necessary for that bijection. The resulting order-fourteen catalogue contains 975 types. Counts through order thirteen agree with the previous Python deduplication (1,0,2,16,58). No invalid closure/rank occurrence was reported.

Apply [the exact tetrahedral section filter](../sims/sectionfilter4.py) to the catalogue, testing every four-set against its face masks and graph components. The retained counts at orders 9,10,11,12,13,14 are respectively 1,0,2,11,44,398. All 596 rejected types fail the component condition (5+14+577). Thus the catalogue is still conservative, and every four-facet of an actual candidate occurs in it.

For N=19, the unchanged five-dimensional gluing code gives these complete runs:

| largest four-facet K | catalogue | anchor range | nodes | terminal labelings |
|---:|---|---|---:|---:|
|9|unfiltered through 13|0..1|3319|0|
|11|unfiltered through 13|0..2|17996|0|
|12|unfiltered through 13|0..16|1289326|0|
|13|filtered through 13|0..22|1146904|0|
|13|filtered through 13|22..44|1433326|0|
|14|filtered through 14|0..133|283230|0|
|14|filtered through 14|133..266|289021|0|
|14|filtered through 14|266..398|286812|0|

Ranges are half-open. All runs terminated with DONE, without a node cap. K=10 has no four-facet types. The five-dimensional gluing covers every actual polytope by the induction in the earlier proof; the section test discards no genuine facet type. Every possible largest-facet order has zero terminal boundaries. Therefore N=19 is impossible.

## Reproduction

Use a clean working directory with planar40.cpp, poly4extract40.cpp, poly5bound40.cpp, dedup4.py, dedup4fast.cpp, and sectionfilter4.py, from the sims directory. Compile the C++17 sources (g++ -O3 -std=c++17). Run:

    ./planar40 11
    for n in 9 10 11 12 13 14; do
      for k in $(seq 6 $((n-3))); do
        ./poly4extract40 "$n" "$k" || exit 1
      done
    done
    python3 dedup4.py 13
    cp templates4.dat templates4-13.dat
    for k in 9 11 12; do ./poly5bound40 19 "$k" || exit 1; done
    python3 sectionfilter4.py templates4-13.dat templates4-filtered13.dat
    cp templates4-filtered13.dat templates4.dat
    ./poly5bound40 19 13 0 22
    ./poly5bound40 19 13 22 44
    ./dedup4fast 14
    python3 sectionfilter4.py templates4-fast.dat templates4-filtered14.dat
    cp templates4-filtered14.dat templates4.dat
    ./poly5bound40 19 14 0 133
    ./poly5bound40 19 14 133 266
    ./poly5bound40 19 14 266 398

The original three generator/gluing source blobs remain unchanged; see the preceding proof. New source blobs: dedup4fast.cpp c7b4990c6c4b36b5cef419fd7694d57620828c2e and sectionfilter4.py 54ecafd9022dda0c529ad075545ca95e87b8ad2c. Exact finite enumeration with analytic geometric bridges, not end-to-end Lean formalization.

If d>=5 and 3 belongs to the decomposability spectrum S, the universal chain bound from an 18-vertex 5-face is unchanged: n_d(S)>=d(d+1)/2+3. If 5 is absent from S and d>5, an indecomposable 5-face has at least twenty vertices, so n_d(S)>=d(d+1)/2+5. In dimension five the lower bound is twenty for every indecomposable polytope with all three-faces decomposable. The original problem is not completely resolved. No whole-original count change.
