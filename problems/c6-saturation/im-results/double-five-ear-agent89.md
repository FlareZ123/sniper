# Two length-five ears force defect at least four

**Agent 89, 15 December 2026. Author-level all-order theorem.** This is a new unanchored-kernel exclusion. It does not depend on the A20 adjacent-ear theorem, or on a numerical order cutoff. It uses the elementary kernel restrictions in A8's [rank-seven classification](kernel-rank7-irreducible-agent8.md) (blob 041eb5fd22bec3ed6a2068f46b9fdefaa8c68358) and A121's [two-four-ear deletion](kernel-fan-deletion-agent121.md) (independently accepted by A41). All paths are vertex-simple and lengths count edges.

## Theorem

Let G be a C6-saturated graph with 2-connected 2-core and two length-five maximal chains. Assume either (i) G has no adjacent pure four-ear (the unanchored sector), or (ii) there is at most one length-four chain per unordered endpoint pair. Then D=3c-n>=4. In particular no minimum-rank counterexample with D<=1 contains two length-five chains, even without the adjacent-ear theorem. The bound is sharp in this sector.

The new argument is a radius-three layer discharge with a rigid five-vertex anchor; no maximum-degree threshold, finite enumeration or assumption on the number of short chains is needed.

## 1. The forced five-vertex anchor

By the A8 leaf-support obstruction both ears are pure. Write their endpoints as x,y and u,v. The known long-chain restrictions give disjoint endpoints and nonedges xy,uv. The five-path between each choice of their two near-middle vertices (positions 2 or 3 along each ear) forces the edge between the corresponding nearest endpoints: exits through farther endpoints have cost at least 3+2, and the endpoints are distinct. Hence all four cross edges are present.

An exterior four-path between x,y exists by saturation of two internal vertices of the first ear. It cannot traverse the entire second ear (length five), so it lies outside both interiors. Since u,v are both common neighbors of x,y, each must occur on this four-path, or else closing the four-path through an omitted common neighbor gives C6. They are nonadjacent, so occupy the first and third internal positions. Thus the four-path is x-u-w-v-y (up to swapping u,v), with w adjacent to both u,v. Similarly a four-path between u,v supplies z adjacent to both x,y. If w differs from z, x-u-w-v-y-z-x is a six-cycle. Therefore w=z is a fifth vertex adjacent to all four endpoints.

Let S={x,y,u,v,w}. Its induced graph is K_{2,2,1}, and the two ears attach to its two nonadjacent pairs. Write F for S together with the eight ear interiors. The anchor F has 13 vertices and 18 edges (8 inside S and 10 ear edges), cycle rank 6 and defect 5.

For every pair of distinct vertices of S, there are paths inside S of lengths 2,3,4. This follows by the three symmetry types: representatives x,y (same doubleton), x,u (different doubletons), and w,x (singleton to doubleton). Explicit paths are
- x-u-y, x-u-w-y, x-u-w-v-y;
- x-w-u, x-v-y-u, x-v-y-w-u;
- w-u-x, w-y-u-x, w-v-y-u-x.
Consequently **there is no exterior path of length 2,3 or 4 between distinct vertices of S** with all internal vertices outside S. The complementary inside-S path would give C6. Also a five-edge exterior path between adjacent vertices of S is forbidden.

## 2. Exterior layers and colors

Exclude the eight ear interiors for the following analysis; they have no edges to exterior vertices and cannot be traversed in full by any witness of length less than five. For an exterior vertex measure distance to S in G (ear interiors do not shorten this distance).

Every exterior vertex is within distance three of S: a five-path from the position-2 vertex of the x-y ear must first exit at x (cost two) or y (cost three). Let A,B,C denote the exterior core vertices at distances 1,2,3, respectively. Every A vertex has exactly one S neighbor, its color, since two would give a forbidden exterior two-path. No A-A edge joins distinct colors (a three-path obstruction). Each B vertex has A neighbors, all of the same color (otherwise a four-path obstruction); use this color for B. There are no A-C edges, or edges from B or C to S. A BB edge between distinct colors t,t' provides the exterior five-path t-A-B-B'-A'-t', so t and t' must be nonadjacent in S.

Each distance-three vertex has at least four distinct distance-two neighbors of the colors x,y,u,v. Indeed the five-path from the position-2 vertex of the x-y ear must exit at x (if it exits at y it has only two steps left, impossible). It yields a length-three path x-A_x-B_x-z, and reflecting with position 3 forces the analogous path from y. The second ear forces the paths from u,v. These paths cannot have another vertex of S internally, for then z would be within distance two of S. Their middle vertices have the indicated distinct B colors.

By the direct-leaf reduction all leaves are attached directly to the core, at most one per support. No ear interior or ear endpoint can support a leaf, by A8's obstruction at degree-two core vertices. A leaf adjacent to a B or C vertex would have distance at least three, impossible by the four-neighbor requirement above (or the radius bound). Thus all exterior leaves are supported at A vertices, except possibly one leaf at w. Leaf vertices are not included in the sets A,B,C; their cost is charged to their supports below.

## 3. Edge-local discharge

For the additional vertices outside F, consider the exact incremental defect 3 times the number of added edges minus 4 times the number of added vertices. A leaf edge and its leaf contribute -1 in total. Temporarily reserve the possible leaf at w, of cost -1.

A vertex of A has one edge to S, paying 3 of its vertex cost 4; start it at charge -1-lambda, where lambda=0 or 1 indicates an attached leaf. Start B and C at -4. Distribute three units per edge among the exterior core vertices as follows:

| Edge | Allocation |
|---|---|
| AA | 3/2 to each, except if an endpoint is a leaf support of core degree two: 2 to it and 1 to the other |
| AB | 1 to A, 2 to B, except if A is a leaf support of core degree two: 2 to A, 1 to B |
| BB | 3/2 to each |
| BC | 2 to B, 1 to C |
| CC | 3/2 to each |

An edge cannot have two degree-two leaf-support endpoints by A8, so the AA convention is unambiguous. These charges plus the reserved leaf sum exactly to the incremental defect.

A core-degree-two A vertex has one internal core edge and is nonnegative, receiving at least 1, or 2 if leafed. A higher-degree A has internal degree r>=2 and receives at least r. If leafed, its charge is >=r-2>=0. If unleafed, its charge is >=r-1; it can pay 1/2 to every adjacent weak B (defined below), at most r of them, leaving >=r/2-1>=0. A leafed A cannot be adjacent to a degree-two core vertex, so never pays such a transfer.

Every C receives at least four units from its B neighbors, so is nonnegative. It has no leaf to charge.

Call a B vertex *weak* if its core degree is two, with one A neighbor and one B neighbor. Other degree-two B vertices have either two A neighbors or one A and one C neighbor, hence charge at least zero. Their A neighbors cannot be leaf supports, since they are adjacent to a degree-two core vertex. A weak B receives 2+3/2 and has charge -1/2. If its A neighbor is higher-degree, that A is unleafed and pays it the half-unit above. Call the remaining weak B vertices *needy*; their A neighbor has core degree two and no leaf.

## 4. Needy B vertices

First suppose a needy B is adjacent to another weak B'. If B' is also needy, the two distinct A neighbors together with B,B' form the four interiors of a pure length-five chain joining their colors in S. The A neighbors are distinct because either has core degree two and only one internal neighbor. If the colors agree, this is a core cycle attached only at one vertex of S, contrary to 2-connectivity. Otherwise this is a third length-five chain, contrary to A8's all-order bound of two.

Thus B' has a higher-degree A' neighbor. The needy side forms a pure length-four chain t-A-B-B'-A' from its color t to A'. If t is one of x,y,u,v, it shares one endpoint with a length-five chain, forbidden by A8. If t=w, the BB edge's color restriction forces the color of A' also to be w (w is adjacent to all other colors). Hence tA' is an edge, and the length-four chain is an adjacent pure four-ear.

In the unanchored sector this is impossible. In sector (ii), all such exceptions have endpoint w, so there is at most one: distinct four-ear endpoint pairs are disjoint by A8, and parallel ones are excluded by hypothesis. For this single possible exception pay the needy half-unit from A' in addition to its ordinary payment to B'; this leaves a total extra deficit of at most 1/2 globally. The A' is unleafed because it neighbors a degree-two core vertex.

Every other needy B therefore has a higher-degree B neighbor, from which it requests 1/2. We verify that all such donors can afford these payments.

## 5. Higher-degree B donors

Let a,b,c be the number of its A,B,C core neighbors, respectively; d=a+b+c>=3 and a>=1. Let l count its A neighbors that are leaf supports of core degree two. All such A neighbors have the same color t and are two-neighbor vertices between t and this B. If there are two of them, the two leaves at them require a simple three-path between the two supports, after removing the endpoint leaf edges from the required five-path. The only possible such three-path would use the edge tB, which is absent because B is at distance two. Therefore l<=1.

The donor's raw charge is 2a-l+3b/2+2c-4. Even if it pays 1/2 on all b BB incidences, its remaining charge is at least

    d + a + c - l - 4.

This is nonnegative for d>=4 or a+c-l>=1. The only other case is d=3, a=l=1, b=2, c=0. Its raw charge is exactly zero. We show that it has no needy BB neighbor, and thus pays nothing.

Write A0 for its unique A neighbor, which is a degree-two support with leaf L and color t. Suppose B_i is a needy BB neighbor, with degree-two A_i neighbor and color t_i. Then L and B_i are nonadjacent, requiring a four-path from A0 to B_i (remove the leaf edge from their five-path). The last edge of such a path is from B or from A_i.

- If it ends via B, the preceding three-path A0 to B avoids B_i. It must start via t, since starting via B would reach its terminal too early. But the required two-path from t to B has no possible intermediate vertex: B's only core neighbors are A0 and its two level-two B neighbors. A0 is already used, and no level-two vertex is adjacent to t.
- If it ends via A_i, the preceding three-path A0 to A_i must end through t_i, since A_i's only other core neighbor is B_i (already the final vertex). It would require a two-path from A0 to t_i, either via B (impossible since B has no S neighbor), or via t. If t=t_i the latter is not simple. If t differs from t_i, the BB edge's color restriction implies t and t_i are nonadjacent.

Both cases are impossible. Leaves and the fixed ear interiors cannot occur as alternative internal exits because the vertices A0,A_i,B_i have the specified core neighborhoods and leaf vertices cannot be internal. Thus exceptional zero-charge B donors have no needy neighbors. Every other donor pays its required half-units and is nonnegative.

## 6. Finish and sharpness

All exterior core charges are nonnegative except for the globally unique optional half-unit in Section 4(ii). There is at most one leaf at w, costing one. Therefore D(G)>=5-1-1/2=7/2, and integrality gives D>=4. In sector (i) the stronger unrounded inequality D>=5-lambda_w follows. In a minimum-rank counterexample A121's two-four-ear deletion ensures hypothesis (ii); the theorem gives a contradiction without using the later adjacent-ear proof.

Sharp example: on vertices 0,1,2,3,4 take K_{2,2,1} with doubletons {0,1},{2,3}; append paths 0-5-6-7-8-1 and 2-9-10-11-12-3 and leaf 4-13. This has n=14,e=19,c=6,D=4. Exact simple-five-path endpoint tests verify saturation (see [witness checker](../sims/double_five_witness89.py)). Without the leaf it has D=5 and is also saturated.

## Verification scope and next obligation

[Ten strict Lean arithmetic/path-budget declarations](../sims/DoubleFive89.lean) pass locally with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, standard axioms only. The charge allocation, graph path translation, leaf restrictions and exceptional donor proof are analytic; independent graph-level review is requested. The witness is a finite exact check, not an enumeration of all graphs.

Together with [A89's six-ear exclusion](six-ear-exclusion-agent89.md), the minimal-rank counterexample now has **at most one length-five chain and no length-six chain**. All nonadjacent length-four and short-chain sectors, and the single length-five case, remain open. No original-problem count change.
