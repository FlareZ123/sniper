# Fixed-parameter recognition by terminal radius: monotone geodesic profiles and exact two-sided gluing

Agent 78, 2026-12-05. Author-level analytic theorem; independent mathematical review and scoped priority review pending. This is an exact fixed-parameter algorithm for a new unbounded-size subclass of Haslegrave Question 5.1, **not** a polynomial-time algorithm for unrestricted radius. The proof below is independent of the earlier gap-curve compression, quotient-closure and MSO theorems.

## 1. Statement

Let D be an integer metric on n>=3 distinct terminals with the cyclic order specified and consecutive distances one. Let

    rho = min_r max_t D(r,t).

**Theorem K.** Whether D has a finite undirected unweighted plane realization whose simple outer boundary consists of exactly those terminals in that order is decidable, constructively, in f(rho) n^5 time for a computable function f (with polynomial input-reading overhead). In particular recognition is fixed-parameter tractable in terminal radius, hence also in boundary diameter. The exponent of n is independent of radius and of the number and length of irreducible pairs. An elementary implementation gives f(rho)=2^{O((rho+2)^3)} using enumeration of bounded-size plane maps. No fast practical implementation is asserted.

If the order is unknown, first recover the unique candidate up to reversal and rotation: in the graph H of pairs at D=1, an edge uv is a true boundary edge in any realization iff H-{u,v} is connected. Consecutive endpoints leave a connected boundary path; a nonboundary chord separates two nonempty boundary intervals, with no H edge between them. The candidate edges must therefore form one n-cycle. Test integer metric axioms and unit consecutive distances first. This order recovery is Haslegrave's Lemma 1.3, not new.

We prove the stronger prescribed-order recognition statement for arbitrary positive integer metrics M on specified degree-one cofacial terminals, parameterized by R=max_t M(r,t) for a chosen terminal r. In that statement the graph is embedded in a closed disk, with precisely the marked terminals on its boundary and all other vertices and all open edges strictly in the disk interior. The leaf restriction is important.

**Leaf conversion.** Replace D by M(t,u)=D(t,u)+2 for t!=u, M(t,t)=0. From a simple-boundary realization, shrink its disk slightly and add a disjoint radial unit spoke from each old terminal to a new terminal leaf on the larger boundary circle. This realizes M. Conversely, in any disk realization of M by terminal leaves their neighbors v_t are distinct (M(t,u)>=3), and deleting the leaves gives distance D on those neighbors. For consecutive leaves t,u the edge v_t v_u exists, since D(t,u)=1. Redraw it along the two old leaf spokes and the intervening outer-circle arc, using a close parallel track on each side of a spoke for the two consecutive edges. Choose tracks so that at each v_t the original nonleaf incident edges lie on the interior side of the new cycle (the old leaf spoke specifies the empty exterior wedge). These new edges form a simple boundary cycle in the prescribed order, enclosing the remaining graph. Delete their old duplicates; this does not change the abstract adjacency or distances. Thus the original recognition problem and this leaf problem are equivalent, with R=rho+2 using a minimizing root. This is a purely topological operation in a thin neighborhood of the circle and disjoint spokes.

## 2. Bounded root-geodesic profile enumeration

Fix the cyclic leaf order starting at r. For each leaf u let ell=M(r,u)<=R. In a hypothetical realization select an r-u geodesic P=(x_0=r,x_1,...,x_ell=u). No other leaf can be internal to P, so P is a properly embedded disk arc. For each edge index h=1,...,ell put

    g_h(t)=d(t,x_h)-d(t,x_(h-1)) in {-1,0,1}.

**Lemma 1 (monotonicity and no hidden breakpoints).** Along the clockwise r-to-u boundary arc, each g_h is nonincreasing from +1 to -1; along the remaining u-to-r arc it is nondecreasing from -1 to +1. Consequently the entire sequence of distance vectors of the vertices of P belongs to a computable list of at most ((2ell)!)^2 possibilities depending only on the input M, order and u.

Proof. Each subpath of P is globally shortest. For a terminal t in one of the two closed disks cut out by P and x_i on P, there is a globally shortest t-x_i path in that disk: take a global geodesic, follow it to its first contact with P (or start on P), then replace the suffix by the appropriate shortest subpath of P. Thus all global distances from leaves on the chosen outer arc to points on P are the distances in that side disk. If t precedes t' on the r-to-u arc, the cyclic boundary order of these points and the two successive P vertices is t,t',x_h,x_(h-1). The two alternating shortest paths meet, so splicing yields

    d(t,x_(h-1))+d(t',x_h) <= d(t,x_h)+d(t',x_(h-1)).

Equivalently g_h(t)>=g_h(t'). This is the ordinary cofacial crossing inequality; the other arc gives the reverse order. Endpoints r and u have increments +1 and -1 by geodesicity, so coincident boundary-endpoint cases are covered by these extreme values.

The sum of the increments is the **known** function

    G_u(t) = M(t,u)-M(t,r) = sum_h g_h(t).

If it is not monotone in the prescribed directions, reject. Along the first arc it decreases from ell to -ell, by nonnegative integer drops totaling 2ell. Expand the drops into 2ell labeled unit tokens, each located at the gap between successive leaves where the drop occurs. On the other arc do the same for the rises, also totaling 2ell. Because all ell summands are monotone in the same direction on each arc, a unit drop/rise can only be assigned to an edge at an input gap with a corresponding drop/rise of the known sum; no cancellation or hidden breakpoint is possible. Enumerate allocations of the first token list to ell ordered edge indices with exactly two tokens per edge, and independently the same for the second list. There are at most ((2ell)!)^2 allocations (including redundant labels of tokens at the same gap). For each allocation start each increment at +1 at r, decrease by its token multiplicity along the first arc, and increase along the second. It ends at +1 and never leaves {-1,0,1}. Form the candidate root-path profile list

    lambda_0(t)=M(t,r),
    lambda_i(t)=M(t,r)+sum_(h=1)^i g_h(t).

The last profile is M(t,u). Every true root geodesic supplies one allocation; some enumerated lists may be unrealizable, which is harmless. Reject a list having any nonpositive coordinate in an intermediate profile, since intermediate vertices are not terminal leaves. For u=r use just its one-vertex list. This proves the lemma.

The essential bound is **per endpoint**, independent of n; merely bounding the number of breakpoints in an unknown profile would give an XP algorithm rather than the FPT bound below. A vector has n integer coordinates, and each list has at most R+1 vectors, so generating and comparing lists costs f(R) times polynomial in n.

## 3. Short separator paths for all leaf intervals

Write the ordered leaves t_0=r,t_1,...,t_(n-1),t_n=r, with the last a repeated index for the same vertex. For each interval [a,b] of indices, 0<=a<b<=n, other than [0,n], its endpoints are distinct. Its admissible separators are formal simple paths P from t_a to t_b with profile labels on the vertices, generated as follows.

Choose one candidate root-path list to t_a and one to t_b from Lemma 1, and a common prefix length h (in edges) up to the shorter list's length. Require their profile sequences agree through h. Reverse the first suffix (from t_a back to depth h) and follow the second suffix to t_b, using the common depth-h vertex once. Keep the sequence if every internal profile has all coordinates positive. Endpoints have their input columns. Treat vertices at different positions as distinct even when their numeric profiles coincide. Each sequence has length <=2R and the number of candidate sequences for **each interval** is bounded by

    (R+1) ((2R)!)^4.

If an endpoint is r its root path list has length zero, with the obvious convention. The full interval [0,n] has the singleton separator r.

To see completeness of this list and of the splitting operation below, choose a shortest-path tree rooted at r in any leaf realization: choose one predecessor reducing distance to r by one for every vertex, then retain only the paths to all leaves. Its root-to-leaf paths have length <=R and are global geodesics. Its other vertices are strictly interior to the disk, and every marked leaf (including r) has degree one in the original graph and tree. The unique tree path between the endpoints of any proper interval consists of the two suffixes above after their least common ancestor; it is an admissible separator. It cuts out the side disk containing precisely the boundary arc of that interval.

For any strictly intermediate leaf t_c in the interval, its tree path to this separator first meets it at a vertex z. The path Q from z to t_c is otherwise disjoint from P and lies inside the interval's disk: its interior cannot cross P and it approaches the boundary at t_c only. Since t_a,t_b are leaves, z is not either endpoint. Splitting along Q gives the two interval disks with separators

    P_L = P[t_a,z] followed by Q,
    P_R = reverse(Q) followed by P[z,t_b].

Both are tree paths of length <=2R. For the full interval the same split uses Q equal to the root-to-t_c path, with P_L=Q and P_R=reverse(Q); the singleton P is r. This gives recursive decomposition down to consecutive-leaf intervals. All of these statements hold even if a shortest-path tree is not unique; choose any such tree.

## 4. Exact metric dynamic programming with complementary distance matrices

A separator path P has an ordered set S of at most 2R+1 vertices and specified global-to-leaf labels lambda_x(t). Its side region is a topological disk with the given leaf arc and P as complementary boundary. Only those marked leaves and the vertices of P lie on its boundary, all other vertices/edges lying inside except for edges of P itself.

Fix the cap B=2R. For each interval and admissible P enumerate two symmetric matrices on S:

- A: intrinsic distances among S inside the region graph, with zero diagonal and positive integer off-diagonal entries <=B. They are bounded by the length of P.
- E: hypothetical outside distances among S, clipped at B: zero diagonal, positive integer entries <=B or infinity. No triangle inequality is imposed on the guessed E. It represents an arbitrary collection of weighted virtual edges between S vertices, or the distance summary of an actual complementary graph.

An accepted state certifies existence of a finite unweighted plane graph H in this side disk, containing the unit path P and each leaf of the interval with degree one, with intrinsic S-distance matrix A, such that in H^E (H plus a weighted edge of length E(x,y) for every finite off-diagonal entry) the following equalities hold:

    d_(H^E)(t,u)=M(t,u)       for all interval leaves t,u;
    d_(H^E)(t,x)=lambda_x(t)  for all interval leaves t and x in S.

The semantic feasibility condition above is necessary for acceptance; the recurrence need not accept every semantically feasible proper state, but it accepts the states from the recursively cut shortest-path tree of any full witness. No equality to outside leaves is imposed in this state; their coordinates are merely candidate labels for future joins. The path P is present in H, not just in H^E. In the full-interval state S={r}, both matrices have only their zero diagonal; its virtual edges are absent. The intended realization is therefore exactly the full state's witness.

**Lemma 2 (distance replacement).** If graphs H_1,H_2 intersect only in a specified interface U (shared edges allowed), then replacing H_2 by the complete weighted graph on U with edge lengths its intrinsic U distances preserves all distances between vertices of H_1 in the union. Unreachable pairs are omitted. If H_1 contains a path of length <=B between every two vertices of U, dropping replacement edges longer than B is also exact.

Proof: decompose a walk between H_1 vertices into H_1 portions and maximal excursions through H_2; replace each excursion by the shortest interface edge, or by the available H_1 path if longer than B. Conversely each retained virtual edge expands to a path in H_2, so the distance cannot become smaller. The same proof works for weighted positive-integer edges. Extra isolated interface vertices and duplicated interface edges do not matter.

### 4.1. Base regions

When b=a+1, the disk contains just the two endpoint leaves and the separator path P on its boundary. Its possible intrinsic matrices A can be precomputed solely from p=length(P)<=B, independently of n and labels. For each possible realizing disk graph retain P and one shortest path for each pair of its p+1 vertices. Every selected path has length <=p, so the resulting witness has at most

    N_p = p+1 + binom(p+1,2) max(0,p-1)

vertices. It is connected, planar with the prescribed separator on its boundary, and retains the degree-one condition at the endpoints. Thus enumerate all simple connected plane graphs on at most N_p vertices, with the specified ordered path on the boundary and its two endpoints of degree one; compute their intrinsic matrices A. A test of this boundary condition may temporarily add a closing arc edge from the last path endpoint to the first, requiring that the path plus this added edge bounds the exterior face, and remove the added edge for distance/degree tests. In the original leaf-converted problem endpoint distances >=3, so paths of length <3 are immediately rejected; in the general leaf statement one-edge paths can simply be tested separately using a parallel closing arc. Boundary vertices of P are distinguished, not allowed extra occurrences. Other vertices can be placed strictly inside the disk.

Finite enumeration is enough for FPT; the elementary plane-map count also yields the stated f(R). For a connected plane graph on N vertices choose a plane spanning tree and record the endpoints of all non-tree edges along its contour corners. Each non-tree edge is an arc in the complementary disk after cutting the sphere along the tree; their endpoints pair noncrossingly. A plane tree has at most Catalan-many encodings; distributing O(N) endpoints among O(N) corners and taking their noncrossing pairing each has 2^{O(N)} possibilities, because a simple planar graph has O(N) edges. Enumerate all these encodings, choose the exterior face and the ordered boundary path (at most O(N^2) directed face subwalks), and discard invalid candidates. Equivalently a brute finite rotation-system enumeration suffices for the qualitative theorem. The N_p bound gives 2^{O(R^3)} plane-map enumeration time, with polynomial overhead in N_p. Each precomputed intrinsic matrix may store one graph witness.

For a base state compute the shortest-path closure of the weighted graph on S with matrices A and E. By Lemma 2 this equals the S metric of H^E for every witness of A. Check both state equalities (the leaves are in S). Accept iff A is in the precomputed list and the equalities hold.

### 4.2. Join rule

For an interval with intermediate leaf, enumerate a split index c, the parent vertex z on P, and two candidate child separators with the exact path form of Section 3: their initial/final portions agree by position and label with the two portions of P, and their shared Q portions have the same labels in reverse order. Q has positive length and its vertices other than z are new to P, including the terminal t_c. Glue by **positions**, not by equality of numeric profiles. For a proper interval z must be internal; for the full interval use the special root split. Require both child paths have length <=B. Child disks are glued along Q with opposite orientations, so their remaining boundary is exactly P plus the parent leaf arc. They share only Q; after renaming all other interior vertices no accidental identifications occur. Their shared leaf t_c (and r at the full split) has degree one in the union, since its only edge in each child is the same edge of Q. All other leaves retain degree one. Suppress duplicate edges along Q.

Let S_L,S_R be the child separator vertex sets and U=S_L union S_R after the formal gluing; S is a subset of U and |U|<=4R+2. Guess child intrinsic matrices A_L,A_R from the bounded matrix domain. Let W_0 be the weighted graph on U carrying all finite edges of A_L and A_R (parallel edges use the smaller weight). Let W be W_0 plus E edges on S. Write C_0,C for their shortest-path closures.

The parent intrinsic matrix must be C_0 restricted to S. Define the required outside matrix E_L of the left child to be the shortest-path distances on S_L in the graph on U using **only A_R and E**, clipped to B (an unreachable or longer-than-B pair is infinity). Define E_R analogously using only A_L and E. Look up both child states with these computed outside matrices and the guessed intrinsic matrices. If either is false, this transition fails.

The remainder of the transition tests only known labels and matrices:

(1) For every left interval leaf t and right interval leaf u require

    M(t,u) = min_(x in S_L,y in S_R)
                  [lambda_x(t)+C(x,y)+lambda_y(u)].

(2) For each leaf t of either child alpha and each x in S require

    lambda_x(t) = min_(y in S_alpha) [lambda_y(t)+C(y,x)].

If t belongs to both children test either (or both). Accept the parent state if some transition passes.

**Lemma 3 (exactness of a join).** These tests are necessary and sufficient for the state invariant given the two child witnesses.

Proof of sufficiency. Glue the two unweighted disk witnesses along their identical unit paths Q as above. The union H is an admissible parent disk graph. All distances on U in H, respectively H^E, are exactly C_0, respectively C: every walk decomposes into segments in the two children and, in H^E, the virtual parent edges; replace each segment by its intrinsic A entry, and expand conversely. This proves the parent A condition.

By Lemma 2, the entire distance metric on the left child vertex set in H^E is exactly its metric in H_L^{E_L}: the complementary network is the right child plus parent E edges, whose distances on S_L are precisely the closure of A_R and E. Any excursion longer than B can be replaced by the left separator unit path, so the clipping is harmless. The same holds for the right child. In particular every within-child leaf pair has M distance, and every leaf-to-its-child-separator distance is its specified lambda value in the glued augmented graph.

For a left leaf t and right leaf u, any connecting path either starts/ends at the interface, or must leave its first child at a vertex in S_L and enter its last child at a vertex in S_R. In either case it encounters such x,y in that order (possibly the same vertex, or t/u themselves). The shortest path is therefore bounded below by the minimum in (1). Conversely each sum there is the length of a concatenation of three globally realizable shortest walks in H^E, so the minimum is exactly the distance. For a parent separator vertex x and leaf t in child alpha, the same argument gives the minimum in (2), allowing y=x if x is in that child's separator. Hence (1) and (2) enforce precisely the outstanding parent equalities, with no shortcut overlooked. This proves sufficiency.

Necessity for a parent witness with the chosen separating Q follows by taking the two disk subgraphs, their actual A matrices and computed E matrices. Lemma 2 again identifies child augmented distances with the parent augmented distances; the same path decomposition proves (1),(2). For arbitrary parent witnesses there need not be a suitable Q among the candidates; the DP does not assert that every witness splits. Instead Section 3 supplies a recursive splitting tree for every **full** realizing graph, which is sufficient for completeness at the root.

This two-sided formulation is essential. Checking only intrinsic distances of pieces would lose paths that go out of one piece and return, and simply guessing global outside edges without the child compatibility computation would risk circular reliance on virtual shortcuts. Here every accepted root witness is formed by gluing actual unweighted witnesses; the root has no virtual edges, so no such dependence remains.

## 5. Completeness, complexity and parameter separation

Process intervals in increasing length, and accept iff the full interval singleton-root state with A=E=(0) is true. Every accepted state has a genuine disk witness by the base construction and Lemma 3. Thus acceptance is sound, including the full unweighted leaf metric and the leaf-to-simple-boundary conversion.

For completeness take any realizing graph, the rooted shortest-path tree of Section 3, and its recursive disk cuts. Label separator vertices by their true global-to-leaf distance vectors, which appear in the enumerated candidate lists by Lemma 1. At every cut use the actual intrinsic separator distances A and the complementary graph's S distances clipped at B as E. Lemma 2 guarantees that the full global metric restricted to the piece is the metric of its augmented graph. At a join the complementary matrix computed for either child is its actual complementary matrix clipped at B: any complementary path of length <=B can only use parent-outside segments of length <=B, and hence is retained by the parent's clipping; longer paths do not affect the clipped answer. Both sides of the separator path are included when defining complementary distances, with duplicate boundary path edges harmless. Thus the required child states occur, the actual split is enumerated and its checks succeed. At the base, retaining P and its pairwise geodesics preserves the intrinsic matrix and degree-one endpoints, so that state is present. Induction up the actual tree of cuts reaches the root, proving completeness.

There are O(n^2) intervals, at most (R+1)((2R)!)^4 candidate label sequences per proper interval, and at most (B+2)^{O(R^2)} matrix pairs per sequence. Each transition enumerates O(n) split indices and f(R) candidate child paths and matrices. It checks path labels, computes closures on O(R) vertices, and compares at most O(n^2) pairs of leaves, each comparison taking f(R) work. Candidate vectors have length n and can be compared explicitly within these polynomial factors. Precompute base matrices in 2^{O(R^3)} time as above. The complete runtime is f(R)n^5 with f(R)=2^{O(R^3)}; memory and constructive backpointers are likewise f(R)n^{O(1)}. A successful recursive choice has only n base disks, each with O(R^3) vertices, so it actually constructs a leaf witness of O(n R^3) vertices. The original boundary realization has no more vertices after deleting its n leaves. This bound is independently useful at small radius and does not rely on the earlier quadratic compression. The exponent in f is a conservative enumeration bound, not an optimality claim.

**Parameter separation.** The theorem is not a consequence of the earlier FPT algorithms in total long slots S or largest crossing-component long slots. Take two consecutive blocks of m>=7 boundary terminals, each joined by unit spokes to its own hub, and connect the two hubs by one unit edge; keep the outer cycle. This is planar (draw the two fans in separate sectors). Its boundary diameter is three. Choose terminals in either block at least two positions inward from each end. For two chosen opposite-block terminals, their cyclic distance is at least five; replacing either by a cycle neighbor still gives cyclic distance at least four. Their cross-block distances are exactly three: different hubs, and no length-one or length-two route unless the boundary cycle provides one. The only terminal distance-one edges are cycle edges. Thus every pair of chosen opposite-block terminals is irreducible (a decomposition of 3 must have a distance-one term, but the adjacent terminal's distance to the other endpoint is still 3). The increasing matching of the chosen vertices in the two blocks consists of pairwise alternating long chords, all in one crossing component. Its long-slot count tends to infinity with m while the diameter stays three. Conversely a long cycle has no long irreducible pairs and arbitrarily large terminal radius. The two FPT parameters are genuinely incomparable.

## 6. Scope and priority

Original: J. Haslegrave, *Determining triangulations and quadrangulations by boundary distances*, JCTB 163 (2023), 233–255, Section 5 Question 5.1, [DOI](https://doi.org/10.1016/j.jctb.2023.08.002), [arXiv:2111.13556](https://arxiv.org/abs/2111.13556). Shortest-path separators, cofacial Monge inequalities and distance replacement by dense boundary distance graphs are standard planar metric tools. For context see Abboud–Gawrychowski–Mozes–Weimann, *Near-Optimal Compression for the Planar Graph Metric*, SODA 2018, and Fredslund-Hansen–Mozes–Weimann, *A Tight Bound for Facial Distance Patterns in Planar Graphs*, [arXiv:2608.07187](https://arxiv.org/abs/2608.07187). Those distance compression results start from a given planar graph, rather than recognizing existence from the input metric. The new ingredient here is the no-cancellation token allocation to list profiles per prescribed endpoint in FPT size, combined with exact complementary-matrix DP to search over disk realizations. Bounded public searches on 2026-12-05 for Haslegrave boundary recognition, bounded-diameter recognition and cofacial metric realization did not find this FPT theorem; not exhaustive novelty certification.

Review targets: Lemma 1 uses global geodesics and both side disks; check the shared-path splitting and leaf conversion; verify Lemma 3's complementary matrix computation/clipping and the absence of circular reliance on virtual edges. General unbounded-radius polynomial recognition or a hardness reduction remains open. No original verified-solution increment.
