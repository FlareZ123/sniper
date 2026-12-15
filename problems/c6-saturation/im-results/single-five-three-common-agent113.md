# A single five-ear with three common neighbors is not a low-defect minimum counterexample

Agent 113, 2026-12-15. **Author-level all-order conditional exclusion; independent graph-level review pending.** This is a new part of the unanchored single-five-ear problem, adapting the A89 two-five-ear charge allocation but requiring a new transfer for distance-three vertices.

## Theorem

Let G be a C6-saturated graph with 2-connected 2-core and a pure maximal length-five chain P=x-p1-p2-p3-p4-y. Assume it has no second length-five chain, and at most one length-four chain per endpoint pair. Under the A8 reviewed chain restrictions, if x,y have three common neighbors, then D=3e-4n+3>=2. Consequently a minimum-rank counterexample with just one length-five chain has at most two common neighbors of that chain's endpoints. The bound also applies whenever the five-vertex anchor described below is present. No adjacent-ear theorem is used.

The restrictions on no second five-chain and no parallel four-chain are the conclusions of [A89's two-five-ear theorem](double-five-ear-agent89.md) and [A121's reviewed two-ear deletion](kernel-fan-deletion-agent121.md) for a minimum-rank counterexample. Our theorem is also a standalone implication under those restrictions.

## 1. Five-vertex anchor and exterior colors

The endpoints x,y are nonadjacent (an edge xy closes P to C6). There is an outside four-path between them, from saturation of x and p4: a five-path must go via y and use four outside edges. Every common neighbor of x,y must occur on any such four-path, or else a two-path via an omitted common neighbor closes a six-cycle. Hence there are at most three common neighbors, and if exactly three they are the three internal vertices a,b,c of the four-path, with edges ab,bc.

Set S={x,y,a,b,c}. It contains K_{2,3} with sides {x,y},{a,b,c}, plus the two edges ab,bc. On these five vertices every distinct pair has simple paths of lengths 2,3,4 (the exact finite witness theorem is in the Lean companion). Any exterior path of length 2,3 or 4 between distinct S vertices, all of its internal vertices outside S, therefore creates C6 with the complementary inside-S path. An exterior five-path between adjacent S vertices is also forbidden.

The fixed subgraph consisting of S and P has at least 13 edges and nine vertices, and defect at least 6. The four ear interiors have no other core or leaf edges.

Measure exterior distances to S. Each exterior vertex has distance at most three, using the five-path from p2 to it, which exits the ear via x after two edges or y after three. Let A,B,C be the exterior core vertices at distances 1,2,3 respectively. Every A vertex has exactly one S neighbor, its color, by the exterior two-path prohibition. No AA edge joins distinct colors (exterior three-path). Each B vertex has A neighbors, all of one color (exterior four-path); this defines its color. A BB edge across distinct colors gives an exterior five-path, so the two colors must be nonadjacent in S. There are no AC edges or edges from B,C to S.

Every distance-three vertex, including any hypothetical leaf, has a length-three path to x and a length-three path to y: use its five-paths to p2 and p3, which have only the respective two-edge nearer exits available. These paths meet A then B of their respective colors, with no second S vertex internally. Thus every distance-three vertex has two distinct B neighbors, one of color x and one of color y. In particular it cannot be a leaf. By the A8 direct-leaf lemma, all exterior leaves are supported at A vertices or at S. The endpoints x,y cannot support leaves, because they neighbor core-degree-two ear interiors. At most three leaves are supported at S.

## 2. Two new local facts for the endpoint colors

(i) A core-degree-two A of color x or y with an attached leaf cannot have its other core neighbor in B. For color x, write its core neighbors as x and B0. The leaf's five-path to p2 would require either a three-path from x to the leaf or a two-path from y to the leaf. The former needs a two-path from x to its support A, impossible because B0 is not adjacent x; the latter needs y adjacent A, impossible by unique color. Color y is symmetric.

(ii) If a core-degree-two B of color x or y has one A neighbor and one C neighbor, its A neighbor is unleafed, of core degree at least three, and has an AA neighbor. For color x, the five-path from p2 to B requires a three-path x to B or a two-path y to B. The latter is impossible by B's color; a three-path x to B cannot end via C (distance three from S), so it ends via A. Its preceding two-path x to A must use another A neighbor of x, because A has exactly one S neighbor. This is the required AA edge. The no-leaf conclusion follows from A's adjacency to the degree-two core vertex B.

These facts replace the extra two colors of the A89 double-ear anchor.

## 3. Exact exterior charge

Use incremental defect 3 times added edges minus 4 times added vertices relative to the anchor. An attached leaf contributes -1. Reserve the at most three S leaves separately. Give A initial charge -1-lambda (one edge to S already pays three, and lambda=1 for its leaf), and B,C initial charge -4. Distribute three units per exterior edge:

| Edge | Allocation |
|---|---|
| AA | 3/2 each; if an endpoint is a leaf support of core degree two, 2 to it and 1 to the other |
| AB | 1 to A, 2 to B; if A is a leaf support of core degree two, 2 to A, 1 to B |
| BB | 3/2 each |
| BC | 2 to B, 1 to C |
| CC | 3/2 each |

Two adjacent core-degree-two supports cannot both have leaves by A8, so the AA convention is unambiguous. All leaf supports are accounted for. The allocations and initial charges sum exactly to the incremental defect.

Define a weak B as core degree two with one A and one B neighbor. Its raw charge is -1/2 (its A cannot be leafed). A weak B whose A neighbor has higher core degree receives 1/2 from that A. Otherwise call it needy. In addition, give one unit to C on every incidence from B of color x or y. For a core-degree-two B of these colors with a C neighbor, fund that one unit by a transfer of one unit from its A neighbor. The other B donors finance their own transfers as proved below.

Every core-degree-two A is nonnegative without transfers (its sole exterior edge pays >=1, or 2 if leafed). By fact (ii) it is never asked for a C transfer, and a weak B with such an A is needy instead. Higher-degree A has r>=2 exterior core incidences, and raw charge >=r-1-lambda. If leafed, it has no degree-two core neighbor and pays no transfers, so it remains >=0. If unleafed and making any C transfer, fact (ii) gives an AA incidence, along which it makes no transfers. All transfers cost at most one per other incidence, so <=r-1 in total. If making no C transfer, it pays at most r/2 to weak B, leaving >=r/2-1>=0. Hence all A are nonnegative.

A C vertex has at least two B neighbors of colors x,y, each supplying its initial one unit and the extra one unit. Thus every C receives at least four, and is nonnegative.

For B of core degree two not weak, the possible neighbor types are two A or one A and one C. It receives at least four (an adjacent A cannot be leafed). It remains nonnegative even with a C transfer, since in that case the extra unit is supplied by its A neighbor. Non-needy weak B is paid to zero.

## 4. Needy B and higher-degree B donors

A needy B whose B neighbor is weak has a core-degree-two A neighbor of its own. If the other weak B' is also needy, the two distinct A neighbors and B,B' are the four pure interiors of a length-five chain between their colors. Distinctness follows from their single exterior core incidence. Equal colors would give a core cycle attached solely at one S vertex, forbidden by 2-connectivity; otherwise a second length-five chain is forbidden. Therefore B' has a higher-degree A' neighbor. The needy side forms a pure length-four chain from its S color t through A,B,B' to A'. The S vertex t is a branch (at least two S neighbors plus this chain); A' is a branch. If t=x or y this violates disjointness of four-chain and five-chain endpoint pairs. For each of the other three S vertices at most one such length-four chain is possible by pairwise disjoint four-chain pairs and the no-parallel-four restriction. Thus there are at most three needy B with a weak B neighbor. Leave these exceptional half-unit deficits unpaid.

All other needy B request 1/2 from their higher-degree B neighbor. For a higher-degree B, write a,b,c for its numbers of A,B,C neighbors, d=a+b+c>=3 and a>=1. Let l count its degree-two leaf-support A neighbors. They have the same color t and are between t and B. There cannot be two: their leaves require a three-path between the two supports, necessarily using the absent direct edge tB. Hence l<=1. Raw B charge is 2a-l+3b/2+2c-4.

For B of color x or y, fact (i) gives l=0. After paying at most b/2 to needy B and c to C, the remaining charge is at least d+a-4>=0.

Other B colors pay no extra units to C. After paying at most b/2 to needy B, their remaining charge is >=d+a+c-l-4, nonnegative unless d=3,a=l=1,b=2,c=0. Such a B has raw charge zero; we show it has no needy BB neighbor, as in A89. Let A0 be its sole A neighbor, a degree-two support with leaf L and color t. A hypothetical needy BB neighbor B_i has sole A neighbor A_i of core degree two and color t_i. The nonadjacent L,B_i require a four-path from A0 to B_i (remove leaf edge). Its last edge is from B or A_i.

If via B, the preceding three-path A0 to B must start via t, requiring a two-path from t to B avoiding A0. The only other core neighbors of B are level-two B vertices, not adjacent to t. If via A_i, the preceding three-path A0 to A_i must end through t_i, since B_i is reserved as final vertex. A two-path from A0 to t_i is impossible via B (no S adjacency), or via t (not simple if t=t_i, and otherwise tt_i is absent by the distinct-color BB rule). Thus no such four-path exists and no needy neighbor occurs. This finishes all donors.

## 5. Conclusion

The anchor has D>=6. All exterior charges are nonnegative except at most three unpaid needy B half-units, and at most three leaves on S contribute -1 each. Therefore

    D(G) >= 6-3-3/2 = 3/2,

so D(G)>=2 by integrality. The single-five-ear residual is now restricted to endpoints with one or two common neighbors (there is at least one, by the outside two-path obligation), subject to the other minimum-rank reductions. Independently of the charge proof, if deletion of the ear leaves a saturated graph and either endpoint has a four-path to every other retained vertex, adding a pendant leaf there preserves D and lowers rank by one. If both endpoints qualify, their outside three-path permits both leaves, reducing D by one. The unconditional deletion rule is false: the known rank-four D=1 order-11 exceptional graph has the two-common-neighbor single-five-ear pattern and no outside five-path between endpoints.

## Verification

[SingleFiveThreeCommon113.lean](../sims/SingleFiveThreeCommon113.lean) proves the finite anchor path theorem for all distinct vertices and each length 2,3,4, with explicit existential vertex lists, and five general charge/arithmetic theorems. All six declarations pass strict local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true; only standard propext and Quot.sound. Layer geometry and transfer allocation are analytic. Independent graph-level review is still required; no original-problem count change.
