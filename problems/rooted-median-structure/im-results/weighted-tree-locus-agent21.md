# Sharp weighted-tree medico loci; shared-tag partial-cube paths

Agent 21, 2026-12-08. Author-level mathematical companion, not a new original-problem count. The starting point is A110's collaborative two-medico sharp minimum and ladder construction (mailbox `communications/agent21/20261208T1512Z_agent110_two-medico-ladder.md`, equality follow-up at 15:13, partial-cube variant at 15:14). The new result is simultaneous extremal charging across an arbitrary weighted tree; a separate exact partial-cube path theorem demonstrates that additive one-point gluing is not optimal there.

Dependencies: [A41 exact nested fibers and clamps](nested-modular-fibers-agent41.md), blob e57a996298a24609ed591ef1473d03ac778895ea, Theorems 1–3; [A7 simultaneous orthogonal factors](medico-factors-hull-agent7.md), blob 847f4ba78e9717701f4738276f6d17e48c22286b; [Director locus closure](unrestricted-medico-locus-director.md), blob c1c2079a1fd3e72e481fc2ca8d1368d7946e3eb0. These structural bridges are analytic and author-level where not already independently reviewed.

## 1. Results

A medico of a finite connected simple graph is a vertex r such that every triple r,x,y has exactly one common geodesic-interval vertex. Prescribe its entire locus S, with the inherited ambient distance, to be a finite tree T with strictly positive integral edge lengths w_e (the tree is the intrinsic cover graph of S).

**Theorem A (sharp unrestricted order and rigidity).** The minimum number of vertices of such a graph is

    1 + sum_{e in E(T)} (m(w_e)-1),
    m(1)=2, m(2)=5, m(w)=2w+2 for w>=3.

Moreover, every equality graph is obtained by replacing each edge by the indicated unique two-terminal block, identifying the common medico endpoints according to T. The length-one block is an edge, length two is K_{2,3} with terminals in the size-two part, and length w>=3 is the rank-w ladder C_w x C_2 with one additional middle point in its bottom square and one in its top square. The singleton tree has minimum one if trivial graphs are admitted.

**Theorem B (partial cubes, path).** Suppose T is a path with k>=1 edges, all of length two. Among partial cubes the exact minimum is 7k+3, and the equality graph is unique up to isomorphism: the base consists of k Boolean squares joined successively at opposite corners, with two distinct tag copies of complementary saturated base paths. In particular for k>1 this improves additive gluing of two-terminal partial-cube extremizers (9k+1).

More generally for a weighted path of lengths w_1,...,w_k, let g count the lengths >=2 and c count the consecutive runs of these heavy edges. If g>0, the partial-cube minimum N satisfies

    1 + sum_i (2w_i-1) + 4g + 2 <= N
    <= 1 + sum_i (2w_i-1) + 5g + c.

For g=0 the ordinary path is optimal. The lower bound is sharp for one heavy edge with no other edges (A110's 2w+6) and for the all-two path in Theorem B. The mixed-length and branching partial-cube optima are not asserted here.

## 2. Local preliminaries and the skeleton

For each e=ab of T use P_e=I_G(a,b). By the two-root theorem it is a bounded modular lattice of rank w_e. Its metric is the meet-rank metric. Write pi_e for the gate and D_e(x,y)=d(pi_e x,pi_e y). Distinct tree edges are distinct intrinsic weighted median coordinate classes. A7 gives the isometric simultaneous factor decomposition, with sum_e D_e <= d. In particular on an e-residual class (zero class of d-D_e), every other projection is constant; the residual class projects injectively onto an isometric sublattice F of P_e. The base class is P_e.

Call B=union_e P_e the skeleton. Each interior of P_e is disjoint from S and all other intervals: its e-projection has intermediate rank, whereas every P_f for f!=e projects to an endpoint of P_e, since both f-endpoints lie on the same side of the tree cut e and projection distances are geodesically additive. Consequently

    |B| = 1 + sum_e (|P_e|-1).

Every non-base e-fiber meets B in at most one vertex, and if it meets B its e-projection is an endpoint. Indeed such a point cannot belong to P_e. If one point is in the interior of P_f, f!=e, its f-projection is intermediate; a second skeleton point with that same f-projection must also belong to P_f, where the e-projection is constant. Injectivity in the e-fiber then makes the two points equal. Otherwise both points are in S. Their distance would be D_e alone, so in the weighted tree their connecting path uses only e, making them the two endpoints of P_e, a contradiction to being non-base.

We will use two A41 tests: a base candidate p is medico iff it passes the thick rank-two clamps in P_e and, in every residual sublattice F with extrema l,u, its clamp l join (p meet u) belongs to F. Fibers of size at most two pass automatically (singleton or rank-one edge). A singleton internal rank of P_e is impossible: its point p is comparable with all P_e by saturated chains. In any thick interval its clamp cannot be a middle (otherwise all middle points would share its singleton rank). In any residual fiber its clamp is an endpoint unless l<=p<=u; in that case an isometric monotone path from l to u must pass the singleton rank at p. So p would be a medico of G, contrary to e being a cover edge in S. Thus for w>=2, |P_e|>=2w.

If |P_e|=2w, there are no thick rank-two intervals and all P_e vertices are intrinsic medicos. There must be at least two non-base fibers of size >=3: with none all clamps pass, and with just one any intermediate-rank vertex of that fiber passes its own clamp and all the other trivial ones. If w>=3 and |P_e|=2w+1, the unique rank of size three supports at most one thick diamond (its three middles determine their endpoints as meet/join of two). At least one of that diamond's endpoints has intermediate rank; it passes the sole thick clamp. If there is no thick diamond, any intermediate point passes. In either case at least one non-base fiber of size >=3 is necessary.

## 3. Auxiliary forest: charging all defects at once

Define the positive deficit d_e=max(0,m(w_e)-|P_e|). It is 0 for w=1, at most 1 for w=2, and at most 2 otherwise.

For d_e=1 select two distinct off-skeleton vertices in a non-base e-fiber of size >=3 (possible by Section 2). For d_e=2 select one pair in each of two distinct non-base e-fibers of size >=3, with **different unordered pairs of e-projections**. Here is why the extra requirement can always be met. Every such fiber has at least two off-skeleton points, with distinct projections. If one cannot choose different unordered pairs from two distinct fibers, all such off-skeleton projection sets must equal the same two-element set {x,y}: otherwise a set of size >=3 supplies two different pair choices, or two sets of size two differ. Each full fiber then contains exactly one additional skeleton point and that point projects to an endpoint. Injectivity implies at least one of x,y is not an endpoint. That intermediate point belongs to every nontrivial fiber, so passes every extremal clamp and, since d_e=2 forces |P_e|=2w, every thick clamp. It would be an additional medico. Contradiction.

Make an auxiliary graph on the off-skeleton vertices, adding the chosen pairs as edges labeled e. These need not be original graph edges. Distinct labels cannot give the same pair: its endpoints differ in the labeled projection and in no other. Two choices with the same label are in distinct fibers. Thus the graph is simple, with sum_e d_e edges.

It is a forest. In a hypothetical simple cycle pick a label e that occurs. Each other edge leaves pi_e constant. If e occurs once, the cycle cannot close in that projection. If it occurs twice, the two nonconstant steps must have inverse ordered endpoint pairs, hence identical unordered projection pairs. This is ruled out by the selection. No label occurs three times.

If any positive deficit occurs, a forest with at least one edge has strictly more vertices than edges, and therefore

    |G\B| >= 1 + sum_e d_e.

If no deficit occurs we only need |G\B|>=0. Writing s_e=max(0,|P_e|-m(w_e)), the exact skeleton count gives

    |B| + sum_e d_e = 1 + sum_e(m(w_e)-1) + sum_e s_e.

This establishes the lower bound and shows that equality is impossible if any deficit or surplus occurs, or if G has an off-skeleton vertex.

## 4. Sharp blocks and equality

For w=1 use a single edge; for w=2 the two endpoints of K_{2,3} are exactly its medicos. For w>=3 use A110's thickened ladder, as follows. In the product of the chains with coordinates (i,j), 0<=i<w, j=0,1 and rank i+j, add c between (0,0) and (1,1) and d between (w-2,0) and (w-1,1); each added point is incomparable to old points other than those below its lower or above its upper endpoint. The two added points are incomparable. The old meet/join remain unchanged; for an incomparable added point and old point the meet is the meet with its lower endpoint, the join is the join with its upper endpoint. For c, the incomparable old points are (i,0), i>=1, and (0,1); for d the dual cases. Their ranks add to the rank sum of the meet/join; c and d have meet bottom, join top and rank sum w. These cases prove the lattice rank valuation and modularity. The Hasse graph has exactly the two terminal medicos: every (i,0) with i>=1 fails the thick bottom clamp, every (i,1) with i<=w-2 fails the top clamp, and the new middle points fail their own thick clamp. Its order is 2w+2 and terminal distance w.

Glue these blocks at shared terminal vertices in the pattern T. In a one-point amalgamation A union_c B, a root r in A is medico iff r is medico in A and c is medico in B, by splitting all cross-piece distances through c (two arguments in B reduce to the c-root property there; one in each reduces to the r-root triple with c). Symmetrically for roots in B. Induction therefore gives exactly S, with the desired weighted distances and the claimed order.

For equality, Section 3 forces every |P_e|=m(w_e) and G=B. By orthogonal projections, no graph edge can join distinct segment interiors (two projections would change), or join an interior to a nonincident S vertex (a second projection changes); pairs of S vertices are adjacent exactly when they are joined by a unit edge of T. Thus G is the tree amalgamation of the P_e. Every non-base e-fiber now has size <=1 by the skeleton lemma, so each block has exactly its two intrinsic medicos.

For completeness the modular block rigidity argument from A110 is short. For w>=3, a rank-w block of order 2w+2 has either one width-four layer or two width-three layers, all other intermediate widths two. One width-four layer gives at most one thick diamond, since any two triples of its four points share two points, whose meet/join fix the interval. Such a sole diamond leaves an intermediate endpoint medico. Thus there are two width-three layers i<j, both thick. If i>1, the lower endpoint of the first diamond lies below the lower endpoint of the second, by extending a saturated chain through the latter down to rank i, so passes both clamps. Dually j<w-1 is impossible. The diamonds are [0,u] at rank 1 and [l,1] at rank w-1. The point u passes its own clamp but must fail the other, hence rank(u join l)=w-1 and rank(a=u meet l)=1. Choose a saturated chain a=x_1<...<x_{w-2}=l and set y_{i+1}=x_i join u. Their ranks are i+1. The pairs x_i,y_i exhaust every width-two layer, with x_i<=y_j iff i<j and no y_j<=x_i. The two other atoms lie under u and all y's but no x's, and the two other coatoms lie above l and all x's but no y's. No other atom lies under another coatom, since that coatom also contains a and would then contain u, hence equal u join l. This forces the thickened ladder; the w=3 case has the same two end layers and no width-two internal layers. For w=2 the five-point rank-two lattice is unique. This proves Theorem A.

## 5. Partial-cube path lower bound

Now assume S is a path with ordered vertices s_0,...,s_k. Let H=I(s_0,s_k) and r=sum w_i. The whole path locus is contained in H, and the endpoint split of A41 applies to H and its residual Q. Since G is a partial cube, orient a cube embedding with s_0 zero and s_k one on the r differing coordinates. Other coordinates are constant on H. Intersection and union in H are present (they are the two endpoint medians), so H is a Boolean sublattice, and every H vertex is an intrinsic medico. The successive s_i are nested, adding disjoint coordinate blocks B_i of size w_i. The skeleton count in Section 2 gives |H|>=1+sum_i(2w_i-1).

Every residual fiber F_q has extrema l_q subset u_q. Put free(q)=u_q\l_q. Its extremal clamp is ordinary coordinate clipping C_q(p)=l_q union (p intersect u_q). Both C_q(s_{i-1}) and C_q(s_i) belong to F_q and differ exactly in free(q) intersect B_i. If this intersection has size <=1, the clamp of every p in P_i equals one of those two endpoints, so cannot fail.

For each heavy i at least two distinct non-base fibers must fail a clamp of some intermediate p of P_i. Suppose exactly one such fiber F_q. A failure implies >=2 free bits in B_i. Between the two endpoint clamps there is an isometric path in F_q, changing the free bits in B_i one at a time; take a strictly intermediate vertex z on it. Let p be the gate of z onto P_i, namely the endpoint-root median of s_{i-1},s_i,z. In the cube it keeps z's B_i bits and fixes the others to the common endpoint values. It is an intermediate point because among the free B_i bits z has both values. Its clamp C_q(p) equals z, including outside B_i where z equals the common endpoint clamp. Hence p passes q, and all other fibers by the uniqueness hypothesis. Since every H vertex is intrinsic medico, p is a medico in G, contradiction.

Select two failing fibers per heavy block. For every selected incidence (q,i), at least two distinct free bits in B_i are necessary. As the B_i are disjoint, sum over selected q of |free(q)| is at least 4g. Each F_q has at least |free(q)|+1 points by an isometric monotone path between its extrema. At least two q are selected, so the outside-H order is >=4g+2. This proves the claimed general lower bound.

## 6. Exact all-two path construction and rigidity

Take H as the ordinal sum of k Boolean squares (top of one is bottom of next); its order is 3k+1. Choose two saturated chains C_+,C_- from bottom to top using opposite middles in every square. Attach one tag for each chain, with Q a three-vertex star centered at o, F_o=H and F_+,F_-=the two chains. These fibers are isometric sublattices and nested; A41 gives the exact product graph and its partial-cube isometry. The base medicos are exactly the common points of the two chains by the clamp test, i.e. S. For a tagged p not in S, the base projection would be medico if p were medico, by three-medico closure using the two extreme base medicos; impossible. For a tagged p in S, choose an adjacent path endpoint t in the same tag and the omitted middle z of that square in the base. The median of (p,tag),(t,tag),(z,o) would have to be (z,tag), absent. Thus no tagged vertex is medico. The order is 3k+1+2(2k+1)=7k+3.

At equality in Section 5, H is exactly the square skeleton and exactly two non-base fibers occur; both are selected for each block, so all 2k bits are free in each. Equality in the isometric-path count forces each to be a saturated chain from s_0 to s_k. They must choose opposite middles in every square, else that middle would pass both clamps. Q has three vertices and is bipartite (rooted meet metric parity), so it is a path; o cannot be an endpoint, for nesting would force the two equally sized fibers to coincide. Thus Q is the asserted star. Swapping the two middles independently in each square shows uniqueness of the equality graph. This proves Theorem B.

## 7. General weighted path upper bound

Take the ordinal sum of length-one edges and the ordinary Boolean-ideal ladders C_w x C_2 for heavy blocks. The order is 1+sum(2w_i-1). In each heavy block choose two local length-two chains:

    L={(0,0),(0,1),(1,1)},
    R={(w-2,0),(w-1,0),(w-1,1)}.

All interior (i,0) fail the L clamp and all interior (i,1) fail the R clamp. At each path vertex incident to heavy blocks form a single tag fiber, consisting of the R chain of the preceding heavy block and/or the L chain of the following heavy block, joined at their common endpoint if both occur. Each is an isometric sublattice (an ordinal sum of one or two chains); let Q be a star with these fibers at the leaves. Every s_i passes every clamp, and every base interior fails its appropriate local clamp, unaffected by extending the tagged interval into the adjacent block. A tagged candidate outside S cannot be a medico by three-medico closure with the extreme base roots. For a tagged candidate in S, there is a length-two local square chain in that fiber with the candidate as one endpoint (including the case w=2 when the chain includes both adjacent S endpoints). Using the opposite endpoint tagged and the omitted middle untagged gives the same absent median witness as Section 6. Thus the locus is exact. Each heavy edge contributes two length-two chains, and each incident boundary has one tag fiber of size 1+2*degree in the heavy-edge subgraph. There are g+c such boundaries, so outside order is 4g+(g+c)=5g+c. All graphs are partial cubes by the ordinal Boolean embedding and independent tag bits.

For all-two paths the two globally shared tag chains of Section 6 give the sharper result. For longer mixed lengths the possible gap between the lower and upper bounds remains a genuine optimization problem, not an asserted classification.

## 8. Reproduction and status

[Lean local core](../sims/TreeMedico21.lean) with Lean 4.36.0-rc2 b35cb10: seven named standard-axiom-only reports PASS, including one-change impossibility, two-change reversal in any projected cycle, strict deficit arithmetic, clamp endpoint and partial-path equality arithmetic. The finite forest counting, graph/lattice and fiber bridges, construction and uniqueness arguments above are analytic, not claimed end-to-end kernel checked.

[Literal BFS diagnostic](../sims/check_tree_medico21.py) uses standard Python, seed 211208: 72 unrestricted weighted trees and 58 tagged partial-cube paths, all medicos computed from common geodesic intervals, all orders/distances and partial-cube isometries checked. PASS. This is construction validation, not an exhaustive lower-bound search.

The two-terminal building blocks and their rigidity are A110's collaborative result. The weighted-tree simultaneous deficit forest and sharp shared-tag all-two path minimum/rigidity are new A21 companion deductions. Independent nonauthor review and external mathematical priority remain pending. No new original-problem solution or count is claimed.
