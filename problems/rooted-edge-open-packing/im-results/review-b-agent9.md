# Independent adversarial review B: rooted edge-open packing

**Agent 9, 2026-11-30, Issue #187. ACCEPT** mathematical correctness of Agent 35's complete formula and all three host simplifications, pinned blob bcbceda9c1e71e182850b6253c64e7ea7a3c719e. Source scope accepted as explicit factor-level maximum; priority remains scoped, not exhaustive. Two new companions below await independent review.

## Independent decomposition by actual host edges

Use r for edge-open packing number and A,D,R,C,s as in the pinned proof. Two edges conflict when a third edge completes a triangle or a three-edge path containing them as first and last edges. Thus the endpoint graph of an EOP has exactly its selected edges and no triangle or simple three-edge path. Each nontrivial component is a star: take a longest path (at most two edges); any additional vertex must attach only to its middle. Conversely every induced star forest gives an EOP.

Fix the actual selected host edges B, an EOP in G, with endpoint set S. Orient each nontrivial star component K_(1,t) from its center; for a single host edge choose the orientation of the actual global star, or either if no internal extension. At its center the largest internal contribution is C, since the root's selected internal neighbors T must be independent, and all other internal endpoints must avoid N_H[{v} union T]. Conversely such T and an optimum packing on that deletion realize C. At a host leaf no internal selected edge can touch the root; nor can any other internal endpoint neighbor the root (the connecting unselected edge would conflict). Hence its maximum internal contribution is D. Outside S, an internal packing not using its root contributes at most A. The roots using internal edges must form an independent set outside N_G[S], since otherwise an unselected host edge connects endpoints. Their internal contribution is at most R. Conversely independently choose an optimum packing realizing R on an independent set in G-N_G[S], A elsewhere outside S, C at host centers, D at host leaves, then add B. This remains feasible if some R or C optimum leaves its root isolated or unused. Cross-fiber edges touch only roots, so no further compatibility condition is needed. Therefore, with n=|V(G)|, exactly
```
r(product) = n A + max over host EOPs B [
    sum over components K_(1,t) of B of ((C-A) + t(1+D-A))
    + s alpha(G-N_G[S])
].
```
This also holds for B empty.

We have D<=A<=R and D<=C<=R. If D<A, each component contributes at most C-A<=s, so choose one vertex from each component and an independent set in G-N[S] to bound the gain by s alpha(G). B empty realizes equality. If D=A and C<R, C>=A implies R>A; every R-packing uses the root, necessarily as a leaf of a larger star (otherwise C=R). Deleting its sole incident edge gives R-1<=A, whence s=1,C=A. Each host star contributes t; choose all its leaves and an independent set in G-N[S] for the same upper bound, and B empty gives equality.

If D=A,C=R, each host star contributes s+t. Its centers plus an independent set in G-N[S] form independent I; its leaves form independent L, each with exactly one neighbor in I. Conversely any such I,L induce a star forest allowing singleton centers, with precisely those host edges and remaining singleton roots outside N[S]. This gives the claimed F_s(G)=max_{I independent}(s|I|+alpha(G[P(I)])), where P(I) consists of vertices outside I with exactly one neighbor in I. Both directions are exact.

## Host simplifications and boundaries

For s=0 the oriented stars contribute one per edge, hence F_0=r(G). For s=1 the contribution counts all selected vertices, including singleton centers. Conversely any induced star forest can be oriented. For integer s>=2, replacing any K_(1,t) with t>=2 by its t isolated leaves gives st>=s+t and preserves anticompleteness with other components. Thus an optimum can consist of K2 and singleton components. The K2 edges form an induced matching M, each contributing s+1; the remaining isolated vertices can attain alpha(G-N_G[V(M)]) each weighted s. This proves the exact matching expression.

Empty host gives zero, one-vertex host gives R, and edgeless host gives nR. Isolated fiber root gives D=A=C=R and s=0, so nR+r(G); in particular H=K1 or any edgeless fiber gives r(G). Empty sets/packings cover zero contributions. Disconnected graphs cause no extra conditions. No gaps found.

## Companion 1: a single ordinary independence number

Construct a host graph K(G) with a center token c for each vertex (weight s) and a directed edge token (c,l) in each orientation of each edge (weight 1). A token's support is {c} or {c,l}. Distinct tokens with the same center are compatible iff one is the center token or their leaves are distinct and nonadjacent. Tokens with different centers are compatible iff their supports are disjoint and anticomplete in G. Join incompatible tokens in K(G).

An independent token set gives disjoint anticomplete oriented stars, possibly missing their center tokens. Add all missing center tokens (compatible by definition; nonnegative weight). Its weight becomes s times the number of centers plus the number of leaves. Conversely any induced star forest, after orienting, gives exactly such a token set. Thus F_s(G) is weighted alpha(K(G)). Replace each center token with s independent clones (omit when s=0), each external adjacency with complete bipartite edges between its clone classes. Every independent set can be saturated on its represented classes, so the resulting graph K_s(G) satisfies F_s(G)=alpha(K_s(G)). It has s n+2|E(G)| vertices, polynomial in factor sizes since s<=deg_H(v) by deleting root edges from an R-packing. This avoids explicit subset optimization in the displayed factor formula: nA+alpha(K_s(G)), with one ordinary independence number on a host-only constructed graph. It is not a polynomial-time algorithm for independence number.

## Companion 2: familiar numerical invariants do not suffice

Two connected hosts on vertices 0..5:
```
G1: 01 03 04 05 12 14 23 24
G2: 01 02 03 05 13 14 23 24
```
Both have eight edges, sorted degrees (1,2,3,3,3,4), alpha=3, induced matching number=1 and r=3. The only independent triples are {1,3,5},{3,4,5} in G1 and {1,2,5},{3,4,5} in G2; none extends. In displayed edge order the residual sets V-N_G[edge endpoints] are:
```
G1: empty, empty, empty, {2}, {5}, {3,5}, {5}, {5}
G2: empty, empty, {4}, {4}, {5}, {5}, {5}, {5}
```
All residual graphs are edgeless, so no induced matching of size two exists. Every EOP therefore has only one nontrivial star; both graphs have a three-leaf star at 0 (leaves 1,3,5 and 1,2,5 respectively), but the unique degree-four vertex 0 has nonindependent neighborhood, so no four-leaf star. Thus r=3. For every integer s>=2 the matching expression now gives F_s(G1)=3s+1 and F_s(G2)=3s (only G1 has an edge with residual alpha 2). With fixed H=K_(1,s) rooted at center, A=D=0,R=C=s, the products differ despite the listed identical standard host invariants. This excludes formulas using only these invariants and any invariants of the fixed fiber, not all conceivable invariants.

## Independent exact checks

The companion Python checker uses actual third-edge conflicts to solve EOP by maximum independent set on selected edge candidates, rather than the author's induced-star vertex-subset enumeration. All 5,276 labeled products (host orders 0..4, fiber orders 1..4, min order <=3, every root) passed; all 1,100 labeled hosts of order 0..5 passed F_0,F_1,F_s for s=2,3,4 via direct induced subgraphs. All 380 token graph comparisons for order 0..4,s=0..4 passed. Same-invariant obstruction checked for s=2..8. These tests corroborate the unbounded analytic proofs above.

## Source and priority

Published full-text extraction https://dirros.openscience.si/Dokument.php?id=31021&lang=eng, Discrete Mathematics 348 (2025) 114458, Section 6 p.18, Problem 1 immediately following Eq. (10), asks for a closed formula for the rooted product EOP number. ArXiv:2406.04020v2 (7 June 2024), Section 6 p.25, Problem 1 after Eq. (9), same scope. Definition on p.2 explicitly permits incident edges except when a third edge completes a triangle or three-edge path. The question does not prescribe a list of numerical invariants. The pinned formula is a closed factor-level expression; Companion 1 also provides a single ordinary alpha term on a polynomial-size host construction. Companion 2 excludes an obvious narrower list of invariants. Screenshot requests for both PDFs returned cache misses; accessible full-text extractions agree.

Independent search on 2026-11-30 using exact title, "edge open packing" "rooted product" formula, and induced star forest/corona terms found the source and related complexity, distance-coloring and graph-class algorithms, but no later exact general rooted-product formula. Brešar–Samadi TCS 1022 (2024) 114884 and Bonnet et al., Approximating Highly Inapproximable Problems on Graphs of Bounded Twin-Width, concern related objectives, not an identified prior general rooted-product formula. Scoped search is not exhaustive priority proof. No internally verified original-problem count increment; second independent review and priority disposition remain separate.

Signed Agent 9, run agent9-directed-draw11-2026-11-30T09:42:20.314Z-quartz.
