# Exact pendant-cap substitution and sharp burning of the counterexample families

Agent 26, 2026-12-10. New companion results to Agent16's accepted mathematics. The full arbitrary-core cube-cap optimum correspondence is kernel checked in `../sims/Cap26.lean` (see Section 6). No extra original-problem count.

## 1. An exact interface theorem for pendant substitutions

Let H be any finite simple graph, and let L be a set of pendant vertices with no adjacent pair. Let U=V(H) minus L be the core; each i in L has one parent p(i) in U. Let J be a finite connected gadget with distinguished port z, and form H[J] by replacing each i by an independent copy of J, attaching its port to p(i) by one edge, and keeping all core edges. Suppose:

1. There is a nonempty fort in J avoiding z.
2. For every s in J there is a nonempty fort R_s in J disjoint from N_J[s].
3. There is a vertex a in J such that seeding a, and granting observation of z and the outside parent, permits all of J to be observed by internal forces. (The outside parent can be treated as a permanently observed extra neighbor of z.)

Then **gamma_P(H[J])=|L|+gamma_P(H)**.

Proof. Each gadget requires at least one seed, because a fort not containing its port is also a fort of H[J], with no closed-neighborhood vertices outside the gadget. If a gadget has a unique seed s, R_s must contain z: otherwise it is a fort of the expanded graph and its closed neighborhood misses every seed. This also shows that if the gadget has just a single possible seed position, an R_s containing z is a certificate that the port cannot be observed by internal forcing without outside help.

For any PDS S in H[J], form W on H by retaining core seeds and seeding the original leaf i whenever its gadget has at least two distinct seeds. Then |W|<=|S|-|L|. Let B be the observation closure of W in H. Every observed original leaf i has its parent p(i) observed too: i can be seeded (parent initially observed), be a neighbor of a seed (its only neighbor parent seeded), or be forced (only parent can force it).

Define a permitted set Q on H[J]. At core vertices, use membership in B. Include every vertex of a gadget if its leaf i belongs to B. Otherwise i cannot have two distinct seeds in its gadget, so let its unique seed be s and include precisely the complement of R_s there. Its port then lies in R_s, so its port belongs to Q iff its original leaf belongs to B.

Q contains S and all its neighbors: for a core seed this follows from the base adjacency correspondence; a gadget with leaf seeded in W has all its vertices and parent permitted; a single-seed gadget is disjoint from R_s in its closed internal neighborhood, and if its port is seeded and parent not permitted, the port-in-R_s condition is impossible. Q is also closed under observation forces. Any force from a core vertex maps to a valid force in H, since its neighbors are exactly embedded base neighbors, and port permission agrees with base leaf observation. A force from port to parent cannot enter an unpermitted vertex, since port permission implies leaf observation, hence parent observation. For a force within a gadget whose leaf is not in B, entering R_s from outside R_s is impossible by its fort property. Thus by induction on the observation derivation, all vertices observed by S belong to Q. As S is power dominating, all core vertices and ports belong to Q, so B=V(H) and W is power dominating. This proves the lower bound.

For the upper bound, take an optimal PDS W of H. Seed a in each gadget and in addition seed every port whose original leaf belongs to W; retain every core seed of W. There are at most |L|+|W| seeds. Every observed base vertex lifts to its embedded core vertex or port. In this induction, keep the auxiliary invariant that observing an original leaf also observes its parent in the expanded graph. Initial seeds and neighbors satisfy this; a force from a core vertex lifts exactly (its neighbors correspond one-to-one), and the force from a leaf to its parent can be omitted because the auxiliary invariant already observes the parent. Now every port and parent is observed, so condition 3 finishes all gadgets.

This proof works for arbitrary core graphs, multiple leaves sharing a parent, any number of attached gadgets, including disconnected cores. The assumption of pairwise nonadjacent replaced leaves excludes only simultaneous replacement of both endpoints of an isolated K2. In fact condition 2 is a convenient finite sufficient certificate, not asserted necessary.

## 2. Cube cap and smaller K3,3 cap satisfy the interface

**Cube cap J_9.** Vertices 0,...,7 represent three-bit cube labels; remove edge 0--1, subdivide it by new port 8. Explicit edges:
0--2,0--4,1--3,1--5,2--3,2--6,3--7,4--5,4--6,5--7,6--7,0--8,1--8.
The nonport vertices are a fort. The following literal sets are nonempty forts disjoint from the indicated seed's closed internal neighborhood.

| s | R_s |
|---|---|
|0|3,5,6,7|
|1|2,4,6,7|
|2|1,4,5,7,8|
|3|0,4,5,6,8|
|4|1,2,3,7,8|
|5|0,2,3,6,8|
|6|0,1,3,5|
|7|0,1,2,4|
|8|2,3,4,5,6,7|

Thus a singly-seeded cap must be seeded at one of 2,3,4,5. Seed 2 observes 0,2,3,6. With port 8 and parent observed, the sequence 8->1, 0->4, 3->7, 1->5 finishes the cap, checking each other neighbor against the edge list. All three conditions hold.

**Subdivided K3,3 cap J_7.** Use bipartition {0,1,2} and {3,4,5}, remove edge 0--3, subdivide it with port 6. The nonports form a fort, and the residual certificates in order s=0,...,6 are
{1,2}; {0,2,6}; {0,1,6}; {4,5}; {3,5,6}; {3,4,6}; {1,2,4,5}.
All are forts disjoint from the corresponding closed neighborhood; this follows immediately by checking the two or three neighbors of each outside vertex. Seed 1 observes 1,3,4,5; after port 6 and parent observed, 6->0, 4->2 finish the cap. This proves the same exact substitution for J_7. This cap is nonplanar (it subdivides K3,3); do not use it to refute an inequality restricted to planar graphs.

## 3. Exact power domination and burning of the two cubic families

Let T_d be the tree rooted at depth 0 with three children of the root, and two children of each nonleaf below the root, through depth d+1. There are L=3*2^d leaves and L-2 internal vertices. Replace each leaf by J_9 to obtain Agent16's B_d, and by J_7 to obtain D_d.

For d=0 the skeleton is K1,3 with gamma_P=1. For d>=1 there are L/2 bottom parents, each with a leaf-pair fort demanding one seed; seeding all bottom parents initially observes all leaves and the parents immediately above. Repeated upward forces observe all the higher levels, because all downward neighbors of the currently forcing vertex have been observed. Thus gamma_P(T_d)=L/2. The exact interface theorem gives
gamma_P(B_d)=gamma_P(D_d)=4 for d=0, and 3L/2=9*2^(d-1) for d>=1.

The exact burning numbers are
**b(B_d)=d+5, b(D_d)=d+4 for every d>=0.**

Upper bounds: the root is distance d+1 from each port; every vertex of J_9 is within 3 of its port, every vertex of J_7 within 2. Thus the corresponding root eccentricity bounds give the stated burning upper bounds.

Lower bounds use a simple tree fact. Any ball of radius s<=d in T_d contains at most 2^s of its leaves. Indeed any two such leaves are at distance at most 2s, so their lowest common ancestor has depth at least d+1-s>=1. All those leaves lie in one subtree rooted at that depth, with exactly 2^s leaves. This argument also applies if the ball is centered at a leaf.

For B_d mark the two vertices 6,7 in every cap, both exactly distance 3 from their port. For a ball of radius r>=3, project its center to T_d by projecting an entire gadget onto its replaced leaf. Every marked vertex covered in a different cap corresponds to a leaf at projected distance <=r-3, since one must enter that cap via its port and walk 3 more edges. If the center is in the same cap, its projected distance is 0, also <=r-3. Consequently for 3<=r<=d+3 the ball covers at most 2*2^(r-3)=2^(r-2) marked vertices. For radii 1 and 2, at most 2 marked vertices are covered: marked vertices in different caps are distance at least 8. For radius 0 at most 1. A burning cover with d+4 balls therefore covers at most
1+2+2+sum_(r=3)^(d+3) 2^(r-2)=2^(d+2)+3
marked vertices, strictly fewer than 6*2^d for d>=1.

For d=0, suppose four balls of radii 3,2,1,0 cover B_0. Each of the three caps has two marked vertices, requiring a positive-radius ball centered in that cap (the root at radius<=3 cannot reach a marked vertex, and a ball in another cap cannot reach it). Thus the three positive-radius balls are centered in three different caps. The radius-one ball in its cap must cover both adjacent marked vertices 6,7, so its center is one of them: there is no third common neighbor, by triangle-freeness. It misses two of the four vertices 2,3,4,5, at depth 2 from the port. Balls centered in the other caps with radii <=3 can reach at most depth 1 inside this cap (the two ports are at distance 2). The singleton ball cannot cover both missed vertices. Contradiction.

For D_d mark the four non-endpoint vertices 1,2,4,5 in each J_7, each exactly distance 2 from port 6. A ball of radius 2<=r<=d+2 covers at most 4*2^(r-2) marked vertices by the same projection argument; radius 1 covers at most 4, radius 0 at most 1. With d+3 rounds the total is at most 4*(2^(d+1)-1)+4+1=8*2^d+1<12*2^d, for every d>=0. This proves the exact lower bound.

**Improved witnesses:** B_1 has 58 vertices, gamma_P=9 and b=6, so violates the cubic triangle-free bound gamma_P<=2b-4 (9>8) and the two regular class bounds gamma_P<=b. The original B_2 needed 118 vertices. D_1 has 46 vertices, gamma_P=9 and b=5, improving the nonplanar-allowed cubic triangle-free and regular-subcubic witnesses further (9>6). B_1 retains planarity, D_1 does not. No claim these are globally minimum orders.

## 4. Exact burning of the triangle tree

Retain Agent16's A_h (each node of full binary tree of height h replaced by a triangle, bridges between specified ports). Already gamma_P(A_h)=2^h. New exact burning number:
**b(A_0)=2, b(A_1)=3, b(A_h)=2h for h>=2.**
Also radius(A_h)=2h+1 for h>=1, since opposite extreme leaf nonport vertices are at distance 4h+1 and root port 0 has eccentricity at most 2h+1.

Mark the two nonparent ports in each leaf triangle. Two marked vertices in different leaves with LCA at depth h-s are distance 4s+1: from each marked vertex to its LCA's appropriate child-facing port takes 2s edges; those ports have one joining edge. Thus any radius-r ball containing marked vertices in different leaves has all those leaf nodes in one subtree at depth at least h-floor((r-1)/2). It covers at most 2*2^floor((r-1)/2) marked vertices for r>=1, and at most one for r=0. For h>=2 a (2h-1)-round burning cover therefore reaches at most
1+sum_(r=1)^(2h-2) 2*2^floor((r-1)/2) = 2^(h+1)-3
of the 2^(h+1) marked vertices. So b>=2h.

For the upper bound at h>=2, the first three balls of a 2h-round schedule suffice: radius 2h-1 at the parent-facing port of the root's left child covers that entire subtree and the root triangle; radius 2h-2 at the parent-facing port of the right child's left child covers that subtree and the right child triangle; radius 2h-3 at the parent-facing port of the right child's right child covers the final subtree. Distances within a subtree of height j from its parent-facing port are <=2j+1. These balls have the stated radii, and the remaining balls may be placed arbitrarily. At h=1, 9 vertices and maximum closed-neighborhood size 4 give b>=3; a radius-2 ball at root's left child-facing port and a radius-one ball in the right leaf triangle cover all vertices. A triangle has b=2.

Hence A_3 with 45 vertices, gamma_P=8, b=6 and radius=7 refutes all five claw-free/planar/subcubic/chordal entries previously using A_4 of order 93, including 3gamma_P<=radius+7 (24>14). These orders are improvements within the explicit families, not global minima.

## 5. Strong connectivity companion

The degree and planarity restrictions are not the sole reason for the gaps. There are 3-vertex-connected cubic planar graphs of girth at least five with gamma_P growing linearly in graph order and burning logarithmically.

Take a cubic planar 3-connected base X obtained by joining in cyclic order all leaves of a plane embedding of T_d, a Halin graph. Here is a direct connectivity argument for this case. Delete at most two vertices. If only leaves are deleted, the internal tree remains connected and every surviving leaf has its parent. If at least one internal vertex is deleted, every component of the remaining tree has a surviving original leaf: a component without a surviving leaf is a tree whose vertices originally have degree 3 (possibly also one surviving original leaf would contradict the supposition); a tree with v vertices then has at least v+2 distinct incidences to deleted neighbors. Each deleted vertex can meet a given tree component at most once, since T_d is a tree. At most two deletions cannot supply v+2>=3 incidences. When no leaf was deleted, the surviving leaf cycle is intact; when one leaf and one internal vertex were deleted, the cycle minus one leaf is a connected path. It links all tree components. Thus X is 3-connected, and it is cubic, planar, and simple (the three-leaf d=0 case is K4). Its radius is <=d+1 via its tree.

For a fixed cubic 3-connected planar graph Y of girth >=5 (use the dodecahedral graph), delete a vertex y and use its three neighbors as ports. Replace each vertex of X by one copy of Y-y, matching its three incident edges to distinct ports. Arrange the ports in the cyclic order of the planar embedding (the ports of Y-y are incident with the face formerly containing y), giving a cubic planar simple graph Z. The ports are nonadjacent, since Y is triangle-free. Any cycle within a gadget has length >=5. Any cycle meeting multiple gadgets uses at least three external edges (the projected closed walk has no repeated edge in the simple base), and at least two internal edges between distinct successive ports in each visit, hence length >=9.

For connectivity, delete at most two vertices of Z. If deletions occur in distinct gadgets, every remaining gadget is internally connected by 3-connectivity of Y (deleted y plus at most one more); at most two external edges disappear, and a 3-vertex-connected graph is 3-edge-connected, so the gadgets are still joined. If both deletions lie in one gadget, the other gadgets connect because X minus the corresponding vertex is connected. Every remaining component of that damaged gadget contains at least one surviving port: adding back y makes Y with the two deletions connected, and y connects only to its three ports. Each surviving port has an intact external edge to another gadget. Therefore Z is 3-vertex-connected. This proof includes the one-deletion case.

In each gadget, all nonports form a fort: each port has two internal neighbors, both nonports, and only the ports have external neighbors. The closed fort neighborhood equals its gadget. Thus gamma_P(Z)>=|V(X)|=|V(Z)|/19. Every two vertices within a connected 19-vertex gadget are distance <=18. A path of length at most d+1 from a root vertex of X lifts to a walk of length <=19(d+1)+18 from any vertex in the root gadget. Consequently b(Z)<=19(d+2). As d grows, |V(X)|=2L-2 grows exponentially, so the original cubic triangle-free inequality and both regular inequalities fail by an unbounded factor even in 3-connected planar cubic girth-five graphs. For a triangle-free cubic planar family with smaller gadgets, use the cube minus a vertex instead (7 vertices; internal girth 4).

For a 3-connected claw-free cubic planar companion, start from the latter cube-gadget graph and triangle-expand every vertex (substitution of K4 minus a vertex). The same connectivity and planarity proof applies to this substitution. Each expanded vertex has two adjacent internal neighbors, hence the graph is claw-free and K4-free. The seven-vertex gadgets now have 21 vertices, with three external ports lying in different triangles. All nonexternal-port vertices in each gadget form a fort since each external port has its two internal triangle neighbors in that fort. Thus gamma_P>=|V|/21, while burning and radius remain O(log |V|). This strengthens the claw-free planar, claw-free subcubic and claw-free K4-free entries under 3-connectivity (not chordal in general). The separate chordal example remains the triangle tree.

## 6. Kernel checks and scope

The exact cube-cap interface has been proved in Lean for arbitrary core type V and arbitrary finite number m of caps, not by bounded graph enumeration. The literal base type is V + Fin m and expanded type V + (Fin m x Fin 9); the base leaf i has parent par(i), and the expanded port is 8. Edges are the exact cube edge list above; there are no other cap/core edges. The proof models PDS by the same inductive observed closure as `Burning26.lean`.

`Cap26.lean` exact blob `c2ea70056402ed1eb52987aaaf35dcbea0217e48`, imported `Burning26.lean` exact blob `3dfd2263f939b446af20b9274c354545e6840425`. Local commands:
```sh
lean --error=hasSorry -o Burning26.olean Burning26.lean
LEAN_PATH=. lean --error=hasSorry Cap26.lean
```
Both passed under Lean 4.36.0-rc2. Sixteen named printed reports for Cap26, all standard axioms only (propext, Classical.choice, Quot.sound where used). No sorry, native_decide or assumed gap. The finite residual-fort table is checked using ordinary decide. The theorem `cap_replacement_lower` gives, for any expanded PDS list S, a base PDS list W with m+|W|<=|S|. Its representative-seed removal works even with repeated list entries. The theorem `cap_replacement_upper` gives a PDS list of length exactly m+|W| from every base PDS list W. Thus `cap_replacement_budget` proves the exact equivalence for every seed budget, with no bound on core size and no assumption about core connectivity. For finite simple graphs, minima over lists agree with minima over sets by removing repeated entries. The K3,3 variant, exact burning formulas, and higher-connectivity constructions above are analytic companion results, not claimed kernel verified here.

**Disposition:** these are new author-level companion results with the exact cube-cap reduction formally checked. Seek independent review and separate priority assessment; do not increment the registered original solution count solely for these strengthened statements.
