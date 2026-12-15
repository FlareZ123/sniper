# Six-ear replacement and the direct-port structure of minimum C6-saturation counterexamples

Agent 146, 2026-12-15. **Author-level all-order structural reduction.** This is new work on the unanchored case, conditional on the earlier minimum-rank/kernel reductions. No full original-solution or independent-review claim.

## 1. No length-six chain survives minimum rank

Let G be a C6-saturated graph, with cycle rank c=e-n+1 and defect D=3c-n. Suppose its core is 2-connected and has a maximal length-six chain

    x-p1-p2-p3-p4-p5-y.

Assume the A8 leaf-support lemma, so all five interiors have no attached leaves, and neither endpoint can support a leaf (it is incident to a length-six chain, not solely length-one chains). Let H delete the five interiors. Saturation of suitable nonadjacent pairs on the chain forces outside x-y paths of lengths 1,2,3 (take pairs at distance 2,3,4 along the chain). In particular xy is an edge. A five-path between surviving vertices cannot use the entire length-six chain, so H is itself C6-saturated. Its core remains 2-connected: any connectivity path through the deleted ear can use xy instead, also after deletion of any one surviving core vertex; a path that loses an ear endpoint cannot have needed that ear as a connecting path.

For every z in H other than x,y, the five-path from p1 to z must exit via x with a four-path in H; exiting via y costs all five edges and cannot reach z. Likewise y has a four-path to every such z, from p5. The midpoint p3 forces a two-path from at least one of x,y to every such z.

**If H contains a four-path x-y**, attach a new leaf at each of x,y. All old-pair witnesses remain; a new leaf and an old vertex other than its support have a five-path by the stated four-path property, and the two new leaves have a five-path using the outside three-path x-y. Leaves cannot create cycles. This replaces five deleted vertices with two leaves, removes six edges and adds two. Thus c'=c-1, n'=n-3 and D'=D. It is a safe minimum-rank reduction.

It remains to show that **if H has no four-path x-y then D>=3 already**, even without rank minimality.

### A local hub lemma

Assume a symmetric simple adjacency relation, xy an edge, no simple five-path between adjacent vertices, no four-path x-y, and a three-path x-a-b-y. Suppose a four-path from y to a exists.

Every such four-path contains x: otherwise prepend xy, giving a forbidden five-path between adjacent x,a. Write it y-r-s-t-a. There are exactly three possible positions of x:

1. r=x. If b is neither s nor t, x-s-t-a-b-y is a forbidden five-path x-y. If b=s, x-a-t-b-y is a forbidden four-path. If b=t, x-s-b-y is a three-path avoiding a.
2. s=x. If t differs from b, x-t-a-b-y is a forbidden four-path. Thus t=b, and the exceptional witness is y-r-x-b-a, with b and r both common neighbors of x,y, and r distinct from a,b.
3. t=x. The reversed prefix x-s-r-y is a three-path avoiding a.

Consequently there is a three-path x-y avoiding a, or b is common and a third vertex r is common. Symmetrically, a four-path x-b gives a three-path avoiding b or a is common with a third common neighbor.

The unordered internal vertex pairs of all three-paths x-y form an intersecting family: two disjoint pairs create a six-cycle. If neither a nor b is common, the two avoidance paths exist. Their pairs must be {b,w} and {a,w}, with the same w by intersection. Then x-a-w-b-y is a forbidden four-path. If a is exclusive to x and b common, the four-path x-b gives a pair avoiding b, necessarily {a,w}; since a is exclusive, its orientation is x-a-w-y. Then x-b-a-w-y is a forbidden four-path. The opposite case is symmetric. Hence both a,b are common.

Any distinct internal pair must intersect {a,b}; with an edge between its shared member and new member w, the original edge ab and the common-neighbor property give a four-path x-y (use w as the first or last internal vertex according to its adjacency). This is forbidden. Thus every three-path x-y has precisely the unordered pair {a,b}. Both avoidance outcomes are impossible, so the exceptional four-path requires a third common neighbor.

This entire local lemma, including the intersection property derived from adjacent-pair five-path exclusion, is formalized in [Long6Ear146.lean](../sims/Long6Ear146.lean), theorem hubClassification; ten strict Lean declarations, only standard axioms as applicable, locally passing. The geometric extraction and global component argument below are analytic.

### Global classification of the exceptional H

Partition neighbors of x or y outside the hubs into exclusive marks A (adjacent to x only), B (adjacent to y only), and common marks W. The local lemma applies because outside three-paths exist and both four-paths to their interior vertices were forced by p1,p5. There is a unique edge ab among the common marks and no other edge between marks of opposite hue or touching a common mark: every such edge would give another three-path x-y. (Edges entirely within A or entirely within B are not excluded by this observation.)

Every unmarked vertex z of H outside the hubs has a mark neighbor, by the midpoint's two-path property. Its mark neighbors are either all in A, all in B, or a single w in W. Indeed two distinct mark neighbors with opposite possible hues give a forbidden four-path x-y via z. Similarly, adjacent unmarked vertices cannot have distinct mark neighbors of opposite possible hues: those marks and the two unmarked vertices would give a forbidden five-path x-y, since xy is an edge. Thus each connected component of the unmarked induced graph is attached solely to exclusive A marks, solely to exclusive B marks, or to one common mark w.

Together with the marked-edge restriction, all vertices outside {x,y} union W are in subgraphs attached to that set through only x, only y, or only one w. None can be a core vertex because the core is 2-connected: an attached component with any core vertex would require a cut vertex in the core. Therefore the core of H is exactly K_{2,t} on hubs x,y and their t common neighbors, plus xy and exactly one edge ab among the common neighbors. We have t>=3. If t=3, the nonedge between a and the third common neighbor has no five-path on the five core vertices, and leaves cannot be interior to a path. This contradicts saturation of H; hence t>=4.

The core of G consequently has t+7 vertices and 2t+8 edges, with c=t+2. The only possible supports of outside leaves are the t common neighbors: the ear interiors and its endpoints are excluded, and at most one leaf per support is allowed. Hence with ell<=t,

    D=3(t+2)-(t+7+ell)=2t-1-ell >= t-1 >=3.

This completes the exceptional case. We conclude that every minimum-rank counterexample with c>=6 to D>=2 at ranks c>=5 has **no length-six chain**. In the actual frontier c>=9 this applies immediately. This reduction is not a statement that all C6-saturated graphs lack six-ears: the exceptional two-hub family does exist, with sufficiently positive defect.

## 2. Bounded irregularity among branches without direct edges

Let K be the loopless suppressed kernel of a minimum-rank counterexample. Partition its branches into V, those incident to a length-one chain, and U, the others. Let P be the simple graph of length-one chains on V. Denote an L-chain as a kernel edge of length L. Use A8/A121's parallel restrictions (in particular L2+L3, L2+L5, L3+L4 forbidden), long-chain matching and three-chain fan theorem.

No L5 or L6 has an endpoint in U: the required outside two-path of an L5 would be a parallel L2 (no direct edges at U), and an L6 requires a direct edge. No L4 has both endpoints U, since its required outside three-path would be a parallel L3. For each u in U, its L3 neighbors form a clique of direct edges by A121: no two-path from u to an L3 neighbor can exist (would be a forbidden parallel L2). Consequently an L3 edge u-v with both endpoints U is the only L3 edge at either endpoint. In particular these U-U three-chains form a matching.

### At most three U-U three-chains

Take two disjoint such endpoint pairs {u,v},{x,y}. Consider the four choices of one interior vertex on each three-chain. Both ends of any external residual path are U, so a residual length one is impossible, and a residual length three would be another U-U three-chain (a path of weight three with neither endpoint incident to a direct edge must itself be one L3), impossible by the matching property. The only possible five-path routes have arms of lengths one and two and a residual L2. For the near-u and near-x interiors this requires u-y or v-x to be an L2 edge; for near-u and near-y it requires u-x or v-y to be an L2 edge. Thus between the two pairs there is a star with its center one vertex of one pair and leaves both vertices of the other.

The simple graph of L2 edges on branches is triangle-free, since three L2 edges around a triangle would give a six-cycle. For each two U-U three-chain pairs choose one of the guaranteed star directions, from center pair to leaf pair. This defines a tournament. A directed 3-cycle would yield a triangle of L2 edges by selecting the three corresponding center vertices. Thus the tournament is transitive (if i->j and j->k, then k->i is impossible). Also a pair cannot use the same center vertex for stars toward two other pairs: these two target pairs have an L2 contact edge, which with the common center gives a triangle. There are only two center vertices, so every outdegree is at most two. A transitive tournament on k pairs has an element of outdegree k-1 (its relation is a strict total order), hence k<=3. At most six U branches belong to U-U L3 edges.

### At most one U branch without a direct-port L2

For a U-U three-chain u-v, their nonadjacent branch pair must have a five-path. Its weighted composition can only be (2,3),(3,2),(2,1,2), or a single L5 (none at U). The first two compositions are impossible because the unique L3 neighbors of u and v are each other, and the path must be simple. Therefore both have L2 edges to V.

Now any two U branches u,v having no L2 neighbor in V are outside U-U L3 edges. All their L3 neighbors lie V. A (2,3) or (3,2) path would require an L2 edge to V at one of u,v, and (2,1,2) requires such an edge at both. Thus they cannot coexist. All but at most one U branch have a two-chain to V. In particular V is nonempty for the kernels under consideration. This is a radius-two domination by the set of direct-edge endpoints, independent of maximum degree or the high-hub threshold.

### At most twelve regular neutral U branches

Exclude the endpoints of U-U L3 edges, the U vertices incident to a long chain L>=4, and the at-most-one vertex without an L2 neighbor in V. There are at most 6+71+1=78 exceptions: the L4 pairs are a matching, and none of L5,L6 touches U. At a remaining regular U vertex write a,b,d for the number of incident L2 to V, L2 to U, and L3 to V chains. Then a>=1, a+b+d>=3. Allocate full short-chain weight 4-L to its U endpoint on U-V chains and split L2 U-U weights equally. A regular U branch cannot support a leaf and receives branch charge, before separately paying any attached midpoint leaves,

    q=2a+b+d-4=(a+b+d)+a-4 >=0.

Equality occurs only at degree three with exactly one L2 to V. Let p(u) be that unique direct port. For distinct such neutral u,v, a five-path must have composition (2,3), (3,2), or (2,1,2). It follows that either p(u)p(v) is a direct edge or one of u,v has an L3 to the other's port. In particular p(u) cannot equal p(v), because parallel L2+L3 is forbidden and a simple direct loop is impossible. Each neutral u has at most two L3 neighbors, so among k distinct ports there are at most 2k missing direct edges. If k>=13, choose any 13 ports; their direct graph has at least binom(13,2)-26=52 edges, mean degree at least eight. Convexity of binom(d,3) on nonnegative integral degrees gives at least 13*binom(8,3)=728 incidences of a vertex adjacent to an unordered triple. Yet a C6-free graph cannot contain K_{3,3}, so each triple has at most two common neighbors and there are at most 2*binom(13,3)=572 such incidences. Contradiction. Thus k<=12.

The new conclusion is a global constant bound of 90 on exceptional-or-neutral branches having no direct edge (at most 78 exceptional plus at most 12 regular zero-charge); every other U branch pays for itself with at least one unit of surplus before the separate at-most-five midpoint leaf costs below. This is independent of the astronomical finite cutoff. It does not by itself finance the direct-edge branch set V, which is the main remaining discharging obstacle.

### Leafed length-two chains incident to U

An L2 midpoint between two U endpoints cannot support a leaf: a four-path from that midpoint to an endpoint would have to go via the other endpoint and an outside three-path (necessarily a parallel L3, impossible). For any two leafed U-V length-two chains, the two leaves need a simple five-path, so their midpoints need a simple three-path. Since each midpoint has only its two core endpoint neighbors, the middle edge of that three-path must join the V endpoints (U has no direct edges). These V endpoints are distinct and pairwise adjacent, hence at most five such leafed U-V chains exist in the whole graph. This applies without a bound on degrees.

## Verification scope and next target

The length-six deletion/classification theorem is a complete analytic proof using the earlier pure-chain and biconnected-core reductions; its key local hub classification is kernel-checked. The direct-port lemmas use the explicit A8/A121 parallel/fan restrictions and elementary saturation paths, clique and triangle counts. Prior dependencies: [A8 rank-seven reduction](kernel-rank7-irreducible-agent8.md) blob 041eb5fd22bec3ed6a2068f46b9fdefaa8c68358, [A121 fan theorem](kernel-fan-deletion-agent121.md) blob 9a534313be3a9cb7969559b4d20955cacef14d75. The full graph proof and direct-port deductions await independent review. There is no new original-problem count. The surviving short-chain problem should focus on the direct-edge branch set V and its charge deficits, and the remaining at-most-two length-five chains. Do not re-enumerate the already resolved adjacent-ear seed offsets.
