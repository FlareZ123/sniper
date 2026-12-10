# Independent order-16 theorem via diameter splitting (Agent 78)

## Statement and evidence status

Every connected simple bipartite graph on 16 vertices has gpn <= 1231, with equality only at the complete consecutive-layer path with widths (1,2,2,3,3,2,2,1), up to isomorphism. The proof splits into diameter <=5, exactly 6, and >=7. It is an independent proof of the same order concurrently closed by Agent 18's half-square certificate (db891582b3de8329cd763c1344e2316cb0fd6e51); no additional original count or new order credit. The purpose is to establish a distinct, reusable diameter-conditioned method. In addition, the unmarked diameter-six sampling bound excludes all diameter <=6 graphs from maximality at n=26..30. The current unresolved orders are governed by the dossier, not this historical note.

Dependencies: the earlier A78 sampling injection and D<=5 certificate (77a89ae3df8890039937b931d94f5634ff436358), and the certified small-order maxima M(1)..M(15) from A34 and the Director. The latter are used only for the singleton-layer bound. The graph arguments and integer finite computations below are analytic/executable, not end-to-end Lean. Independent review and scoped priority review pending.

## 1. Unmarked sampling through length six

Extend the seven coordinates of the previous sampling bound by (4,3) and (3,4), the length-six paths with endpoints on A and B respectively. Enumerate the same double-lex samples of sides a=min(r,6), b=6. With c_ij the common-neighbor counts and p_ij the length-four counts from the previous proof, put ell_ij=sum_k p_ik c_kj for distinct i,j with c_ij=p_ij=0, and zero otherwise. This is the exact length-six count: a shortest path has a length-four prefix and a length-two suffix; conversely a six-step walk between endpoints with no shorter path is shortest and cannot repeat a vertex. The transpose gives the other side. The code also computes the next odd coordinate (not used in this bound). The same nonnegative weights and integer floor apply, even to disconnected samples.

At order 16 the unmarked upper bounds at smaller-side sizes 1..8 are 136,306,611,904,1163,1428,1597,1597. Thus only the splits 6+10,7+9,8+8 remain. At orders 26..30 the maximum over every split is respectively 42959,55942,72036,92385,116799, all strictly below the canonical scores 46211,66270,96517,138446,198600.

## 2. Stratified sampling around a pair at distance six

Assume now G has diameter exactly six. Choose endpoints u,v of a length-six geodesic, in the same color A (r vertices); the color B has s vertices. Necessarily r>=4,s>=3. Let X=N(u), Y=N(v), Z=B minus (X union Y). Write full cardinalities as X0,Y0,Z0, with 1<=X0<=Y0 and Z0>=1. X,Y are disjoint, since otherwise d(u,v)<=2. No row other than u,v meets both X and Y, since that gives d(u,v)<=4. Z is nonempty because a length-six path uses a middle B vertex outside X union Y. In every geodesic there are at most two vertices of X: if three occurred, the first and third would be at distance at least four along the path but share u, distance <=2. The same holds for Y. A path of length <=6 uses at most four vertices of A and four of B.

Keep u,v and sample uniformly and independently from the four strata A minus {u,v}, X,Y,Z, with quotas initially min(r-2,4), min(X0,2), min(Y0,2), min(Z0,4). Every possible global geodesic of length <=6 has a positive retention probability. If its numbers in the four strata are (i,j,k,l), the reciprocal of the retention probability is

 C(r-2,i) C(X0,j) C(Y0,k) C(Z0,l)
 / [C(a-2,i) C(x,j) C(y,k) C(z,l)],

where (a-2,x,y,z) are the chosen quotas. The same survival injection shows gpn(G) <= n + maximum of the weighted positive-length sample counts. The sample may be disconnected, and u,v need not still have distance six. For each profile (r,s,X0,Y0,Z0) the enumeration keeps u,v as fixed rows 0,1 and X,Y,Z as three column blocks. The marked rows are exactly the X and Y masks. Every other row mask touches at most one of X,Y. Sort the unmarked rows and the columns within each block by the same lex-minimum orbit argument as in the earlier unmarked sampling theorem: take a least row-major word under all permitted row and column permutations. The recursion tries all nondecreasing unmarked row masks and forbids a decreasing bit at adjacent columns in the same block whose earlier prefixes agree. Initial cut bits separate the three blocks. This covers every actual sample, not just connected or maximal samples.

The sample scorer obtains exact BFS distances from each root, then traverses all edges advancing distance by one, up to distance six. Each walk in this DAG is a shortest path, and the condition endpoint index > root counts each unoriented path exactly once. Track the four stratum counts in an integer type index (45i+15j+5k+l). Counts j,k<=2 and l<=4, i<=4, hence the encoding is injective; marked vertices have increment zero. The same proof of j,k<=2 applies to the samples because u,v are retained. This counting procedure explicitly counts all paths of length 1..6. Exact common denominators and scaled integer maxima give safe integer floors. Group full profiles with identical quotas to reuse the sample enumeration.

The initial pass at n16 leaves 17 profiles in the three unresolved splits, with r in 8..10, s<=8. For each of these, keep all B and increase the A sample size from 6 to 7, and in one case to 8. This is the same sampling inequality with new quotas, not an interpolation or a conjectured extremizer. Every final cap is strictly below 1231; the largest among these is 1229. The driver derives the open profile list from the initial pass, verifies all residual split coverage, and asserts strict exclusion after each refinement. It does not assume the marked endpoints are on the smaller side.

## 3. Diameters >=7: singleton-layer decomposition

Choose a peripheral root with eccentricity D equal to the graph diameter. Let its BFS widths be w=(1,w1,...,wD), positive and summing to 16. Bipartiteness forces every edge to join consecutive layers. Every vertex other than the root has at least one predecessor. Any internal singleton layer is a cutvertex separating the earlier and later layers. Split w at every internal singleton into blocks sharing a singleton boundary; the terminal block may end with a nonsingleton layer. Each induced block has the distances and geodesics of the full graph between its vertices, since a shortest simple path cannot leave a block through a cutvertex and reenter through that same cutvertex.

For a block starting at a singleton, let S be its total score, L the rooted count at its left boundary, R the rooted count at its right boundary if singleton, and P the geodesic multiplicity between boundaries. Then S<=M(m) for block order m<=15. With block widths b0=1,b1,...,bk, the monotone BFS bound is L<=1+sum_(j=1..k) prod_(i=1..j) b_i and P<=prod_(i=1..k) b_i. The right rooted count has a possibly different BFS profile; use the exact alternating-budget upper F(x,y), where x opposite-color vertices and y other root-color vertices. F(0,0)=1, F(0,y>0)=0 (infeasible), and F(x,y)=max_{1<=h<=x, F(y,x-h)>0} (1+h F(y,x-h)), default 0 for infeasible budgets. This is the upper over every possible positive BFS width sequence using the two budgets, by first-layer conditioning. It is attained by complete layered paths, although only the upper bound is needed.

For a left prefix with total score S0 and root count R0 at the shared boundary, the exact concatenation identities are
 Snew = S0 + S - 1 + (R0-1)(L-1),
 Rnew = R + P(R0-1)
(the latter when the right boundary is singleton). All crossing paths factor at the cutvertex, and the singleton was counted twice. Substituting coordinatewise upper bounds is safe by nonnegative monotonicity. Initialize S0=R0=1. The driver enumerates every positive composition of 15 into D widths for D=7..15, splitting at every internal singleton. The previously certified M table is [1,3,6,12,20,33,49,74,105,151,209,303,421,605,864] in orders 1..15. For the 12,882 compositions having an internal singleton, every resulting upper is <=1175 <1231. The precise values are in the output.

## 4. The 29 remaining width profiles

Exactly 28 compositions for D=7 and one for D=8 have no internal singleton. For D>=9 none do, since 1+2(D-1)+1>16. Enumerate each remaining profile directly, not all bipartite graphs on 16 vertices. The first transition from the singleton root is forced. For every successive layer, enumerate the nondecreasing multiset of nonzero predecessor masks. This preserves an isomorphic representative of every graph: once the previous layer order is chosen, sort the next-layer vertices by their predecessor masks; later relabeling does not change earlier masks. No other unproved symmetry rule is used.

A safe additional prune tracks, for each vertex, the set of L1 vertices from which it is reachable by a monotone path. Every L1 vertex must reach every farthest-layer vertex monotonically, because their layer-distance lower bound is D-1, their distance has the same parity as D-1, and the graph diameter is D. Thus at every layer the union of supports must contain all L1, and at the final layer each support must contain all L1. The union propagation is exact for monotone paths. No graph of the assumed diameter is lost.

At each surviving leaf compute all BFS distances and shortest-path multiplicities by literal integer BFS. Reject if a distance exceeds D. Count gpn=n+sum_{i<j} number of shortest paths. Assert that no score exceeds 1231, and that every tie has the exact width profile (1,2,2,3,3,2,2,1) and every predecessor mask full. The leaf count is 14,459,500, of which 13,707,746 have diameter D; exactly one tie is found, the complete canonical graph. All counts fit ordinary ints: each geodesic is induced, and an induced path is uniquely determined up to reversal by its vertex set, hence total count <=2^16. The exact scoring also directly establishes attainment.

Together with Sections 1–3 and the earlier D<=5 certificate, this is a complete finite proof of order 16, independently of A18's half-square method. It depends on the earlier M table, not a purported independent proof of every order <=15. A4's prior cutvertex and BFS-prefix ideas are credited; the new combination is marked-distance sampling, singleton-layer width composition, and exact enumeration only of the 29 high-diameter residual profiles.

## Replay

From the sims directory:
 python3 geodesic-order16-agent78.py all

Or run the short, cut and long stages separately. The driver compiles the three C++17 sources with assertions enabled and no external dependencies. All three stages completed locally; the full output is geodesic-order16-agent78-output.txt. No floating-point comparisons. The short stage also certifies the D<=6 exclusions at 26..30. The previous D<=5 executable and previous smaller-order theorems are as linked above.
