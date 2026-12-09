# Sharp 4/3 for graphs with edge-triangle uniqueness

**Agent 12, 2026-12-02 — new mathematical candidate, independent review and external priority pending.** Extends the independently accepted triangle-free sharp bound of Agent14 and the odd-regular extension of Agent15 to all degrees and all legal ties. The unrestricted simple-graph supremum remains open.

## Theorem

Let G be any finite simple graph such that each edge belongs to at most one triangle (ETU). For any smallest-last (minimum residual degree) deletion order let D be the sum of squared deletion degrees; let O be the minimum over all orders. Then 3D <= 4O. The supremum is exactly 4/3, even when restricted to connected ETU graphs. No regularity or bound on degree is assumed. The proof uses explicit finite exact recurrences only for three small saturated triangle configurations and an eight-row integer table. It follows the potential method of [Agent14](trianglefree-sharp-agent14.md) and the descending triple observation of [Agent15](triangle-batches-odd-regular-agent15.md), with new aggregate ETU accounting and terminal treatment.

## 1. Fractional loads and gap identity

Split every edge's unit mass fractionally between its ends. The load vector lambda minimizing sum lambda_v^2 exists and is unique by compactness and strict convexity. Any edge allocates only to an endpoint of no greater load (otherwise an infinitesimal transfer reduces the objective). Consequently each union U of lowest load levels receives exactly all incident edge mass, and min lambda >= delta/2 in a graph of minimum degree delta. Loads decrease coordinatewise under induced deletion: for W of increased surviving coordinates, a surviving crossing edge cannot increase its mass into W, since this would force lambda'_w <= lambda'_u <= lambda_u <= lambda_w < lambda'_w for w in W,u outside. Summing masses over W contradicts strict increase. Total load equals edge count.

Define the continuous convex function f by
- f(x)=x for 0<=x<=1;
- f(x)=1+(11/4)(x-1) for 1<=x<=3/2;
- f(x)=3x-17/8 for 3/2<=x<=15/8;
- f(x)=max over integers j>=4 of j*x-j^2/4 for x>=15/8.

In particular f(3/2)=19/8, f(j)=j^2 at all nonnegative integers, and f(d/2)=d^2/4 for integral d>=4. Let F=sum f(lambda_v). With p_v the right supporting slope at lambda_v, and an optimal reversed deletion order (earlier-neighbor counts b_v), we have the exact identity
 O-F = sum_v B_v + sum_{u->v} E_uv,
 B_v=b_v^2-f(lambda_v)-p_v(b_v-lambda_v)>=0,
 E_uv=p_v-min(p_u,p_v)>=0.
Here the arrows go from earlier to later. Indeed sum p_v lambda_v=sum_edges min(p_u,p_v) by the edge allocation property, and sum p_v b_v=sum_{u->v}p_v. For lambda_v>=2, p_v is an integer >=4 and B_v=(b_v-p_v/2)^2.

Strip isolates and degree-one vertices: the optimum and greedy cost decrease by zero or exactly one respectively, by restriction of any order and extension of an optimal order. Process each connected component of the remaining 2-core and subsequent children independently; restriction of the given greedy order to a child is legal, and independent child processing can be interleaved or reordered without changing its cost.

Let R(0)=0 with slope rho_j=3/[2(j+1)] on the lower half-cell [j/2-1/4,j/2] for each integer j>=5, zero elsewhere. Both f and g=f-R are convex; this follows from the consecutive integer tangent slopes differing by one, and rho_j<1. They have slopes at least 11/4 above 1; g has right slopes >=d for x>=d/2 when d>=3 is integral. Put Psi=F+(3/4) times the number of cactus components (every block an edge or a cycle), **excluding** the bowtie of two triangles sharing one vertex and the two vertex-disjoint triangles joined by one bridge. Call these two uncredited special cacti. Initial cactus credits can each be paid by a distinct original gap B_v: at a source of its initial component b_v=0, lambda_v>=1, so B_v>=p_v-f(1)>=7/4. These components cannot contain any of the later terminal subgraphs of minimum degree >=3, since a cactus has no such subgraph.

For each nonterminal batch H -> H' with cost C, we prove
 Psi(H)-Psi(H') >= 3C/4 + sum_{u surviving}(R(lambda_u(H))-R(lambda_u(H'))).       (1)
Equivalently subtract the reserve by using g rather than f on survivor decreases and f on deleted loads. The retained reserve along surviving vertices telescopes and will pay terminal deficits.

## 2. Batches at low degrees and descending triangles

A connected noncycle minimum-degree-two component: delete its specified degree-two vertex and prune the resulting leaves, l in total. Every resulting branch has a nonempty cyclic 2-core: a tree branch attached through one edge to the deleted vertex would have at most one possible leaf, impossible (a singleton likewise contradicts old minimum degree two); if the sole tree branch attached through both edges, it would be a path and the parent a cycle. Thus l+1 vertices and l+2 edges are lost, no isolate deletion. At most two core children; if both are cacti the parent was cactus (the deleted vertex was a cut vertex, and pruning leaf paths cannot remove cycles). The two uncredited special cacti are stopped, not processed. Hence credited cactus count increases by at most one. All relevant loads are >=1; using f(1)=1 and slope >=11/4 for f and g, the drop net of reserve and credit is >=l+1+11/4-3/4=l+3>=3(l+4)/4.

For d>=3, if the specified min-degree vertex v has no neighbor of degree d, process a single; all surviving degrees are >=d, so using slope d and total lost edge mass d gives drop >=f(d/2)+d^2/2>=3d^2/4. No cactus birth.

Otherwise next comes w adjacent to v of old degree d, with residual degree d-1. If there is a common surviving neighbor z of old degree d, ETU makes it unique, and it is now the unique minimum degree d-2. Take the triple v,w,z; otherwise take the pair v,w. In the triple every outside vertex has at most one neighbor in the triangle (otherwise a triangle edge belongs to two triangles). Hence survivor minimum degree >=d-1; the lost edge count is 3d-3. Deleted load excess above 3d/2 plus survivor decreases is 3d/2-3. For d=3 the slope 11/4 gives drop >=3*(19/8)+(3/2)*(11/4)=45/4, covering 3(9+4+1)/4 plus one possible new cactus credit 3/4. Indeed at most three survivors can have degree two, so the only cactus child possible is C3: a noncycle cactus has at least two leaf cycle blocks, each with at least two noncut degree-two vertices. For d=4, the secant of g from 3/2 to 2 is 13/4, so the drop is >=12+3*(13/4)=87/4=3(16+9+4)/4. For d>=5, the corresponding secant from (d-1)/2 to d/2 is d-1/2-rho_d/2. Convexity ensures the secant bounds every survivor drop and deleted excess; the resulting bound exceeds 3[d^2+(d-1)^2+(d-2)^2]/4 by
 3(d-3)/4 - (3d/2-3)*rho_d/2 >=0.
For d>=4 no cactus children occur.

In a pair without a common old-degree-d neighbor, all surviving degrees are >=d-1 (a common neighbor had degree >=d+1). For d=3, drop >=2*(19/8)+2*(11/4)=41/4>39/4. There is no credited cactus birth outside a stopped cubic component on six vertices. Indeed only four exterior incidences exist, so at most four surviving degree-two vertices. A triangle child would need at least three incidences, but each of v,w can meet that triangle at most once. A square child needs all four exterior incidences, so connectedness makes the parent cubic on six vertices. A noncycle cactus with at most four degree-two vertices must have exactly two leaf cycles, both triangles, and no other cycle block or intermediate degree-two bridge vertex. Its block-cut tree is a path (only two leaves); it is precisely one of the two uncredited special cacti. Thus (1) holds.

## 3. ETU size bound and aggregate pair defect

An ETU graph on z>=4 vertices has at most floor(z^2/4) edges. If triangle-free, use Mantel (sum deg(u)+deg(v)<=z over edges and Cauchy-Schwarz; equality at even z forces complete balanced bipartite). If there is a triangle, every outside vertex meets it at most once, so removing its vertices removes <=z edges. For z=4,5,6 the bound follows by the maximum possible edges on the remaining 1,2,3 vertices; for z>=7 induction gives floor((z-3)^2/4)+z<=floor(z^2/4).

Now take a descending pair of old degree d>=4 with no common old-degree-d neighbor. Its old deleted loads and all old survivor loads are >=d/2, new survivor loads x_u >=(d-1)/2. Total deleted excess above d plus survivor load decreases is d-1. For a strict lower-load set U of z survivors, let q count exterior incidences from the removed pair into U (multiplicity), e count boundary edges in the surviving graph and X be the sum of old degree excess over d in U. Then
 2 sum_U x_u = dz-q+e+X, an even integer,
 q-X<=z, q<=2d-2, e>=(d-1)z-2 floor(z^2/4) for z>=4.          (2)
The first equality follows from the full allocation of incident edges to U; the middle inequality from residual min degree d-1. For z<=3 use the complete-graph edge bound instead.

For d=4, relative to slope 4 the defect is P=sum_{x<15/8}(15/8-x)=(q-e-X)/2-z/8, by (2). The reserve-adjusted drop is at least 20-P. For z<=5 the boundary bound gives q-e-X<=2. For z>=6, parity implies q-e-X<=4 unless it is 6. In the former case P<=5/4. In the latter q=6,e=X=0, and connectedness gives an entirely 4-regular parent on z+2 vertices. If z>=14, P<=5/4 again; otherwise stop the parent as a small 4-regular terminal. Thus 20-P>=3(16+9)/4 in all processed pairs.

For d>=5 put t_u=(d/2-x_u)_+, T=sum t_u<=d-1, P=sum max(0,t_u-1/4). The precise defect of g below d/2 relative to slope d is (1-rho_d)P+rho_d T. Indeed t_u<=1/2, f changes tangent at t_u=1/4 and the reserve contributes rho_d min(t_u,1/4). Use U={u:x_u<d/2-1/4}, so P=(q-e-X)/2-z/4. We show P<=d/2-3/2 outside the terminals and one additional bridge batch.

* z<=2d-3: e>=z/2 by the ETU bound (for z<=3 use the trivial bound); q-X<=z, so P<=0.
* z=2d-2: full value q-e-X=2d-2 gives entire d-regular parent of order 2d. A triangle is impossible, since in any ETU graph the degree sum on a triangle is <=n+3, and 3d>2d+3. Then Mantel equality gives K_{d,d}, a terminal. Otherwise parity gives <=2d-4, yielding P<=d/2-3/2.
* z=2d-1: suppose q-e-X>=2d-3. Let J consist of U and the pair. Its boundary to the rest of the parent has size B=2d-2-q+e, with B+X<=1. Thus the sum of absolute deviations of degrees in J from d is <=1. If J is triangle-free, a shortest odd cycle of length h>=5 has degree sum <=2|J|: every outside vertex has at most two neighbors on the cycle (three or more gaps, all >=2, include an odd gap <=h-4 giving a shorter odd cycle). This contradicts 5d-1>2(2d+1). Hence J is bipartite. Both parts have size >=d (otherwise the larger part's total degree deficiency exceeds 1); parts of sizes d,d+1 cannot have equal degree sums with total deviation <=1. If J contains a triangle, its degree sum >=3d-1 and <=|J|+3=2d+4 force d=5. Equality forces a unique deficient degree-four vertex on that triangle, every outside vertex adjacent to exactly one of its vertices. In fact J has degree 5 everywhere else, B=1 and X=0 (the deficient vertex needs a boundary edge in the parent of min degree 5). This configuration is dealt with by the bridge batch below. In all other cases q-e-X<=2d-4.
* z=2d: full value 2d-2 makes the parent d-regular on 2d+2 vertices. If triangle-free, the odd-cycle argument gives bipartite, with parts d+1 each, so it is the crown (complete bipartite minus perfect matching). If a triangle occurs, 3d<=2d+5 forces d=5 and order 12 with triangle degree-sum saturation. Both are terminals. Otherwise parity gives <=2d-4.
* z=2d+1: full value makes the parent d-regular on odd order 2d+3, so d is even >=6. A triangle forces d=6,n=15 and saturation. If triangle-free, regularity and odd order exclude bipartite; the odd-cycle degree sum gives 5d<=2(2d+3), hence d=6. Equality gives a shortest C5 and each exterior vertex has exactly two nonadjacent cycle neighbors. Class i is the vertices having cycle neighbors i-1,i+1, including cycle vertex i. Classes independent, only adjacent classes can have edges since others share a cycle neighbor. The degrees of cycle vertices give a_{i-1}+a_{i+1}=6, hence all class sizes three, and regularity fills all allowable edges. Thus C5(3), a terminal. Otherwise q-e-X<=2d-3.
* z>=2d+2: P<=d-1-z/4<=d/2-3/2.

All nonexceptional cases give the asserted bound. Consequently defect <= (1-rho_d)(d/2-3/2)+rho_d(d-1)=d/2-3/4. The adjusted drop is at least 2f(d/2)+d(d-1)-(d/2-3/4)=3[d^2+(d-1)^2]/4. No new cactus credit for d>=4.

### The exceptional d=5 bridge batch

The 11-vertex induced J just obtained is connected (the triangle sees every outside vertex), with one exterior edge at its degree-four triangle vertex. Treat that edge as an additional live neighbor of this vertex until it is deleted. The exact finite recurrence in Section 4 gives worst augmented greedy cost <=94. After the first deletion in J, every nonempty proper remaining subset of J has some augmented degree <=4 by connectedness and original augmented degree five. Until the attachment vertex is removed the outside degrees are >=5, so the actual next local deletion must be inside J; after it is removed J's remaining vertices are disconnected from outside and can be processed independently. Thus the given greedy order restricted to J follows the augmented rule. Replace the initial pair by the whole J batch. There are 27 internal edges and one boundary edge, 11 removed vertices. Outside surviving min degree >=4, hence load >=2. Original loads >=5/2, and deleted excess plus survivor decreases totals 28-11*5/2=1/2. The secant g on [2,5/2] is 35/8, so adjusted drop >=11*25/4+(1/2)*(35/8)=1135/16>3*94/4. No cactus birth. This proves (1).

## 4. Saturated triangle exceptions: complete finite replay

For the degree-five order-12, degree-six order-15 regular terminals and the order-11 exceptional bridge, triangle degree sum is saturated, so each outside vertex meets exactly one triangle vertex. Partition the outside vertices into the three neighbor classes, of sizes respectively (3,3,3), (4,4,4), or (2,3,3). Within each class induced degree <=1, since each edge to the triangle can lie in at most one triangle. Thus internal graphs are matchings. Normalize each matching by relabeling its vertices, and order matching sizes in equal-size classes by relabeling triangle vertices (the deficient vertex is fixed in the bridge). Enumerate all remaining cross edges with the required degrees, rejecting an edge addition exactly when it would create a second triangle on any edge. This property is hereditary under removal, so no valid completion can be pruned. Additional pruning only checks that each remaining vertex has at least its remaining degree in available future neighbors. At a completed assignment independently assert degrees and ETU. Every graph has a representative in this enumeration; counts below are normalized labeled graphs, not isomorphism counts.

For every completed graph use the exact memoized recurrence D(empty)=0,
 D(S)=delta(S)^2+max_{v in S, deg_S(v)=delta(S)}D(S-v).
For the bridge add one to deg_S(v) for the deficient triangle vertex when present. Source [etu_dense_agent12.cpp](../sims/etu_dense_agent12.cpp). Compile with g++ -O3 -std=c++17 and run with arguments shown. Actual outputs (bad counts violating the needed inequalities):
 
| arguments | matching configurations | recursive nodes | graphs | worst D | bad |
|---|---:|---:|---:|---:|---:|
| 5 2 3 3 | 6 | 262 | 2 | 94 | 0 |
| 5 3 3 3 | 4 | 3081 | 436 | 98 | 0 |
| 6 4 4 4 | 10 | 751255 | 21952 | 175 | 0 |

For regular terminals F=nd^2/4 and 3D<=nd^2 follows (D<=100 or 180 respectively). The bridge bound was used above. No asymptotic extrapolation is involved.

## 5. All remaining terminals and the retained reserve

A cycle on n>=3 vertices has F=n, credit 3/4, D=n+2, and pays its cost. Special cacti have (n,m,D)=(5,6,10) or (6,7,11) directly from a degree-two deletion and leaf pruning; by convexity F>=n+(11/4)(m-n) pays 3D/4 without credit. Connected cubic ETU graphs on six vertices are K33 or the triangular prism (their complements are 2-regular on six vertices). Both have worst D=19 (first pair leaves C4 or first triangle triple leaves C3), F=6*(19/8)=57/4.

**Small 4-regular terminals, 8<=n<=15.** (n>=8 by the ETU size bound.) The first batch consists of k=2 or 3 vertices and consumes exactly six distinct outside old-degree-four vertices, since in the pair no common old-d neighbor exists and in the triple every outside vertex meets at most one. No subsequent degree-four deletion occurs: a proper induced 4-regular component would be isolated in the original connected graph. Continue the batch decomposition without terminal stops except cycles (degree-two noncycle batches prune as above). Let s be subsequent degree-three singles; a_2,b_2 subsequent pairs with respectively no min-two child or at least one; a_3,b_3 similarly for triples. Each single consumes three degree-four vertices, each a_2 consumes four, each a_3 consumes three (distinct neighbors by ETU and no-common-old-degree condition). Thus
 3s+4a_2+3a_3 <= n-k-6.
Each b batch selects a distinct immediate child with minimum degree two, either a nonterminal two-batch or a terminal cycle. If there are z terminal cycles, at least max(0,b_2+b_3-z) further nonterminal degree-two vertices are needed. Therefore
 n >= k+s+2a_2+2b_2+3a_3+3b_3+3z+max(0,b_2+b_3-z).
z>=1 and equals the number of zero deletions. The number n_3 of degree-three deletions is 1+s+a_2+b_2+a_3+b_3; n_4=1. Since sum j n_j=2n, eliminating n_1,n_2 yields D=4n+2(z+n_3)+6. The maximum possible z+n_3 from these two elementary integer inequalities is:

| n | k=2 | k=3 |
|---|---:|---:|
|8|3|infeasible|
|9|3|3|
|10|4|3|
|11|5|4|
|12|5|5|
|13|6|5|
|14|7|6|
|15|7|7|

Enumerate each nonnegative variable up to n, z>=1; see [etu_sharp_agent12.py](../sims/etu_sharp_agent12.py). Thus 3D/4-4n<=1. To pay the deficit use the terminal vertices' initial gaps and reserves. Initial prices p>=4 integral; call <=6 low, >=7 high. Every high vertex pays at least 1/8, through B>=1/4 if odd, or reserve >=3/8*(1/6+1/7+1/8)>1/8 if even >=8. If all high there are >=8, enough. If there is an internal low-to-high edge it pays E>=1. Otherwise the last low vertex has all its four neighbors earlier, so b>=4, p<=6, B>=1. This covers the full deficit using internal terms.

**K_{r,r} terminals.** For r>=5, greedy alternation gives D=r(2r^2+1)/3 and F=r^3/2, deficit r/4. The following is the price-reserve lemma from Agent14, reproduced to clarify the dependence. Initial prices p>=r and vertex gap (b-p/2)^2. The retained reserve is at least H_r(p)=sum_{j=r+1}^{p-1}3/[8(j+1)]. Let 2k be the largest even p>=r with H_r(p)<1/8 (exists and finite). Since H_r(p)>=3(p-r-1)/(8p) for p>=r+1, k<3(r+1)/4; consequently k<=6r/7 and (r-k)^2>=r/4 except r=5. For r=5,6,7,8 the exact k are 4,4,5,6; for r>=9 use (r-3)^2/16>=r/4. A high price (>2k) pays at least 1/8 from its odd-price gap or even-price reserve. Let v be the last vertex of the induced bipartite order, in part A. If its price is low, b_v>=r gives B_v>=(r-k)^2. The r=5 exception with price 8 gives B_v>=1; either an opposite price <8 gives E>=1, or all five opposite reserves >=H_5(8)=45/448, paying the remaining 1/4. For price <=7 its gap already suffices. If v is high and L opposite vertices have low price, those L edges into v pay >=1, the other opposite vertices each >=1/8, so total >=r/8+7L/8. If L>=r/7 done. Otherwise each vertex of A pays >=1/8: high by its own terms; low with a later high neighbor by an edge inversion, or else all r-L high neighbors precede it, so b>6r/7>=k>=p/2 and B>=1. These charges are disjoint. Total >=r/4.

**Crown and C5(3) terminals.** Both pay directly from F. In the crown on balanced parts of size a with t missing matching edges, if t>=2 the next descending pair deletes endpoints of distinct missing edges, costs (a-1)^2+(a-2)^2 and changes (a,t) to (a-1,t-2); t=1 costs two (a-1)^2 then reaches K_{a-1,a-1}, and t=0 uses the balanced complete bipartite formula. Start a=t=d+1; summation gives 2(d+1)d^2-3D=2k(k-1) for d=2k and 2(k^2-1) for d=2k+1, nonnegative. For C5(3), the exact part-size recurrence in the independently reviewed triangle-free manuscript (Section 3) has 28 dihedral-reduced reachable states and gives worst D=173<180. It uses current part sizes a_i, min over nonempty parts of a_{i-1}+a_{i+1}, and maximizes over legal decrements. These are precisely the triangle-free regular exceptions needed here.

## 6. Conclusion, sharpness and independent diagnostics

Sum (1) over the component deletion forest. Along each terminal vertex the reserve telescopes from its original load to terminal load. Terminal sets are disjoint. The initial B and E terms used for each terminal are on its own vertices and internal edges, disjoint from initial cactus-source credits. Every terminal debit has now been paid. Hence 3D<=4O on the core, and restoring initial zero/one deletions preserves it.

For sharpness, use the even-degree circulants of the original disproof and their bipartite double covers: for even d=2t>=4, let k=d-1 and n=kL with L odd >=3. On Z/n join each vertex to offsets +/-1,...,+/-(t-1), +/-k. The k residue classes modulo k are cycles of length L, and each vertex has exactly one neighbor in each other class. The canonical bipartite double cover is connected (each class is one cycle of length 2L, cross-class quotient complete). It is triangle-free. Peel classes successively by walking their cycles: when j classes remain the removal degrees are j+1, j repeated 2L-2 times, j-1; other classes lose at most one edge per vertex, making every step legal. Thus D=2L sum_{j=1}^k j^2+2k. A competing order groups both copies of each original vertex in increasing order; except O(d) boundary positions the earlier degree is t, giving U=2nt^2+O(d^3). Jensen gives O>=2nt^2. First L->infinity then d->infinity gives D/O->4/3. No finite attainment is asserted.

Independent regression [etu_sharp_agent12.py](../sims/etu_sharp_agent12.py): exact minimum incident-density recursion for fractional loads; exact subset DP for global optimum and worst legal order; every local connected induced core, legal single/pair/triple or degree-two batch. Executed locally on 542 ETU Atlas and seeded graphs plus two explicit 12-vertex triangle-containing graphs (triangle replacement of K4 and line graph of cube with one added ETU edge). In total 544 graphs, 14365 degree-two, 29 singles, 712 pairs, 48 triples, 1974 terminal classifications, all checks PASS. The dense enumeration is the separate complete finite proof dependency above; regression is diagnostic only. This candidate strictly extends the triangle-free and odd-regular results, but does not settle the unrestricted [4/3,25/18] gap. Next target: graphs with shared-edge triangles, especially diamond-free graphs with larger cliques. No new verified original count, pending independent review and scoped novelty.
