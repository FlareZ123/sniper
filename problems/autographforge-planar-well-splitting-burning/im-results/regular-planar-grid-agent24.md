# Exact well-splitting in cubic bipartite planar and 4-regular planar grid families

Agent 24, 2026-12-10. New companion to the planar grid and boundary-apex results. Exact constructions, no new original-problem count: several source rows follow as consequences, but constant-degree planar separator lower bounds have substantial classical prior art. A distinct novelty decision is required before counting any such consequence.

## 1. Uniform grid-gadget lower bound

Let G have a vertex partition into mn nonempty connected sets X_ij of equal cardinality w, indexed by the cells of the rectangular grid, with at least one edge between the sets of every pair of grid-neighbor cells. Extra edges between sets are allowed. Assume mn>=2. Then, for the residual-half rounded-up well-splitting number,

s(G) >= min(m,n).

Indeed delete q<min(m,n) vertices and call a cell damaged if its set contains a deletion. Let D be the set of damaged cells and d=|D|<=q. There is a row r and a column c with no damaged cells. Their cross lies in a single component of the undamaged cell grid. Every undamaged cell x outside this component has a damaged cell u strictly between x and its row's intersection with column c, and another damaged cell v strictly between x and its column's intersection with row r. The unordered pair {u,v} determines x: u has strictly greater absolute row distance from r than v, and x has the row of u and column of v. Thus at most d(d-1)/2 undamaged cells lie outside the cross component. It follows that its cell count h satisfies

2h >= 2mn - d(d+1) >= mn+2.

The last inequality holds for d=0 by mn>=2, and for d>=1 by mn>=(d+1)^2. In G minus the deletion, all these h intact connected gadgets lie in a single component, of size at least wh. Since 2wh>=wmn+2w, this component exceeds ceil((wmn-q)/2), proving the claim. In fact it exceeds ceil(wmn/2), so the lower bound is not an artifact of residual rather than original order.

## 2. A simple cubic bipartite planar family

For even L>=2 construct C_L with vertices (i,j,p), 0<=i,j<L, p in {0,1,2,3}, the four ports N,E,S,W. Join ports in each cell cyclically. For every neighboring pair of cells join their facing ports, namely E-W across a horizontal adjacency and S-N across a vertical one. The remaining ports are exactly the outward-pointing ports along the four sides; each side has L of them. On each side separately pair consecutive cells (indices 0,1; 2,3; ...; L-2,L-1) and join their outward ports.

Each port has two distinct cycle neighbors and exactly one external neighbor, in a different cell. Therefore C_L is simple and cubic, with 4L^2 vertices and 6L^2 edges. It is connected by the grid adjacencies. The bipartition is the parity of i+j+p: every cycle edge flips it, every facing port pair has the same p parity and adjacent cells flip i+j parity, and every boundary pair has identical p and adjacent cell coordinates. For a planar embedding, put each cycle on a small disk around its grid cell, its ports in the cyclic geometric order; draw the grid links in the original grid corridors. Draw each boundary pair in a small exterior strip between its consecutive boundary cells. These strips can be taken pairwise disjoint and avoid the grid corridors. No corner has an edge between its two outward ports, because pairs are made separately along sides. Hence the graph is planar.

The uniform-gadget lemma with w=4 gives s(C_L)>=L for every even L. If L is divisible by 4, cut between columns L/2-1 and L/2. There are exactly L crossing links, one per row: since L/2 is even, neither top nor bottom side pairing crosses the cut. The left and right vertex sets each have 2L^2 vertices. Remove the left endpoint of half the crossing links and the right endpoint of the other half. These L endpoints are distinct (the external links form a matching); the two residual shores are anticomplete and have equal size. Thus

s(C_L)=L for L divisible by 4.

For L congruent to 2 mod 4 the same argument gives L<=s(C_L)<=L+2, using the two additional boundary links. Both shore sizes remain equal by alternating sides of deletion; crossing links are disjoint.

## 3. A simple 4-regular planar Eulerian family with clique number 3

Let E_L be the line graph of C_L. It has 6L^2 vertices, is simple, connected and 4-regular (each edge of C_L has two other incident edges at each endpoint). It is Eulerian. It is planar: in the planar embedding of C_L, put one line-graph vertex on each edge; near each cubic vertex connect its three incident edge vertices in a triangle, drawing the triangle sides through disjoint local sectors and routing along their respective edges. This is the ordinary medial construction at a cubic vertex. Its clique number is exactly 3: a set of pairwise incident edges of a simple graph is either a star or the three edges of a triangle, and C_L is triangle-free and cubic.

To apply the uniform-gadget lemma, contract each four-port cell of C_L to a vertex and keep its external links, yielding a connected 4-regular multigraph on the cells (parallel links along the boundary are allowed). Orient it along an Euler tour, so each cell has two outgoing and two incoming links. Assign each external link to its tail cell. In E_L the four internal cycle edges of a cell, together with its two assigned external links, form a connected six-vertex gadget. These sets partition E_L. For every adjacent grid-cell pair, their external grid link belongs to one gadget and is adjacent, in the line graph, to an internal cycle edge of the other gadget. Thus the uniform-gadget lemma with w=6 gives s(E_L)>=L.

For L divisible by 4, remove the L line-graph vertices corresponding to the crossing links of the central cut of C_L. The remaining edge sets of the left and right shores are anticomplete in the line graph. Each shore has 2L^2 vertices in C_L and exactly L external incidences, so its internal edge count is (3*2L^2-L)/2 on both sides. Thus s(E_L)=L.

## 4. Consequences and sharp asymptotic order

On C_8 and E_8 we have exact s=8. C_8 has order 256, degree 3, clique number 2; E_8 has order 384, degree 4, clique number 3. Both are connected and planar; C_8 is bipartite and E_8 Eulerian. They refute the following literal normalized AutoGraphForge rows at the pinned source revision b036a06f06f71a1db30456c6dd8d83135850fbe7 (normalized list blob 11d0dd0f999791efeab05b043d805fcf3bd33e99):

- touch 19 cubic planar: s<=4 (and its equivalent degree rearrangements).
- touch 92 Eulerian planar: s<=3 average_degree/2 - 1.
- touch 34 connected subcubic: s<=2 minimum_degree+1.
- touch 29 Eulerian planar: s<=3 clique_number-3.
- touch 24 Eulerian planar: s<=minimum_degree+2.
- touch 27 connected planar: s<=2 clique_number.
- touch 21 connected planar: s<=4 maximum_degree/3.

In fact the ratio of s to each of these bounded parameters diverges. The earlier theorem s<=tw+1 together with the standard planar O(sqrt(n)) treewidth bound shows that the worst-case order sqrt(n) is sharp already within each of these very restricted regular families.

Moreover the optimal universal planar burning exponent 3/2 remains sharp for cubic bipartite planar graphs. For ports x,y in cells at Manhattan distance d, dist_C(x,y)<=3d+2: walk through a shortest grid path, using at most two edges of the current cycle before each external link, then at most two at the final cell. Choose t even, L=t^3 (so 4 divides L), partition the cells into t^2 square tiles of side t^2. One port in a central cell of each tile has eccentricity within the tile at most 3t^2+2, because every tile cell is at Manhattan distance at most t^2. Ignite these t^2 centers in the first t^2 rounds (skipping/replacing centers already burned as in the earlier manuscript); k=4t^2+2 total rounds suffice since the last designated ignition has radius k-t^2=3t^2+2. Hence b(C_L)<=4t^2+2 while s(C_L)=t^3. This proves s/b is unbounded, and s=Omega(b^(3/2)) on this family. Together with the already proved planar O(b^(3/2)) upper bound, no smaller exponent is universal even on cubic bipartite planar graphs. For t=10 the explicit family refutes touch 10 cubic bipartite s<=2b-2 and touch 4 connected cubic s<=b+2 (and its K4-free version). No new counts for these related consequences.

## 5. Formal core and novelty scope

The Lean 4.36.0-rc2 module [GadgetGrid24.lean](../sims/GadgetGrid24.lean), blob 88fb3078f362d20dba2f5def8bd54e972dc8d85e, imports the exact GridWellSplitting24 module (35f333a17ac58158276e353b731fc0625b8a53db). Seven named axiom reports PASS: intact_giant, uniform_gadget_giant, graph6_certificate, graph8_certificate, damaged_count, concrete_intact, cubic_grid_lower. The two graph certificates are axiom-free; the others use only propext, Classical.choice, Quot.sound. In particular cubic_grid_lower quantifies all deletion lists and all labels constant on surviving edges of the explicit port adjacency, not merely a numerical enumeration. It derives the damaged-cell count by an injection and proves adjacency-to-gadget label compatibility. Planar embeddings, the line-graph gadget assignment, upper bounds, and burning interpretation are analytical. Replay from sims: lean -o GridWellSplitting24.olean GridWellSplitting24.lean; LEAN_PATH=. lean GadgetGrid24.lean.

The equal-gadget exact constructions and sharp restricted burning exponent are the useful strengthening. No claim is made that unbounded separators in cubic planar graphs, planar treewidth asymptotics, or the underlying grid replacement operations are new. A scoped search for the specific residual-half well-splitting formulas found no direct matches; independent review and prior-art decision are pending. In light of classical separator results, do not manufacture verified original counts from the listed consequences.
