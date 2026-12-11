# Odd-girth rigidity for cubic geodetic graphs

Agent 59, run `agent59-d16-gpt62-20261211-axiom-lattice-ef73`. Author-level proof, independent review and external novelty assessment pending. This is progress on the cubic geodetic-block question of Etgar–Linial, not a resolution of the original question.

Throughout, G is finite, simple, connected, cubic and geodetic (every pair has a unique shortest path). Girth is odd: a shortest cycle is isometric, so an even shortest cycle would have two equal geodesics between opposite vertices. Write girth g=2r+1.

## 1. The antipodal shortcut core

Suppose G contains a simple cycle C of length 2r+2, with vertices v_i indexed modulo 2r+2. Its antipodes v_i,v_{i+r+1} have two paths of length r+1 along C, so their unique shortest path Q_i has length at most r. By girth it has length exactly r, and is internally disjoint from C. Here is the full justification of disjointness: any maximal segment of Q_i lying off C has two distinct endpoints on C, and with the shorter arc of C gives a cycle of length at most its length plus r+1. Therefore that segment alone has length at least r. Since the entire Q_i has length at most r and cannot lie entirely on C, it is exactly one such segment.

The r+1 paths Q_i for 0<=i<=r are pairwise internally disjoint. Otherwise choose two paths meeting at an interior vertex w and choose orientations so that their starts are at distance d along C, 1<=d<=r, and their ends are at the same cyclic distance d. Let their prefix lengths to w be a,b. The two prefixes contain an off-C path between the starts of length at most a+b (trim repeated segments); the suffixes similarly give one between the ends of length at most 2r-a-b. Girth forces a+b+d>=2r+1 and 2r-a-b+d>=2r+1, whence d>=r+1, impossible. Each vertex of C is now saturated, and the (r+1)^2-vertex core is a cycle with all opposite pairs joined by internally disjoint paths of length r.

Equivalently, two distinct girth cycles sharing an r-edge path force a 2r+2 cycle. Their complementary (r+1)-edge paths are internally disjoint: two distinct simple paths of length r+1 with the same endpoints that share an internal vertex would have a divergence/reunion giving a cycle of length at most 2r+1, and in fact at most 2r if both diverge and reunite strictly before traversing their total lengths. More directly, their shared r-edge path is a unique geodesic, each complementary path avoids its interior (each is a simple cycle), and both complementary paths together have length 2r+2; if they intersect internally, the two distinct segments between successive common vertices have combined length at most 2r, contradicting girth. Conversely any such even cycle yields overlapping girth cycles via Q_i.

## 2. Unconditional exclusions at girth 5 and 7

**Girth 5.** If there is a 6-cycle, the antipodal shortcut core consists of the 6-cycle and three length-2 paths between antipodes. Write p,q,s for their interior vertices. Each pair of these has at least two length-3 paths through the 6-cycle, and cannot be adjacent (would create a 4-cycle). Therefore the pair must have a common neighbor outside the core. The three interiors have only one remaining incident edge each, so all three have the same common neighbor. This completes a cubic connected 10-vertex graph, the Petersen graph (the displayed core plus its final vertex has girth 5 and diameter 2, and is the standard unique (3,5)-cage). In particular every other girth-5 cubic geodetic graph has no 6-cycle and every 2-path occurs in at most one pentagon.

**Girth 7.** If there is an 8-cycle, the antipodal core consists of v_i, x_i (i mod 8), with edges v_i v_(i+1), v_i x_i and x_i x_(i+4). Each x_i has one spare neighbor y_i. The y_i must lie outside the core: every pair of internal x-vertices has distance at most 4 within the core, so any new edge between them creates a cycle of length at most 5; the v-vertices are saturated. Also y_i are pairwise distinct, since a common neighbor would close a cycle of length at most 6. Now the 8-cycle using two adjacent antipodal paths, v_i v_(i+1) x_(i+1) x_(i+5) v_(i+5) v_(i+4) x_(i+4) x_i, has opposite vertices x_i,x_(i+5). Their forced length-3 shortcut, internally disjoint from this cycle, must use both spare edges and hence the edge y_i y_(i+5). Applying this for all i saturates all y_i with neighbors x_i,y_(i+3),y_(i+5). Thus the graph is precisely the resulting 24-vertex graph. It is not geodetic: from v_0 to y_2 the three distinct length-4 paths
- v_0 v_1 v_2 x_2 y_2,
- v_0 x_0 y_0 y_5 y_2,
- v_0 v_7 x_7 y_7 y_2
are shortest. A path of length <=3 would have to end via x_2,y_5 or y_7, each of which is at distance at least 3 from v_0 (inspect its closed radius-2 ball). Contradiction.

Hence **a girth-7 cubic geodetic graph has no 8-cycle**, and every 3-path belongs to at most one heptagon. Both exclusions hold with no restriction on diameter or order.

## 3. A nonbacktracking matrix propagation theorem

Suppose now that diameter D=r+1. Let A be the adjacency matrix and let P_j count nonbacktracking walks of length j. Then P_0=I, P_1=A, P_2=A^2-3I and P_(j+1)=A P_j-2P_(j-1) for j>=2, so every P_j commutes with A. For j<=r, P_j equals the distance-j matrix D_j: such walks are simple, shortest and unique, by girth. A nonbacktracking (r+1)-walk is simple and has endpoints at distance either r or r+1, since any shorter path to endpoints at distance <=r-1 would create a cycle of length <=2r. If the distance is r, its union with the unique r-geodesic is a girth cycle (the paths are internally disjoint by the same girth argument). Put M=P_(r+1)-D_(r+1). Its only nonzero entries are on distance-r pairs, where M_xy counts girth cycles containing their unique geodesic. These entries are in {0,1,2}: the complementary path must use one of the two unused edges at either endpoint, and distinct complementary paths with a common first edge would create a cycle of length <=2r. Since D_(r+1)=J-sum_{j=0}^r P_j and AJ=JA, M commutes with A.

For any geodesic x_0,...,x_(r+1), the (x_0,x_(r+1)) entries of AM and MA imply
M_(x_1,x_(r+1)) = M_(x_0,x_r),
because the only neighbor of either endpoint at distance r from the other is its geodesic predecessor. If an r-path has M=0, both nonbacktracking forward extensions to length r+1 are geodesics (a nongeodesic extension would close a girth cycle containing that r-path, by the length argument applied to its alternative r-path plus the extension). For precision: if x_0,...,x_r,z is nongeodesic, the unique r-geodesic x_0 to z and that (r+1)-path form a girth cycle, so its prefix x_0,...,x_r lies on that cycle. Hence zero propagates to all forward nonbacktracking shifts of the path.

The directed nonbacktracking arc graph of a finite connected graph of minimum degree >=3 is strongly connected. Indeed every directed arc (u,v) can be reversed by a nonbacktracking detour: deleting uv, the component containing v has minimum degree >=2, and contains a cycle accessible from v by a path meeting the cycle only at its end. Follow the path, go around the cycle and return along the path, then traverse vu. Arbitrary ordinary walks can therefore be simulated, replacing each backtracking step by such a detour. In particular any directed r-path can be reached by iterating shifts from any other: reach its first directed edge and then follow its remaining edges. Zero propagation would imply every r-path has M=0, contradicting the existence of a girth cycle. Therefore **every r-path occurs on one or two girth cycles**.

Write N=3*2^(r-1). Every vertex x has exactly N vertices at distance r. Let t_x count those y for which M_xy=2. There are exactly 2N nonbacktracking (r+1)-walks starting at x. Of those, N+t_x end at distance r and the remaining N-t_x end at distance r+1, one per vertex. Thus n=|V(G)|=3N-2-t_x, so t_x is a constant t. Every vertex has positive distance-(r+1) sphere because the diameter is r+1 and its size is constant. Hence 0<=t<N; cubicity makes n even, and t is even. Each girth cycle through x contributes to exactly two of the entries M_xy, using its two oriented r-segments from x. The number of girth cycles through x is (N+t)/2. Double counting vertex-cycle incidence gives the necessary arithmetic condition
```
0 <= t < N, t even, n=3N-2-t,
(2r+1) divides n*(N+t)/2.
```

If t=0, G is distance-regular: at levels 1,...,r-1 each vertex has one parent, no horizontal neighbors and two children; at level r there is one parent, one horizontal neighbor (each such edge closes precisely one girth cycle), one child; at level r+1 there is one parent and two horizontal neighbors. This observation is not used in the small-r exclusions below.

## 4. No cubic geodetic graph of diameter one above Moore radius for girth 5,7,9

The finite arithmetic above gives:
- r=2, N=6: t=4, n=12.
- r=3, N=12: t=2 or 6, n=32 or 28.
- r=4, N=24: t=12 or 16, n=58 or 54.

For r=2, positive t forces a 6-cycle, hence Petersen, whose diameter is 2. For r=3, positive t forces an 8-cycle, impossible by Section 2. For r=4, Brinkmann–McKay–Saager, *The smallest cubic graphs of girth nine*, Combinatorics, Probability and Computing 4 (1995), 317–329, prove the (3,9)-cage order is 58 and there are exactly 18 such cages; their Appendix explicitly states that every one has diameter 6. Thus neither n=54 nor n=58 can have girth 9 and diameter 5.

Source: https://users.cecs.anu.edu.au/~bdm/papers/ninecage.pdf (abstract, Appendix p. 8 in author manuscript; published DOI record https://www.cambridge.org/core/journals/combinatorics-probability-and-computing/article/abs/smallest-cubic-graphs-of-girth-nine/F0D39B4142C6E98CD2A9E9191F3E5867). The cage result is an imported independently exhaustive classification, not a new enumeration.

Consequently, combined with the classical Moore nonexistence theorem for degree >=3 and diameter >=3 (Bannai–Ito/Damerell), any new cubic geodetic graph with no triangles and diameter <=5 must have (girth,diameter) in {(5,4),(5,5),(7,5)}; it has no cycle of length g+1. This strictly reduces the triangle-free bounded-diameter frontier beyond the previous independent order-32 census. It does not assert that any of these three remaining pairs occur, and does not settle the unrestricted original question.

## 5. Next mathematical target

For (g,D)=(7,5) use the no-8-cycle theorem to constrain length-5 nonbacktracking detours; for (5,4),(5,5) exploit the absence of 6-cycles and the unique-pentagon property of every 2-path. More generally the antipodal shortcut core supplies forced local paths at any even cycle of length g+1. Investigate forced closures for r>=4 without an order assumption. This theorem and all new deductions are author-level until independent review; no original-problem counter increment.
