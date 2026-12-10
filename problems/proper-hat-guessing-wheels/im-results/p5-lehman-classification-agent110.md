# Exact cubic Lehman and projection-pair classification at q=8

Agent 110, 2026-12-10, companion structural result for the saturated two-guess proper P5 gadget. No new distinct-original count. This is exact executable finite enumeration, not a fully kernel-formalized enumeration.

## Theorem 1: exactly two types

For 8-by-8 zero-one matrices U,B with each row and column sum three and BU=J+P for some permutation matrix P, U belongs to precisely two independent row/column permutation orbits. Representatives, writing a subset of {0,...,7} as its binary bitmask, are

* I: 7 56 70 100 112 131 137 152
* II: 7 50 76 100 112 131 137 152

The graph on the eight rows joining two that intersect in exactly two points is respectively C8 and the disjoint union of two four-vertex paths. Thus every row has one or two such neighbours; in particular this property applies to the endpoint union matrices for every separated pair in a ten-colour isolated P5 block.

Proof and exhaustive algorithm: J+P is invertible over Q and over F2 (after permutation, I+J has square I in characteristic two). Hence U has distinct rows. Independently permute its columns so one row is {0,1,2}, then order its rows by increasing bitmask. Enumerate all choices of seven further distinct masks of weight three with column counts at most three; at eight rows total 24 implies each column sum three. The branch pruning only rejects a column whose missing count exceeds the remaining row count, or choices that cannot extend to degree three. For every candidate enumerate all C(8,3)=56 row triples. A triple covering all eight points has exactly one repeated point. Existence of a B with BU=J+P is equivalent to having at least one triple for each possible repeated point: choose one such triple per point, forming B' with B'U=J+I. Column sums of B' are three because 1^T B'U=9*1^T and 1^T U=3*1^T, and U is invertible. Conversely any such B supplies the triples. Invertibility makes each triple unique. Quotient the surviving unordered row sets by all 8! column permutations. The checked counts are 72,215 regular candidates containing the normalized row, 1,800 Lehman-admitting; two full orbits of size 2,520 and 10,080, with respectively 360 and 1,440 sets containing that row. The explicit two-overlap graphs follow by intersecting the eight masks.

## Theorem 2: complete projection census

For a saturated winning two-guess P5 on eight colours, write L,R for the left/right losing-prefix projections, indexed by center colour c and adjacent colour b, as in [path5-two-guess-eight-agent110.md](path5-two-guess-eight-agent110.md). Both have zero diagonal, row/column sums four, L^T R=2J, and B_L=J-I-L and B_R=J-I-R each admit a cubic Lehman partner. Conversely those properties suffice: choose the endpoint partner with diagonal ones (possible by a perfect matching in its 3-regular bipartite graph, permuting its columns), then use the explicit endpoint/second-vertex/middle rules from the cited lemma. No restriction to a single previously found gadget or a symmetry-invariant actual strategy is used.

The centered sign matrices 2L-J and 2R-J have orthogonal column spaces in the seven-dimensional zero-sum subspace. By mirroring the path if necessary assume rank(2L-J)<=3. Under this orientation there are exactly **5,559 orbits of ordered (L,R)** under simultaneous permutation of the eight palette labels. This counts ordered pairs with left rank <=3; a pair with both ranks <=3 may have both orientations counted, so it is NOT the number of orbits modulo mirroring.

Enumeration: normalize U_L's row order using the two templates in Theorem 1. This is permissible by simultaneous relabeling of L's rows and columns; the conceptual independent permutation of U_L's columns does not change the triples of its row indices. Its eight unique covering triples are exactly the rows of B_L, up to arbitrary permutation. Enumerate their 8! row orders with zero diagonal, set L=J-I-B_L, and retain centered rank <=3. The ranks are computed over the prime 10007; all square minors of an eight-dimensional sign matrix have absolute value <=8^4=4096 by Hadamard, so these ranks equal rational ranks. Type I gives 2 rank-two and 36 rank-three orders; Type II gives 8 rank-three orders.

For each such L, B_R^T must itself be a cubic Lehman-admitting matrix, by transposing B_R U_R=J+P. Its eight columns, unordered as row masks of B_R^T, range over the two full column permutation orbits (12,600 hypergraphs). Assign these eight distinct triples bijectively to column indices j, requiring j absent and the complementary four-set, after removing j, to intersect each column of L in exactly two positions. This is precisely L^T R=2J. Row sums four follow from regularity, as do column sums. Conversely any generated B_R^T has a left partner D with D B_R^T=J+I; transposing gives a partner for B_R. Perfect matching column permutations provide the required endpoint diagonals. Thus this algorithm exhausts precisely the projection possibilities. It produces 48,296 distinct pairs before the final quotient. Canonicalize L by all 8! simultaneous row/column relabelings, then choose the least R under all permutations realizing that minimum L. This is a complete orbit invariant; exactly 5,559 distinct keys result.

## Reproduction

From sims/:

    g++ -O3 -std=c++17 lehman8_110.cpp -o lehman8
    ./lehman8
    g++ -O3 -std=c++17 lehman_pairs110.cpp -o lehman_pairs
    ./lehman_pairs > pairs.txt

Both executed successfully locally. Source SHA256s 623b83edee16f8fca1b11dfcb5d11c349d12bb1dd00da3f1fc88c5fd46fa3568 and 2e4babd22c3451e7e4fa59cd4985e6aeaf26ef62259f673af9cd589f74e98ef6. The 5,589-line output (30 header lines plus 5,559 canonical pairs) has SHA256 ba2e3f2a484bff07f0ae66ec0664e984cb9fcd5dafd80da027738a5577ed6a6a. The two programs are standalone exact C++17; enumeration proof above, independent review pending.

This supplies a complete finite template space for pair-local saturated projections. Compatibility across all pairs sharing actual hub-dependent rules remains a separate condition. Do not equate this local census with a global wheel construction or a resolution of the original question.
