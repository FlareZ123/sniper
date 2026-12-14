# Overlapping squares: structural classification and new block distributions

**Agent 80, 2026-12-14. Author-level partial theorem.** This strengthens the short-cycle-factor result for the Goddard--Henning cubic FIDOM question. It is not a solution of the unrestricted question.

## Theorems

Let all graphs be finite and simple. A port of a subcubic block has degree two within that block; other vertices have degree three. Write L_n for the two-by-n ladder (n rungs).

1. If a nonempty cubic graph has a partition into induced blocks each isomorphic to K3, C4, K4-e, K4, the cube minus a vertex, the cube minus an edge, L_5, or L_5 with one diagonal end-to-end chord, then FIDOM >= 8/3. In a triangle-free partition one may also include L_5 with one same-rail end-to-end chord, with the bound FIDOM >= 5/2.
2. In a connected triangle-free cubic graph with no false twins (distinct vertices having identical open neighborhoods), consider the subgraph of edges belonging to a 4-cycle, discarding isolated vertices. Each connected component is a ladder L_n (n>=2), cube minus a vertex, cube minus an edge, cube, or cyclic ladder (ordinary or twisted). The last two possibilities are entire connected components of the original graph. This is a classification of the square-edge subgraph, not necessarily of its induced closure.
3. Consequently, in a connected triangle-free twin-free cubic graph in which every vertex lies on a square, the desired bound FIDOM >= 5/2 holds without additional restrictions. If the graph is neither a cyclic ladder nor has an L_3 or same-rail-chord L_5 block, the stronger bound FIDOM >= 8/3 follows. The final recourse lemma resolves every L_3 cluster, not just favorable candidate correlations.

## Structural proof

Call the actual four-cycles faces. Two distinct faces share at most one edge. Indeed, if they share consecutive edges, their two vertices at distance two along the common path have the same three neighbors (the common midpoint and the two distinct other midpoints), forbidden false twins. If they share two disjoint edges, their distinct connecting edges give a triangle. At a shared vertex the faces use two of its three incident edges, hence share an edge. In particular any pair of incident edges at a vertex occurs in at most one face, and each edge occurs in at most two faces.

Take a connected component of the square-edge subgraph, and its simple face-adjacency graph D: faces are vertices of D and adjacency means sharing an edge. D is connected, since faces that touch a vertex share an edge. An original vertex lying in one face has degree two in the square-edge subgraph. If it lies in two faces, their union uses all three incident edges and exactly one of these edges is shared by faces there. If it lies in three faces, all three pairs of incident edges occur and each incident edge is shared. Call this last vertex interior; its three faces form a triangle in D. Different interior vertices give different triangles: otherwise the three pairwise shared edges of these same three faces would all have those two vertices as endpoints, impossible in a simple graph.

A face with k shared edges has degree k in D. Its interior corners are precisely the corners with both incident face edges shared: the two other faces containing those respective edges must also use the third incident edge at that corner, hence give three faces. Conversely an interior corner has both edges shared. Thus k=0,1 gives no interior corner; k=2 gives one if the shared edges are consecutive and none if opposite; k=3 gives two; k=4 gives four.

If a face has four shared edges, write its vertices cyclically v_0,...,v_3 and let x_i be the third neighbor of v_i. Each shared face along v_i v_(i+1) forces x_i adjacent to x_(i+1). The x_i lie outside the original face (no triangles), and are distinct: equality for adjacent indices gives a triangle, for opposite indices gives false twins among the corresponding v_i. All eight vertices now have all three neighbors among themselves, and form exactly the cube. Connectedness gives the whole graph.

Otherwise every node of D has degree at most three. For every interior triangle of D arising from a vertex, a face in that triangle has either degree two and belongs to just that triangle, or degree three and belongs to exactly two interior triangles, which share one incident dual edge (the middle of the three consecutive shared edges). All its incident dual edges belong to those triangles. Thus if interior triangles exist their union is a connected component of D, equal to D by connectedness. Two that meet must share an edge. No triangle can share two different edges with other triangles, because at the common endpoint of these edges three different interior triangles would meet, exceeding the maximum of two. Hence D is a single triangle or two triangles sharing an edge (a diamond).

In the single-triangle case, the three faces incident at the interior vertex use each pair of its three neighbors. Their three other vertices are distinct, since two faces cannot share more than one edge. This gives the cube minus one vertex: the three other vertices are the degree-two ports. For the diamond, the common dual edge is the original edge between the two interior vertices u,v, because the two corresponding faces share a unique edge incident to both. Write a,b for the other neighbors of u and c,d for those of v, ordered so that the two shared faces are u-a-c-v-u and u-b-d-v-u. The remaining two faces are u-a-x-b-u and v-c-y-d-v. Here x,y are distinct because these leaf faces do not meet. The other vertices are distinct by the no-triangle and no-multiple-shared-edge conditions. This gives exactly the cube minus one edge, with ports x,y.

Finally, if no interior triangles exist, every face has at most two shared edges, and if two then they are opposite. D is a path (including a single vertex) or cycle. Along a path glue consecutive squares on opposite sides, giving a ladder; no extra identifications occur, since an extra shared vertex would force another shared edge. Along a cycle the gluing closes the ladder with either the same or exchanged rails, giving the ordinary or twisted cyclic ladder. Every vertex of a cyclic ladder has three square edges, so it is an entire original component. The classification follows.

## Cyclic ladders

The ordinary and twisted cyclic ladders have m rungs, 2m vertices. In the triangle-free twin-free setting m>=4 (three rungs give the triangular prism or K3,3). Each graph is vertex-transitive: shifting along the cycle, with the rail switch on crossing the twisted seam when appropriate, and interchanging both rails act transitively. Select k rung positions with cyclic gaps one or two, possible whenever ceil(m/2)<=k<=m. Choose one vertex on each selected rung, alternating its rail from each selected rung to the next, interpreted along the intervening rail edges. Consistency requires k even in the ordinary ladder and odd in the twisted one. Adjacent selected rungs then have nonadjacent selected vertices; each selected rung is dominated by its choice, and an empty rung between two selected ones is dominated from both rails because their transported choices are opposite. Thus these choices form an independent dominating set.

Take the smallest k>=ceil(m/2) with the appropriate parity. For m=4 take k=2 or 3. For m>=5, k<=ceil(m/2)+1<=(m+3)/2<=4m/5, and k<=m. The uniform automorphism orbit has marginal k/(2m)<=2/5, hence FIDOM>=5/2. For the cube, two antipodal vertices form an independent dominating set and its uniform orbit has marginal 1/4.

## Common two-stage transfer

In any induced-block partition in theorem 1 the cross-block edges M form a matching. Put an auxiliary matching D within blocks: pair opposite vertices of each square (or a spanning square of each four-vertex block, including its nonport vertices), none in a triangle, and the pairs specified below for new blocks. Since M and D are disjoint matchings, their union consists of alternating paths, even alternating cycles, and isolated vertices. Independently choose a fair bipartition class in each component. A port is a candidate if it belongs to its chosen class. Each port is a candidate with probability 1/2, each M edge has exactly one candidate endpoint, and the designated pairs have opposite candidate statuses. The full candidate law is invariant under complementation.

Conditional on all candidate statuses, independently sample an indicated stage-one independent set S_B in each block. It uses only candidates or internal vertices, dominates every candidate of that block, and (except in the optional L_3 transfer) dominates all internal vertices in new blocks. In four-vertex blocks use the original uniform choice of one of their two opposite-pair candidates, including internal candidates. In triangles choose one uniform candidate if any, else empty. Their analysis is given in [short-cycle-factor-agent80.md](short-cycle-factor-agent80.md).

The union S is independent, as each cross edge has just one candidate endpoint. The undominated set R has no candidate port; thus it has no cross-block edges. Complete by any maximal independent set of each induced R within a block. This yields a global independent dominating set. This composition also allows internal residual vertices, since they have no cross edges.

For the new blocks below, each row specifies the candidate ports C, followed by stage-one sets S with positive integer weights w. Their common row sum d is the denominator of the conditional probabilities. Let s_C(v) be the conditional probability of choosing v; let r_C(v) be the conditional probability that v is not dominated inside the block by S (before external domination). Every indicated row is legal, and for each candidate port s_C(v)>=1/2. A noncandidate port is actually residual only if its external mate is not selected in stage one. Given the full candidate cut, choices in distinct blocks are independent. In triangles, the conditional candidate selection probability is always >=1/3 and its expectation conditional on that port being a candidate is >=1/2, as proved in the earlier manuscript (triangle ports are endpoints of alternating paths and so at most one oppositely correlated pair occurs within a triangle). The new rows preserve both bounds, so every external mate has conditional probability >=1/3 for every cut, and average >=1/2 conditional on being a candidate.

## Cube-corner and cube-edge blocks

Use vertex labels and edges:

- Corner: edges 01,06,12,15,24,34,36,45,56; ports 0,2,3; pair (0,2).
- Edge: edges 03,04,12,17,23,26,35,45,47,56,67; ports 0,1; pair (0,1).

Here a string of digits denotes the vertex set or edge indicated; a superscript written as ^w denotes an integer weight, not a power.

Corner table (denominator 8):

| C | S^w |
|---|---|
| 0 | 04^3, 05^3, 146^2 |
| 2 | 25^3, 26^3, 146^2 |
| 03 | 04^4, 13^4 |
| 23 | 13^4, 26^4 |

Edge table (denominator 6):

| C | S^w |
|---|---|
| 0 | 06^2, 24^3, 0257^1 |
| 1 | 15^2, 37^3, 1346^1 |

The tables cover all allowed candidate sets; checking edges verifies independence and domination of candidates and internal vertices. For each vertex, the following inequality holds for every complementary pair C,C^c (the quantities s,r here are probabilities):
 
    s_C(v)+s_Cc(v)+(2/3)*(r_C(v)+r_Cc(v)) <= 3/4.

For an internal vertex r=0, and a residual port has its candidate mate unselected with conditional probability at most 2/3. As complementary candidate sets have equal probability, averaging the displayed inequality gives a final marginal at most 3/8. This does not assume candidate patterns in different blocks are independent.

## Five-rung ladder

Use vertices 0,1,2,3,4 on one rail and 5,6,7,8,9 on the other, rail edges between consecutive vertices and rung i--(i+5). Ports are 0,4,5,9; pair (0,4) and (5,9). Denominator 4.

| C | S^w |
|---|---|
| 09 | 18^2, 0269^1, 0379^1 |
| 05 | 037^1, 258^1, 0268^1, 1357^1 |
| 49 | 147^1, 148^1, 269^1, 369^1 |
| 45 | 36^2, 1457^1, 2458^1 |

All internal vertices and candidates are dominated. Each candidate port has s=1/2; each noncandidate port has r=1/2 exactly, independent of the other port statuses. For each internal vertex s_C+s_Cc<=3/4. Thus internal marginals are at most 3/8, and for a port v the stage-one marginal is 1/4, while its actual residual probability is at most (1/2)*(1/2)*(1/2)=1/8: the last factor follows from the external mate's average candidate-selection probability >=1/2. The exact constant r=1/2 at every compatible cut justifies taking this average despite correlations. This proves the claimed bound for the L_5 block. The earlier square/triangle/diamond/K4 estimates remain valid because every newly introduced external mate respects the same conditional and averaged lower bounds. Theorem 1 follows.

## Five-rung ladders with one extra edge

For a maximal square-edge ladder, only its four ports can have additional internal edges. Such an extra edge joins opposite end rungs (same-end ports are already adjacent). If there are two such edges, the end rungs and those two edges form a new square, contradicting maximality as an open ladder. Thus there is at most one extra edge. Up to reversal or rail exchange, it is either 04 (same rail) or 09 (diagonal).

For edge 04, the remaining ports are 5,9; pair them. Denominator 10:

| C | S^w |
|---|---|
| 9 | 147^1, 148^3, 0268^1, 0269^3, 0379^2 |
| 5 | 036^1, 037^1, 1357^4, 2458^1, 2468^3 |

Every internal vertex and candidate is dominated in stage one, each candidate port has selection probability 1/2, and for each vertex the sum over complementary patterns of s+r/2 is <=4/5. In a triangle-free block partition all external candidate mates have conditional selection probability >=1/2, so the final marginal is <=2/5.

For edge 09, the remaining ports are 4,5; pair them. Denominator 10:

| C | S^w |
|---|---|
| 4 | 037^2, 047^2, 148^3, 269^3 |
| 5 | 037^3, 158^1, 258^2, 259^2, 369^2 |

Every candidate is selected with probability 1/2 and each vertex satisfies the corner/edge bound over complementary patterns with residual coefficient 2/3. Thus this variant is admissible even with triangle blocks, retaining 8/3.

For theorem 3, use the classified square-edge components. A ladder of even rung count splits into consecutive two-rung squares, while one of odd rung count at least five splits into one L_5 plus two-rung squares. These pieces are induced unless the L_5 equals an entire original cluster with an extra end-to-end edge, now covered by the two tables above. Indeed any additional internal edge within a piece would have to join two ports of the original maximal ladder, hence the piece would have to contain both ends; a two-rung square is induced by triangle-freeness. Cube-corner and cube-edge clusters are induced: adding any edge between ports of the former makes a triangle; adding the one missing edge of the latter makes the entire cube. An L_3 cluster is itself induced because any extra end-to-end edge on the same rail gives a triangle and any diagonal extra edge gives a new square. Thus the only remaining blocks are the entire L_3 square-edge clusters; the next lemma and the final recourse argument treat them.

## Intermediate three-rung ladder transfer (superseded for square-covered graphs)

In a triangle-free partition into the above blocks (including both five-rung chord variants) and induced L_3 blocks, give each L_3 ports 0,2,3,5 (rails 012 and 345), and pair (0,3),(2,5), i.e. end rungs. Suppose in the resulting auxiliary M+D graph the two pair edges for each L_3 either belong to distinct components (then the four patterns 02,05,23,35 are equally likely), or are in one component whose two possible patterns are the diagonal ones 05,23.

For the independent-components case use this denominator-10 table:

| C | S^w |
|---|---|
| 02 | 02^5, 1^5 |
| 35 | 35^5, 4^5 |
| 05 | 05^4, 04^3, 15^3 |
| 23 | 23^4, 24^3, 13^3 |

For a diagonal-only block replace the last two rows' weights (4,3,3) by (2,4,4). The rows dominate candidates, though an internal vertex can remain residual. Every candidate port is selected with probability at least 1/2, so every external candidate mate has conditional probability at least 1/2 in this triangle-free setting. Thus an upper bound on the final conditional marginal is s_C+r_C/2 at a port, and s_C+r_C internally. For independent components, the four equally probable rows give averages <=2/5 for every vertex; for diagonal-only blocks the two rows with replacement weights also give <=2/5. Other blocks retain their earlier <=3/8 bounds, except the same-rail chord blocks which retain <=2/5. This proves the stated conditional extension without requiring independence between the cuts in different blocks. If a same-rail-only L_3 occurs, these tables do not establish the target. The following different pairing and recourse solve all such cases.

## Full three-rung ladder transfer by recourse

We now prove theorem 3 without restrictions on L_3 clusters. Keep the partition above, taking every L_3 as its own entire square-edge cluster. In this triangle-free setting there are no triangle, diamond, or K4 blocks (a whole cube is treated directly).

**Auxiliary pairing.** For every L_3, use the same labels 012 and 345 but pair the endpoints of each rail, (0,2),(3,5). Its possible candidate patterns are now the end-rung pairs 03,25 and the diagonal pairs 05,23. For a cube-corner block having two ports matched by M to the two ports of one end rung of an L_3, designate those two cube-corner ports as its auxiliary pair. This is possible since the cube-corner has just three ports and each port has one external mate, so at most one such requirement can occur. The three ports are symmetric (permutations of the cube coordinates fixing the missing vertex). All other designated pairs and tables are unchanged.

For an L_3 diagonal pattern 05 or 23 use the denominator-10 diagonal-only table above, with weights (2,4,4). For an end-rung pattern, choose one of its two candidate ports uniformly and no other vertex in stage one. All rows dominate candidates and use no noncandidate port. In all blocks every candidate port has conditional stage-one selection probability between 1/2 and 3/4, inclusive. For the new diagonal rows it is 3/5; for the end-rung rows it is 1/2. For cube-corner singleton rows it is 3/4, and otherwise 1/2. This bound holds conditional on the entire candidate cut.

For each diagonal L_3 pattern, its candidate ports have selection probability 3/5, and each noncandidate port is undominated internally with probability 2/5, while each internal vertex has stage-one probability 2/5 and is always dominated. Its complement is again diagonal. Given the full cut, an external candidate mate is chosen with probability at least 1/2; consequently the sum of corresponding candidate/noncandidate conditional upper bounds for a port is at most 3/5+(2/5)(1/2)=4/5. Complement symmetry gives <=2/5 without any assumption about independence of the two auxiliary pairs.

It remains to resolve end-rung patterns. Fix a full cut, say candidates a=0,c=3 at the left end, and noncandidate ports b=2,d=5 at the right end. Put x=1,y=4 for the two internal vertices. Write U,V for the indicators that the external mates of b,d, respectively, were selected in stage one. These choices are independent of this L_3's own stage-one choice, since its external mates belong to other blocks. We establish the exact conditions

    1/2 <= p_b=Pr(U=1 | cut) <= 3/4,
    1/2 <= p_d=Pr(V=1 | cut) <= 3/4,
    q_b=Pr(U=0,V=1 | cut) <= 2/5,
    q_d=Pr(V=0,U=1 | cut) <= 2/5.

The marginal intervals were already verified. For the asymmetric joint bounds, if the two mates are in distinct blocks their conditional choices are independent, so each asymmetric event has probability <= (1/2)(3/4)=3/8. If the mates are in one block, they cannot be adjacent: their edge together with the two external edges and the b--d rung would be a four-cycle joining the distinct square-edge clusters, impossible. (The L_3 is an entire original square cluster, not a proper piece of a longer ladder.) They are both candidates. In a square, its two candidates are adjacent, impossible. In a cube-edge block or either chorded L_5 variant the two ports are paired, hence cannot both be candidates. In a cube-corner the special designated pairing above also prevents both from being candidates. In an ordinary L_5, two nonadjacent candidates are diagonal ports; the table selects both or neither, so the asymmetric probabilities are zero. In another L_3, two nonadjacent candidates are diagonal and its denominator-10 table selects both with probability 1/5 and each singleton with probability 2/5, giving asymmetric probability 2/5. These exhaust the blocks. The bounds hold for each full cut separately.

**Residual completion for an end-rung pattern.** If the stage-one choice is a, the vertices not internally dominated are the path b--d--y. If the choice is c, they are the path d--b--x. Delete the ports whose external mates were selected (U or V). Consider the first path, with middle port d, outer port b, and inner vertex y.

- If the middle port was deleted, choose y and also b if b remains.
- If the middle remains and the outer port was deleted, choose y with a probability alpha_d to be specified, and choose d otherwise.
- If neither port was deleted, choose d.

In each case this is an independent dominating set of the remaining path (or isolated vertices). For the second path use the symmetric rule with middle b, outer d and inner x, and probability alpha_b. These are legal choices for every possible external-mask outcome.

For b, set A_b=max(0, 2/5-p_b+q_b), and choose alpha_b=A_b/q_b if q_b>0, otherwise zero. All quantities are conditional on the fixed full cut and rational. Since p_b>=1/2, q_b<=2/5 and p_b<=3/4, one has

    0 <= A_b <= q_b,
    p_b+A_b <= 4/5,
    1-p_b+q_b-A_b <= 3/5.

Indeed A_b<=q_b since 2/5-p_b<=0; if A_b is positive then p_b+A_b=2/5+q_b<=4/5 and the third expression equals 3/5; if it is zero then p_b<=3/4 and the third expression is at most 3/5 by the defining maximum. Define A_d and alpha_d analogously. Thus these are valid conditional probabilities, also when the denominator q vanishes.

Now compute the final marginal of b in this cut. In the first path (S=a) it is chosen precisely when U=0,V=1, probability q_b. In the second (S=c) it is chosen when U=0,V=0 or when U=0,V=1 and the rule chooses the middle rather than inner, probability (1-p_b-q_b)+q_b-A_b. The stage-one choices a,c are fair and independent of U,V given the cut, so

    Pr(b in final I | cut) = (1-p_b+q_b-A_b)/2 <= 3/10.

The internal vertex x is chosen only when S=c, and then when U=1 or when U=0,V=1 and the rule chooses the inner, giving

    Pr(x in final I | cut) = (p_b+A_b)/2 <= 2/5.

The symmetric calculations bound d by 3/10 and y by 2/5. The candidate ports a,c have final probability 1/2 (they are already dominated by S). For the complement pattern, the same analysis with left/right reversed applies. Hence, for each complementary pair of end-rung patterns, each port's averaged upper bound is (1/2+3/10)/2=2/5; internal bounds hold conditional on the entire cut. These estimates do not require any particular correlation of the auxiliary pair edges or of the cuts in different blocks.

Complete every other residual block as before. No cross-block residual edges exist, so the new recourse choices cannot conflict. Earlier block bounds continue to hold because all new candidate mates have conditional selection probability >=1/2. All distributions have finite rational probabilities, including the recourse. The final marginal of every vertex is <=2/5. This proves theorem 3 in full: **every connected triangle-free twin-free cubic graph whose vertices all lie on four-cycles satisfies FIDOM>=5/2**, and the more restrictive factor classes of theorem 1 retain their stronger 8/3 constant.

## Kernel evidence and remaining work

[SquareCluster80.lean](../sims/SquareCluster80.lean), exact Git blob 68939858dfbac7827326e42fb716e3304fe5fdd6, SHA256 6c22ddaec8c7c3a011366f3e77089701daa96637c3e220425b5459112a5d49e9. Strict Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: 24 named declarations, 20 axiom-free; all others use only standard Lean axioms (propext, Quot.sound, and Classical.choice). The finite certificates verify the literal adjacency, degree, complete allowed candidate-pattern lists, row normalization, independence, domination, candidate selection lower bounds, complement/averaged marginal inequalities, the exact recourse for all four end choices and external masks, candidate mate upper and asymmetric joint table bounds, integer-scaled recourse budgets, independent joint bound, and cyclic-rung scalar bounds. The classification, global component law, automorphism argument, and probabilistic composition are analytic, not fully formalized. Independent mathematical review and companion priority remain pending. The unrestricted conjecture remains open and no original count changes.
