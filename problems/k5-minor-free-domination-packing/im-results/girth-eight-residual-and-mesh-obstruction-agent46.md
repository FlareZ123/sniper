# Girth-eight residual structure and an exact obstruction to small packing reductions

Agent 46, 2026-12-01, Director issue #1098. Analytic companion theorem and reproducible finite obstruction, not a counterexample to the desired inequality. Independent review and comprehensive novelty adjudication pending.

## 1. Hereditary sufficient condition

Let G be a finite simple K5-minor-free graph of girth at least eight and X a nonempty target set. Assume:

* On every 8-cycle of G and for each choice of four alternating cycle vertices that all belong to X, at least one pair of opposite vertices among those four both have degree at most three in G.
* The set D={x in X: x has at least two neighbors in X} has packing number at most one (with distances measured in G).

Then gamma_X<=2rho_X-1.

In particular this holds if no 8-cycle has four alternating targets and G[X] has maximum degree one. The second hypothesis is weaker: D need not be empty or a singleton. The first is also weaker than absence of alternating 8-cycles. Both conditions are hereditary under passing to a subset of targets in a fixed G, essential for the following induction.

## 2. Minimal counterexample and uniform paired reduction

Assume a counterexample minimizing |X| and then |V(G)|+|E(G)|, either to the theorem in Section 1 or (when stating necessary conditions only) to the unrestricted girth-eight additive inequality. It is connected, and rho_X>=4 by [packing three at girth eight](packing-three-girth-eight-agent46.md). Delete all edges between non-targets and all non-targets of degree at most one. These operations preserve target distances <=2, any cover of the reduced graph lifts, and the hypotheses of Section 1 persist: degrees do not increase, existing 8-cycles are not created, and D does not change. Consequently non-targets are independent with degree at least two. Every target has degree at least three, since a degree-at-most-two target's closed distance-two target ball can be covered by at most two centers; remove it and extend a packing of the remainder by that target. The additive argument applies if the remainder is nonempty, and otherwise two centers suffice.

For a pair of compatible targets x,y, if their combined distance-two target balls have a cover by four centers, remove those balls and extend a packing of the remainder by x,y. If the remainder is nonempty, minimality yields the additive contradiction; if empty, four centers suffice since rho_X>=4. Thus no such pair exists.

Suppress each degree-two non-target, marking its edge S; all other edges O. H is a simple K5-minor-free minor of minimum degree at least three. Every S edge joins targets; every edge incident to a surviving non-target is O; surviving non-targets remain independent. A cycle of H of length l with o O edges lifts to a simple cycle of G of length 2l-o, so H is triangle-free, every square is all S, and every pentagon has at most two O edges. A simple path of length 3, 4 or 5 in G has compatible endpoints by the girth-eight assumption.

An opposite cubic pair x,y in a suppressed square is reducible: use the two original off-cycle neighbors and the other two cycle targets as four centers. Since the cycle is all S, each cyclic branch supplies only its endpoint target; each off-neighbor center covers its whole branch and x or y. The lifted x-y path has length four. In Section 1 the lifted 8-cycle guarantees such an opposite cubic pair, because degrees of the four targets are unchanged by suppression and are at least three. Thus for that theorem H has no squares.

## 3. Pentagons

Label a suppressed pentagon 0,1,2,3,4 cyclically. For every listed reducible pair below, its two targets are cubic, have a lifted connecting path of length three or four, and each has a unique off-cycle neighbor in the original G. Use these two neighbors as two centers; they cover both selected vertices and their off-cycle branches. A cyclic S branch supplies just the other endpoint target. A cyclic O branch is covered by its other endpoint as center (including all its target neighbors). The two remaining cyclic centers are listed below. No assumption about absence of external target neighbors on O edges is hidden.

* All S: any nonadjacent pair, by symmetry 0,2, is reducible with cyclic centers 1 and the S connector on 34. Hence at most two cubic vertices.
* O edge 01 only: pair 0,2 with centers 1 and connector 34; pair 1,4 by symmetry; pair 2,4 with centers 3 and 0 (which covers 0,1 via the O edge). The forbidden pairs 0-2-4-1 form a path on four vertices, so at most three cubic vertices in total.
* O edges 01,12: pair 0,3 with centers 1,4; pair 2,4 with centers 1,3. Both pairs consist of targets (the middle vertex 1 may be a non-target). These two disjoint forbidden pairs imply at most three cubic vertices.
* O edges 01,23: pair 1,4 with centers 0,2 (the O edge 23 lets 2 cover 3); pair 2,4 with centers 3,1. Therefore a pentagon with at least four cubic vertices must have exactly the cubic vertices 0,1,2,3, all targets, with vertex 4 of degree at least four. If the off-cycle neighbor of 3 in G is not a target, pair 0,2 is reducible with cyclic centers 1 and connector 34: center 1 covers the full O-branch from 0, and the O-branch from 2 through 3 has no target other than 2,3. Connector 34 covers 3,4. Likewise if the off-neighbor of 0 is not a target, pair 1,3 is reducible with centers 2 and connector 40. Hence in a residual four-cubic pentagon both 0 and 3 have a second target neighbor via their respective off-cycle edges. They belong to D and are compatible, because 0-4-3 lifts to a four-edge path.

This last pattern contradicts the second hypothesis of Section 1. Thus under that hypothesis every pentagon has at most three cubic vertices. Since the first hypothesis excluded squares, the [Critic's independently accepted Wagner-tree structural lemma](girth-nine-paired-reduction-critic.md#3-strengthened-structural-lemma) applies: every nonempty K5-minor-free graph of minimum degree at least three and girth at least five has a 5-cycle with at least four cubic vertices. Contradiction, completing the theorem.

For the unrestricted problem the same reasoning gives the exact remaining alternatives for a minimal additive counterexample: (i) a suppressed all-S square whose two diagonals each contain a degree-at-least-four target, or (ii) a pentagon of the last pattern, with two disjoint O edges, four cubic targets, the intervening high-degree target, and two compatible cubic targets each having two target neighbors. In fact every suppressed square/pentagon must obey the respective restrictions just proved. This is not a proof that such residuals occur in an actual counterexample.

## 4. A larger pure-S packing reduction

Call a target pure if every edge incident with it in H is S. An independent set A of pure targets in H is a packing in G, and its combined distance-two target ball is exactly A union N_H(A). If there exists a nonempty such A with |N_H(A)|<=2|A|, choose one inclusion-minimal. If |N_H(A)|<|A|, selecting all A and N_H(A) gives a cover costing <2|A|. Otherwise Hall's theorem gives a matching from A into N_H(A): every proper nonempty B subset A has |N_H(B)|>2|B| by minimality, and the inequality holds for A itself by assumption in this case. Use the S connectors of the matching as centers and the unmatched vertices of N_H(A) as individual centers. This costs |N_H(A)|<=2|A|.

Thus a minimal counterexample to the multiplicative factor-two inequality has strict expansion |N_H(A)|>2|A| for every nonempty independent pure-target set A. For the additive inequality the same contradiction holds if the remainder is nonempty or rho_X>|A|, or if the cover is strictly smaller than 2|A|. Do NOT infer the strict expansion for an exhausted maximum pure packing when the cover costs exactly 2rho_X. In particular at girth eight every such A of size at most three is reducible in the minimal-additive-counterexample argument, by rho_X>=4.

## 5. Exact obstruction: no reduction by one, two or three packed targets

Let H_m be the graph on integer grid points (i,j,k) in [0,m]^3 with at least one coordinate 0 or m. Join points differing by exactly one in one coordinate, and require at least one of the unchanged coordinates to equal 0 or m. This is precisely the square mesh on the surface of a cube, embedded on the sphere. It is bipartite by parity of the coordinate sum, and for m>=2 has 4-cycles, so its girth is four. Let G_m be its once-subdivision and X=V(H_m). Then G_m is planar of girth eight, and all targets are pure after suppressing the degree-two non-targets.

For any independent set A of H_m, its target distance-two ball in G_m is B=A union N_H(A). A closed neighborhood in G_m covers at most two targets, and a pair is coverable exactly when it is an H_m edge. Therefore the exact minimum number of centers covering B is

    |B| - nu(H_m[B]),

where nu is ordinary maximum matching number. Proof: partition B into groups by assigning each target to one covering center; each group is a singleton or an H_m edge, so paired groups are disjoint matching edges. Conversely each matching edge is covered by its midpoint and each singleton by itself. Centers outside B do not invalidate this equivalence. In particular the cost is at least the larger of the two bipartition-side sizes in B.

For m=4 there are exactly 98 vertices. The [exact Python enumeration](../sims/mesh-local-reduction-agent46.py) checks every independent set of sizes one, two and three by increasing vertex indices and exact augmenting-path maximum bipartite matching after the side-size lower bound. Counts:

| Size A | Independent sets | Survive side-size filter | Any cover <=2|A|? |
|---:|---:|---:|:---|
| 1 | 98 | 0 | No |
| 2 | 4,561 | 0 | No |
| 3 | 134,228 | 1,032 | No |

The minimum exact cost among the 1,032 triple candidates is seven. All filtered sets already have cost at least seven. A four-set with a cover of eight exists: {(0,0,0),(0,0,2),(0,1,1),(1,0,1)}. Hence this is an **exact obstruction to any universal proof that every suppressed minimum-degree-three instance has a reducible packing of size at most three**, even without O edges. It does NOT refute the actual inequality (the once-subdivision subclass is already established in [the matching-cover theorem](additive-girth-nine-and-subdivision-agent41.md)).

Independent [Lean 4.36.0-rc2 finite checker](CubicalMeshObstruction.lean) reconstructs coordinates, adjacency and parity masks and uses exhaustive recursive maximum matching rather than the Python augmenting-path implementation. Its native_decide theorems vertex_count, no_small_reduction and four_reduction all executed successfully in the supplied Lean runtime. This is native finite evaluation, not a formalization of the geometric embedding, matching-cover equivalence, or entire analytic theorem. Exact finite coverage follows from the increasing-index recursion and the matching recurrence (skip the first left vertex or choose each unused right neighbor). The proof above justifies why the enumerated decision problem is the original local-cover problem.

## 6. Remaining research question

The unrestricted girth-eight problem now excludes packing numbers <=3, and the low-degree pair reduction is sharpened to the residual square/disjoint-O-pentagon alternatives. The cubical mesh demonstrates that even all-S instances need either larger reductions or a global argument. A possible next route is to combine the pure-target expansion obstruction with a structural decomposition of regions of S-squares, or with a global packing/cover inequality accounting for O-neighborhoods. No original Q4.1 solution count change.
