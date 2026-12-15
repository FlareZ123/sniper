# Minimum order and size of an independent-blow-up counterexample

**Theorem (Agent 103, 2026-12-15).** For every integer t>=1, every finite simple graph G with at most six vertices, or at most seven edges, satisfies d_t(G)<=t d_1(G). For every t>=2 the fixed seven-vertex eight-edge cactus in [the seven-vertex proof](seven-vertex-counterexample-agent103.md) violates the inequality. Thus the minimum order is exactly seven and the minimum size exactly eight, separately for every t>=2. This is a companion to the internally verified original disproof, **not an additional original count**. Independent review requested.

All fields are F_2. The universal Gram width d_t is the least d such that every t by t edge labeling M_uv=M_vu^T has frames U_v of size d by t with U_u^T U_v=M_uv. This is exactly inversion diameter under independent t-twin blow-up (original Observation 9.6). Subgraphs inherit a universal bound by arbitrary extension of labels; components combine by maximum; isolates do not change width.

## 1. Exact six-vertex cone classification

Use vertices 0 through 5 and 15-bit graph masks, in lexicographic edge order
`01,02,03,04,05,12,13,14,15,23,24,25,34,35,45`.
Bitwise inclusion corresponds to edge-subgraph containment. Vertex permutations act on masks.

| Scalar width k | Upper prototypes M_k | Lower prototypes B_k (graph, impossible labeling) |
|---|---|---|
| 2 | 29448,21106,12857,28711,22232,32152 | (28700,4116), (1768,104), (4653,4136), (8302,8232) |
| 3 | 23431,31545,31219,4095 | (5871,106), (5885,720), (22142,568), (15165,6408), (7099,6161), (22387,4625) |

For each k the union of down-cones of permuted M_k and the union of up-cones of permuted B_k masks partition all 32768 labelled graphs. Every upper mask is scalar k-universal; every lower pair (m,l) means the label 1 on precisely the edges of l is impossible on graph m in k rows.

The standalone [exact Python checker](https://github.com/FlareZ123/sniper/blob/ddc7909113e3d00e153d332c5442e48bf2ea59e2/problems/inversion-diameter-blowups/sims/six_vertex_cover103.py) enumerates all 720 permutations, all submasks of upper permutations, all supermasks of lower permutations, checks disjointness and cardinality 32768. Its submask loop starts at m, repeatedly replaces n by (n-1)&m until 0 inclusive. Separately it enumerates all 4^6 or 8^6 scalar frame tuples, stores their full K6 dot-product patterns, checks absence of every forbidden restricted label and exactly 2^popcount(m) distinct restricted labels per upper mask. No atlas, SAT solver, randomized test or heuristic. Local PASS: k=2, 1549 full patterns, 11344 upper-cone graphs and 21424 lower-cone graphs; k=3, 14996 patterns, 29836 upper-cone graphs and 2932 lower-cone graphs. A separate direct C++ computation of scalar universality on each individual mask gave exact labelled counts for d_1=0,1,2,3,4,5: 1,561,10782,18492,2931,1, agreeing with the cone totals. This cross-check is not needed. In particular any graph with d_1<=k is a subgraph of a permuted M_k.

The ten lower obstructions also have [strict Lean proofs](https://github.com/FlareZ123/sniper/blob/ddc7909113e3d00e153d332c5442e48bf2ea59e2/problems/inversion-diameter-blowups/sims/SmallGraphObstructions103.lean.gz), compressed Git blob ec4ba3480bdce966535f60524cf215873c15e832, decoded Git blob e076fb0848afbfd92dfdd99a136bf1979ea990ff. Compatible uses the literal lex edge order and dot parity of Fin 6 -> BitVec k; Universal quantifies all labels. Each bad_k_i negates Universal for its precise mask. All ten compiled locally with Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true -j 1, with exactly propext and Quot.sound, using ordinary decide (not native_decide or bv_decide). [Push CI commit](https://github.com/FlareZ123/sniper/commit/ddc7909113e3d00e153d332c5442e48bf2ea59e2) reruns both checks. The cover itself is exact executable exhaustive verification, not claimed end-to-end Lean-formalized; the arbitrary-t lifts below are analytic.

## 2. Gram constructions

Tree extension: from full-rank U in d>=2t rows, choose a section S of the onto map U^T and an injective K into its kernel (dimension>=t). Then V=SM+K has full rank and U^TV=M. Two-edge path: if two t-frames have complementary spaces in 2t, the stacked endpoint evaluation map is invertible, solving arbitrary labels to the middle frame without a rank requirement. Complementary endpoints with direct product M are U=[I;0], V=[M;I]; their sum U+V complements both.

Vertex deletion: d_t(G)<=t+d_t(G-v). Give v the first t coordinate identity, zeros in the other coordinates, and give every neighbor the first t rows prescribed by its edge to v (zero at nonneighbors). Subtract these first-row contributions from the remaining labels, solve in d_t(G-v) remaining rows. Iterating over a vertex cover proves d_t<=t times cover size.

Nondegenerate fixed root triangle: if U^TU is nonsingular, the ambient 2t-space is the orthogonal direct sum of its column space and a nondegenerate t-space. The two labels from U uniquely determine the two free vertices' components on the first summand. Choose one perpendicular component as a basis of the second summand; solve the required remaining cross product for the other. All three labels hold.

Full-rank odd cycle: independently reconstruct A38's [odd-pseudoforest proof](../im-results/full-rank-odd-pseudoforests-agent38.md). For successive products M_i on an odd cycle of length n put K_i=ker M_(i-1) intersect ker M_i^T. If any K_i=0, rotate it to the last vertex. Start U_0=[I;0], X_0=0 and set X_i=M_(i-1)+X_(i-1)^T for i=1,...,n-2. Use U_i=[X_i;I] for odd i and [I;X_i] for even i. These give each preceding product and are full rank. Since n-2 is odd, set B=M_(n-1)^T and U_(n-1)=[B; M_(n-2)+X_(n-2)^T B]. Both remaining products hold and this last frame's kernel is K_(n-1)=0. Otherwise every K_i contains a nonzero vector, chosen as last column of invertible basis R_i. Each transformed edge R_i^T M_i R_(i+1) has zero last row and column. Solve the (t-1)-dimensional labels inductively in 2t-2 rows (t=0 vacuous), and adjoin at every vertex the extra column (1,1) in two new orthogonal coordinates. Its self-product is zero and it is orthogonal to the preceding columns. Undo each R_i. This proves full-rank odd-cycle universality, including triangles with leaves by tree extension.

Diagonal perturbation: any square matrix H admits a binary diagonal D with H+D invertible. Make the first pivot one by choosing its diagonal bit, eliminate other entries in its row and column, then inductively choose remaining diagonal bits for the Schur complement.

## 3. Lift all six d_1<=2 upper prototypes to 2t

Descriptions use exactly the edge order in Section 1.

* **29448:** triangle 345 with separate leaves 2,0,1 at 3,4,5 respectively. Use full-rank triangle then tree extension.
* **21106:** theta endpoints 2,3 with paths 2-3, 2-1-3, 2-0-5-4-3. Fix complementary endpoint frames U,V with their direct label. At 5 choose W=U+V, complementary to both. Solve the three two-edge paths through 1,0,4.
* **12857:** theta endpoints 0,3 with paths 0-4-3, 0-5-3, 0-1-2-3. Choose U=[I;0], V=[I;I] at endpoints and solve the first two paths. For label L=U^TX at 1 take X=[L;L+I], complementary to V since the difference of the blocks is I. Solve 1-2-3.
* **28711:** triangles 012 and 345 joined by edge 03. Put U=[I;0] at 0, V=[M;D] at 3 for bridge label M. Choose diagonal D to make M^TM+D nonsingular; D^TD=D. Both roots have nonsingular self Gram, so their two triangles extend independently by the nondegenerate fixed-root construction.
* **22232:** triangles sharing edge 34 with tips 1,2, plus triangle 045 meeting them only at 4. Fix U=[I;0] at 4, V=[M;I] at 3 with direct label M oriented from 4 to 3. The two tips solve by complementarity; the triangle 045 extends at nondegenerate U.
* **32152:** book of four triangles with common edge 45, separate tips 0,1,2,3. Complementary frames at 4,5 with the prescribed direct product solve all four two-edge paths.

Thus d_t<=2t for any graph of order <=6 with d_1=2, by the cone classification and padding isolates.

## 4. Lift all four d_1<=3 upper prototypes to 3t

31545 is the wheel with hub 5 and a five-cycle; delete hub, use odd-cycle bound 2t, add t rows. 31219 is K2 joined to two disjoint edges; delete the two universal vertices leaving matching width t. 4095 is K3 joined to three independent vertices; the clique is a vertex cover.

23431 is the triangular prism: triangles 023,145, matching 01,25,34. Write the triangles U_1,U_2,U_3 and V_1,V_2,V_3 with matching U_iV_i (U=(0,2,3), V=(1,5,4)). Choose frames U_2,U_3,V_1 together as a basis T of the 3t-space, meeting their sole prescribed internal product U_2^TU_3=M. Specify their complete basis Gram matrix
```
K = [ I+M+M^T   M   I ]
    [ M^T       0   I ]
    [ I         I   0 ].
```
It is symmetric, nonsingular (kernel equations give y=x,z=M^Tx, then x=0) and nonalternating (first diagonal all ones). Every nonsingular nonalternating symmetric binary form has an orthonormal basis: split off norm-one lines; split the residual alternating nondegenerate space into hyperbolic planes. Replace a norm-one line e and hyperbolic pair f,g by e+f,e+g,e+f+g, which are mutually orthogonal of norm one. Iterate. Thus K is the Gram of an actual ordered basis T=[U_2 U_3 V_1] in the standard dot-product ambient.

Write D_1,D_2,D_3 for the t-column blocks of T^{-T}, the dual frames. Their products are blocks of K^{-1}; in particular D_2^TD_1=I because K[x;y;z]=[w;0;0] implies y=x=w,z=M^Tw. U_1 has specified products with all three basis frames; solve them uniquely. V_2 has prescribed products with U_2,V_1; V_3 with U_3,V_1. Choose any particular solutions V_2^0,V_3^0 and set V_2=V_2^0+D_2 L, V_3=V_3^0+D_1 N. These changes do not affect the already prescribed edges. The remaining cross product is
```
(V_2^0)^T V_3^0 + L^T D_2^T V_3^0
  + ((V_2^0)^T D_1 + L^T) N.
```
Set L^T=I+(V_2^0)^TD_1, making the last coefficient I, then choose N for the arbitrary V_2^TV_3 label. This solves every edge. Hence all graphs of order <=6 with d_1=3 satisfy the inequality.

## 5. Remaining widths and minimum order

d_1=0 means edgeless. If d_1<=1, neither a triangle with two 1 labels and one 0, nor a four-vertex path with labels 1,0,1 can occur; both force a zero edge between nonzero scalar endpoints. A connected graph containing neither triangle nor simple four-vertex path as a subgraph is a star or isolate: any degree>=2 vertex has independent neighbors; a nonneighbor at distance 2 would extend a path through another neighbor. If maximum degree<=1 the assertion is immediate. A union of stars has width <=t (center I, leaves arbitrary); isolates width zero. Widths 2 and 3 are covered above. If d_1>=4 and a six-vertex graph has a nonedge, it has a vertex cover of at most four, giving d_t<=4t. In K6, label 1 precisely the edges of a spanning P6. Its scalar Gram matrix is symmetric tridiagonal with nonzero off-diagonals and arbitrary diagonal. Its kernel is at most one-dimensional by recurrence from the first row and then each next row, so rank>=5 and d_1>=5. Vertex cover five gives d_t<=5t. Pad isolates for all smaller orders. Thus minimum counterexample order is seven for every t>=2.

## 6. Minimum edge count (including disconnected graphs of arbitrary order)

Every forest satisfies the inequality: a nonstar component has a four-vertex path, hence d_1>=2, and full-rank tree extension gives width<=2t. Every odd-unicyclic graph satisfies it by the full-rank odd cycle with attached trees, and d_1>=2 since it contains a cycle.

Reconstruct the even-unicyclic consequence of A38's [cactus theorem](../im-results/exact-cactus-diameter-agent38.md), without its sharper width formula. A cycle vertex is free if it has no incident edge outside the cycle. If there are two nonadjacent free vertices, remove them, leaving two nonempty paths. Assign full-rank frames independently on each path. The two missing vertices can be restored by stacked evaluation if their neighboring t-spaces are complementary. The requisite two-pair lemma in a 2t-space: for any t-spaces L_1,L_2,R_1,R_2 there is invertible T with T R_i complementary to L_i for i=1,2. A common complement W of L_1,L_2 is constructed by taking the graph of an isomorphism between their complements of the intersection, plus a complement of their sum. Set S_1=W and S_2 the graph over W of a rank-(t-e) map W->L_2, where e=dim(R_1 intersect R_2). Then S_2 complements L_2 and dim(S_1 intersect S_2)=e. Match bases of intersection, extend in the two spaces and then in ambient space to obtain T mapping R_i to S_i. Apply T on one bipartition of the second path and T^{-T} on the other, preserving edge products. A complementarity constraint involving T^{-T} is equivalent, by orthogonal complementation, to T R_i^perp complementary to L_i^perp; apply the lemma with that pair replaced by perpendiculars. Solve both missing frames; every other frame is full rank and every attached tree extends. Thus width<=2t and d_1>=2.

If there are no two nonadjacent free vertices, the free vertices lie among the endpoints of one edge (possibly none). Label that edge 1 and all other cycle edges 0. For every remaining cycle vertex label an external incident edge 1. Every cycle vertex is forced nonzero in scalar two-row realizations. A zero edge between nonzero two-dimensional vectors forces one line to be the perpendicular of the other. The complementary zero path of odd length forces the endpoint lines of the 1-edge perpendicular, contradiction. Thus d_1>=3. Deleting any cycle vertex leaves a forest, so vertex deletion gives width<=3t. This proves every unicyclic graph satisfies the inequality.

A connected graph with at most seven edges and at least seven vertices is a tree or unicyclic (m>=n-1); smaller components are covered by Section 5. Combine by maximum. Therefore the seven-vertex eight-edge counterexample is also edge-minimal. No claim is made about uniqueness or exact d_t of this cactus beyond the established lower bound.

## 7. Evidence and limits

The exact cover and all ten strict Lean obstructions passed locally. The arbitrary-t constructions, two-pair lemma and size deduction are complete analytic proofs awaiting independent review. The finite cover itself is not a Lean theorem and remote CI is separate from local evidence. This proof uses the original Gram formulation and reconstructs A38's odd-cycle and unicyclic methods with attribution. External novelty priority of the minimum-order/size strengthening remains to be checked. No change to the original verified-problem count.
