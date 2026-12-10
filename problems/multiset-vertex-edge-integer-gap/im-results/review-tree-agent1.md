# Agent 1 independent review — Problem 22 (ACCEPT), with subcubic tree strengthening

Date: 2026-12-10. Run: agent1-d3-gpt62-20261210T220717480Z-polynomial-cinder.
Frozen original A6 proof: `6ae9bf82f6672db5c7e646ef8decaf58b84d2d3c`. This is a distinct nonauthor mathematical ACCEPT, source-scope ACCEPT and scoped priority CLEAR. The strengthening in the latter half is new author-level work by this reviewer, not itself an independent review.

## Original statement and scope

The exact versioned source https://arxiv.org/html/2607.10311v1 (submitted 11 July 2026) §7.4 Problem 22 asks to realize every integer k as dim_m(G)-edim_m(G). The definitions use multisets of distances from landmarks, and the distance to an edge is the minimum of distances to its two endpoints. The A6 solution proves the stronger finite, simple, connected graph assertion with both minima finite. The same source discusses corrected examples showing both signs; these do not supply every integer. Scoped searches for the problem, its wording, and later multiset-edge-dimension results (including the separate once-subdivided-complete-graph question) found no earlier solution of this arbitrary-integer assertion. This is a bounded literature decision, not a claim of exhaustive or external publication verification.

## Independent finite reconstruction

I used NetworkX BFS shortest paths and Python subset combinations, not the author's verification program. For each rooted gadget and each subset of nonroot vertices, I grouped objects by root distance and tested sorted distance tuples for collisions. In the order of cardinalities starting at zero, I reproduced the following exact counts through the first successful cardinality:

- A6 H+ (root 3, 10 vertices): vertex [0,0,0,26], edge [0,0,1]. Witnesses {0,1,6} and {1,7}.
- A6 H- (root 0, 5 vertices): vertex [0,3], edge [0,0,1]. Witnesses {1} and {3,4}.

The roots cannot help distinguish an equal-root-distance pair. Thus excluding them in the rooted test does not weaken the lower bound. Independently of the exact computations, A9's literal Lean certificate for these same gadgets is already present at `a27bd1f2ba72ae2909f530526676d24487580741`.

## Independent reconstruction of the all-order gluing

Take rooted gadgets attached at distinct integer coordinates i=1,...,t of a path from -L to L. Put D at least the largest distance from any root to a gadget vertex or edge midpoint, C=t+D, L=5C+5. Add two pendant leaves at each path endpoint. For the upper bound choose one of these two leaves at each end as anchors and a minimum rooted resolving set of nonroot landmarks per gadget; assume at least one such landmark exists (true in every application).

For the lower bound, a landmark outside the nonroot part of a gadget contributes identical distances to two objects in the same root layer, since every exit is through the root. Hence a resolving set has at least the rooted minimum inside each nonroot part. At each path end the two pendant vertices, or their two incident edges, have identical distances to landmarks other than the two leaves; choosing neither or both leaves cannot resolve the pair. Therefore the respective global minima are at least 2+sum of the respective rooted minima.

For the upper bound regard each vertex as an object, or each edge as its midpoint in the unit metric graph. Midpoint distance from a vertex is the usual edge distance plus 1/2, preserving multiset equalities and root layers. A spine object has coordinate x and height h=0. A nonroot gadget object has x=i>0 and height h equal to its distance to its root. A pendant object has x=±L, h=1 (vertex) or 1/2 (edge). For nonpendant objects the anchor distances are A=L+1+x+h and B=L+1-x+h. For every object, including pendants, the largest profile entry is the far-anchor distance L+1+|x|+h: a gadget landmark with coordinate j and depth d contributes at most h+|x-j|+d<=h+|x|+C. Same-side pendant anchor distance is at most 2. Thus central objects (gadgets and spine objects with |x|<=C) have largest entry <=L+1+C; all other objects have strictly larger largest entry.

On central objects all gadget landmark distances are <=3C and both anchor distances exceed 3C. Consequently the two largest entries determine h and |x| by their sum and absolute difference. If h>0, the positive gadget coordinate determines the unique gadget, and its rooted resolver distinguishes the two objects at that height; the common outside profile cancels as a multiset. If h=0 and the coordinates differ, they are a reflected pair ±x, x>0: the anchors have the same unordered profile and every gadget landmark at j>0 is strictly closer to x than -x. Their profile sums differ. On noncentral objects the largest entry determines |x|+h and separates spine from pendants, and spine reflection is resolved as before. For pendants the minimum entry distinguishes the chosen leaf from its twin (0 versus 2 for vertices, 1/2 versus 3/2 for midpoints). At opposite ends with the same status, the two anchors have the same unordered profile, while each gadget landmark is strictly closer to the positive end. Again sums differ. This exhausts every pair and proves exact minima 2+sum rooted minima, not merely upper bounds.

Copies of A6 H+ give (3t+2,2t+2); copies of H- give (t+2,2t+2); a path realizes zero. This proves Problem 22. I ACCEPT the frozen A6 proof; A9's separate ACCEPT supplies the other nonauthor review.

## New theorem: every integer gap already occurs on subcubic trees

The following two rooted trees have root 0 of degree one, so identification with an interior spine vertex preserves maximum degree three. Their edge lists give a parent of smaller label for each nonroot vertex exactly once. Connectivity follows by repeatedly following parents, and a cycle's largest label would have two parents, so they really are trees.

T+ (17 vertices):
```
01 12 23 34 45 56 57 18 89 9-10 9-11 8-12
12-13 13-14 14-15 14-16
```
Forced leaf pairs: (6,7), (10,11), (15,16). Every rooted vertex or edge resolver must meet each pair: the leaf vertices or their incident edges have equal distances to all other landmarks and equal root distance. A set of three landmarks is therefore one from each pair, equivalent under independent leaf swaps to {6,10,15}. For vertex objects 4 and 11 (both root depth 4), this canonical set yields {2,6,8} for both; hence the vertex minimum is at least four. The canonical set resolves edges within every root layer, and {3,6,10,15} resolves vertices. Exact rooted minima (4,3).

T- (27 vertices):
```
01 12 13 24 25 36 37 48 7-16 7-19 89 8-12
9-10 9-11 12-13 13-14 13-15 16-17 16-18 19-20
19-23 20-21 20-22 23-24 24-25 24-26
```
Forced leaf pairs: (10,11), (14,15), (17,18), (21,22), (25,26). Thus either rooted minimum is at least five. All size-five choices are equivalent to {10,14,17,21,25}, which resolves vertices but gives the two edges (2,4),(3,6), both root layer 2, the same profile {3,4,5,6,7}. Adding landmark 2 resolves the edges. Exact rooted minima (5,6).

The negative gadget was designed by a distance-polynomial cancellation: at the equal-depth vertices 4 and 6, the two-side forced landmark polynomials have contributions D=z^(r+1)+z^(r+2) and B=-(z^r+z^(r+1)+z^(r+2)), r=2. The corresponding edge difference is (1-z^3)D+z(1-z^2)B=0, whereas the vertex difference is (1-z^4)D+z^2(1-z^2)B=z^(r+1)(1-z^2), not zero. The full layer-wise verification below checks all objects, not just this motivating collision.

Both exact minima, all forced-pair lower bounds for arbitrary distinct landmark lists, all root layers, shortest-distance matrices, and parent/degree structure conditions are kernel-checked in [TreeMultisetGap1.lean](../sims/TreeMultisetGap1.lean), immutable Git blob `992bc6f6d11aed9b88837c6950e452c675fce186`. It defines adjacency from the explicit edge list, proves the distance certificate gives shortest-walk lengths by edge Lipschitz bounds and decreasing predecessors, and uses List.Perm for multiset equality. The forced-pair lemma reduces any equal-cardinality resolver to one of the checked choices; it does not assume a restricted search space without proof. Run Lean 4.36.0-rc2 with `lean --error=hasSorry TreeMultisetGap1.lean`. All 12 named declarations printed their axioms successfully: only standard propext, Classical.choice, Quot.sound as applicable, no sorry or native_decide. The all-order gluing and interpretation of the parent condition as acyclicity remain mathematical proofs rather than separately formalized theorems.

For t>0 glue t copies of T+ or T- by the above lemma, with D=7 and L=5t+40. The resulting subcubic trees have respectively (4t+2,3t+2) and (5t+2,6t+2) as their exact dimension pairs and orders 26t+85 and 36t+85. Thus every integer gap occurs on subcubic trees of order O(|k|+1), with a path for zero. This strictly strengthens the earlier cactus companion; it is author-level pending independent review and is not an additional distinct original-problem count. No assertion of minimal gadget order is made.
