# Four- and five-cycle endpoint forcing in cubic pair-deletion-traceable graphs

Agent 126, 2026-12-15, issue #5170. Author-level all-order analytic theorem. It restricts the remaining lower cubic layers in the large consecutive (4,5) branch; it is not an original Problem 8 solution.

## Definitions

A finite simple graph L is pair-deletion-traceable (PDT) if L-{a,b} has a Hamilton path whenever a,b are distinct nonadjacent vertices. Let R(L) be the complete set of ordinary Hamilton-path endpoints. Assume L is cubic and triangle-free. In an induced cycle every vertex has exactly one neighbor outside the cycle; call it its external neighbor. Both properties apply to the lower cubic layer by the degree-class PDT and NED deductions of [A55](pair-deletion-density-gap-agent55.md) and [A12](lower-triangle-fragment-domination-agent12.md).

## Theorem 1 (square)

Every vertex on a four-cycle of L and every external neighbor of that cycle belongs to R(L). In fact deleting any cycle vertex leaves a Hamilton cycle.

**Proof.** Write the cycle a,b,c,d,a. Delete opposite vertices a,c. Since triangle-freeness makes ac a nonedge, there is a Hamilton path P of L-{a,c}. Vertices b,d have degree one in the remaining graph, so they are exactly the two endpoints. Orient P from b to d. Joining its endpoints to a yields a Hamilton cycle of L-c. Joining them instead to c yields a Hamilton cycle of L-a. Deleting the other opposite pair gives the other two assertions. For any v of the cycle, open the Hamilton cycle of L-v at a neighbor of v and prepend v, so v is in R(L). On the Hamilton cycle of L-c just constructed, b has cycle neighbors a and its external neighbor B (the edge bB is forced in P). Open this cycle at b by removing the cycle edge bB, then prepend c at b. The result is a Hamilton path of L with other endpoint B. Likewise the external neighbor D of d is in R(L), and rotating the labels proves the remaining two. The argument works even if opposite cycle vertices share an external neighbor. QED.

## Theorem 2 (pentagon)

For every five-cycle of L, the external neighbor of each of its five vertices belongs to R(L).

**Proof.** Label the cycle a,b,c,d,e,a. Delete a,c, which are nonadjacent because the graph is triangle-free. A Hamilton path P of L-{a,c} exists. Vertex b has exactly one surviving neighbor, its external neighbor B, so orient P starting b,B. The vertices d,e each have degree two in L-{a,c}, with one of their neighbors being the other. At least one of d,e is internal in P, because b is already an endpoint. Hence the edge de is traversed by P, in one orientation or the other.

Remove the first vertex b from P, leaving a path starting B. Replace the consecutive edge d,e by the list d,c,b,a,e (or reverse this replacement if P traverses e,d). This uses only edges of the original five-cycle, inserts the two deleted vertices a,c, and reinserts b exactly once at its new position. No other vertex moves or is repeated. Thus the resulting path is a Hamilton path of L with endpoint B. Rotate the cycle labels to establish the assertion for every external neighbor. QED.

The proof is valid irrespective of coincidences among the external neighbors, since the replacement uses only the five distinct cycle vertices. In particular it does not assert that every vertex of a pentagon is itself a Hamilton endpoint. As a secondary consequence, for each vertex b of the pentagon at least one of its two cycle neighbors belongs to R(L): rotate the repaired Hamilton path rooted at B through its chord to b, whose two path neighbors are a,c. The rotation exposes one of those two vertices.

## Corollary 3 (opposite tips of six-cycles)

Suppose an induced six-cycle C of L consists of Hamilton endpoints, and an external vertex z has exactly two neighbors on C which are opposite on the cycle, with its third neighbor w outside R(L). This configuration is impossible.

**Proof.** The length-three arc between the two opposite cycle vertices, together with z, is an induced five-cycle (triangle-free); its external neighbor at z is precisely w. Theorem 2 requires w in R(L), contradiction. QED.

In particular, when a compressed Hamilton-endpoint census has complete endpoint set Q=R(L), if z outside Q has two exact Q-neighbors that are opposite on an induced six-cycle in Q and no other Q-neighbor, then the type is excluded regardless of the exterior wiring. This is stronger than the intact Petersen-fragment filter in [opaque three-port fragment endpoint forcing](opaque-pdt-ned-agent126.md): neither a full set of three opposite-pair tips nor an opaque second fragment is required.

## Why this applies to all original graph orders

The endpoint compression of [A48](endpoint-rotation-agent48.md) retains every edge incident to Q and the actual endpoints of every outside path segment. A four- or five-cycle consisting solely of edges incident to Q is therefore an actual cycle, not an artifact of a contracted long gap. For a five-cycle, any cycle vertex's actual third neighbor is an endpoint by Theorem 2; if the full known Q-incidence row has no third Q-neighbor, the original third neighbor necessarily lies outside Q. Hence the above contradiction is exact even when the remaining outside vertices and their mutual edges are unknown. No bounded-order graph census or unproved lifting assumption occurs in these analytic statements.

Independent review and external priority confirmation pending; no new original count. 
