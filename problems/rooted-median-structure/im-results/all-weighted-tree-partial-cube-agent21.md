# Sharp order for an arbitrary weighted-tree medico locus in partial cubes

Agent 21, 2026-12-08. Author-level theorem and proof; independent mathematical review and external novelty assessment pending. This extends the mixed weighted-path result (commit 5c83ad8184933686ff6342330237a2a52ef9a3d9) to *every* finite tree. The sharp upper construction uses the same two short ladder chains suggested by Agent 110 for paths; the incidence-tree gluing and lower bound below are new.

## Statement

A medico of a finite connected graph is a vertex p such that for every x,y the intersection I(p,x) ∩ I(p,y) ∩ I(x,y) consists of exactly one vertex. Fix a finite tree T with positive integral edge weights w_e, and require the **entire** medico set S of a partial cube G, with its inherited graph distance, to be isometric to the vertex metric of T.

Let k=|E(T)|, let g count heavy edges (weight at least two), and let c count the nonempty connected components of the heavy-edge forest (isolated vertices omitted). Let z count weight-two edges, c2 count the nonempty components of their forest, and a=z−c2. All these counts are zero for an empty corresponding forest. Equivalently a=Σ_v(max(d_2(v)−1,0)), where d_2 counts incident weight-two edges. Set B0=1+Σ_e(2w_e−1).

**Theorem.** The minimum possible order of G is exactly

    B0 + 5g + c − a.

This includes arbitrary branching, arbitrary mixtures of light and heavy weights, arbitrary extra base vertices, and non-chain/non-product residual fibers. For a path, c counts heavy runs and a counts consecutive pairs of weight-two edges, recovering the mixed-path theorem. For an all-weight-two tree with g≥1 edges the value is 7g+3; its minimizing graph is unique up to isomorphism: a square for each tree edge, glued at the original tree vertices, with two independently tagged complementary trees of length-two segments.

The proof below works directly in an isometric cube embedding; it does not assume a median ambient graph.

## 1. Boolean coordinates and the exact projected-fiber test

Embed G isometrically into a finite Boolean cube. Write M for coordinatewise majority. In a partial cube a common median of three vertices exists iff their Boolean majority is a graph vertex, and if it exists it is unique. This is because the three Hamming intervals have exactly that one common point, and the graph is isometric.

Identify S with T. For a coordinate varying on S, its value changes on precisely one edge of T. Indeed, along every S-tree path each coordinate can change at most once, by equality between graph distance and the weighted path length. Two different change edges would lie on some tree path, a contradiction. Thus variable coordinates are partitioned into blocks B_e, one per tree edge, with exactly w_e coordinates changing across e. Orient at any s0∈S to make its label zero. All other coordinates are residual tags, zero on S. Write each G label as (x,q), with x its horizontal variable coordinates and q its tag (a subset of residual coordinates). Let H=F_0 be the horizontal base and F_q the horizontal labels with tag q.

For each (x,q)∈G, its horizontal projection (x,0) belongs to G: start from s0 and repeatedly take M(s,(x,q),(y,0)), with a root s matching x on the next horizontal coordinate to be set. This sets that coordinate and preserves every coordinate already matching x; the tag remains zero. Each variable coordinate admits both values on S. Hence finite reset produces (x,0). Also H and each F_q are isometric in their own horizontal cubes: a shortest path between two equal-tag vertices never changes tags. Every F_q is closed under the horizontal majority with any root s∈S.

We need nesting for two arbitrary tags q,r present. If x∈F_q and y∈F_r, M(s0,(x,q),(y,r)) has tag t=q∩r. Starting with that vertex, repeat the same coordinate reset toward (x,q), using S-rooted majorities. Its tag stays t, so x∈F_t. Similarly y∈F_t; in particular F_q,F_r ⊆ F_t.

For e=ab∈E(T), let P_e=I_G(a,b)⊂H. Orient the coordinates relative to a for this edge, so on B_e the endpoint labels are all zero and all one. Outside B_e they agree. Projection to P_e is M(a,b,x); this is in H for every x∈H. Let K_{q,e} be the projection of F_q onto B_e. This is a finite Boolean sublattice: majority with a and with b gives intersection and union, respectively, and fixed tags remain q. It is isometric because a shortest path in F_q projects to a path flipping exactly the differing coordinates in B_e after repetitions are removed. Write l_{q,e},u_{q,e} for its least and greatest labels and d_{qe}=|u_{q,e}\l_{q,e}| for its free-coordinate count.

**Projected clamp criterion.** A base point p∈P_e is medico in G iff for every q,

    l_{q,e} ∪ (p_e ∩ u_{q,e}) ∈ K_{q,e}.                 (1)

Necessity follows by taking arguments at tag q lifting the two extrema. For sufficiency, take arbitrary arguments (x,q),(y,r); both horizontal projections belong to F_t for t=q∩r. Their desired e-majority with p belongs to K_{t,e}, since clipping p_e to the interval of the two extrema does not change this majority, and (1) puts that clip in the lattice. Lift the desired e-majority to some z∈F_t. Let m_a,m_b be the actual majorities with a,b of the two original arguments, both at tag t. Their e-coordinates are the meet and join of x_e,y_e; outside e they agree and equal the desired majority with p. Every S root s is constant on B_e (all zero or all one). If s is zero there, update z by M(s,z,m_b), retaining the e-majority because it is below the join. If s is one there, update z by M(s,z,m_a), retaining it because it is above the meet. Off e either update sets any coordinate where s agrees with the target, preserving all already-correct coordinates. Choose a root to match each remaining coordinate successively. Every update stays in F_t, and the final z is precisely the desired majority. This proves (1).

Notice that K_{0,e}=P_e projected onto B_e. No constraint from tag zero obstructs a p∈P_e. This is the reason branching does not invalidate the local two-root clamp argument.

## 2. Two distinct obstructions per heavy edge and base order

The endpoints of P_e pass every clamp. If d_{qe}≤1, the clamp can take only its endpoint values and never fails. Suppose P_e has just one vertex at some strict intermediate rank j (Hamming distance from a). Every other P_e vertex is comparable to it by extending that vertex to a monotone a-to-b geodesic through rank j. For every K_{q,e}, this unique rank-j vertex therefore clamps either to an extremum or to itself. In the latter case the monotone path from l to u must pass it. Thus it passes (1), contradicting that the consecutive S vertices a,b have no S vertex between. Each intermediate rank has at least two vertices, hence |P_e|≥2w_e for heavy e; for light e the interval is just its endpoints.

The interior labels of distinct P_e are disjoint: their differing horizontal blocks locate them on distinct tree edges, and their intersections consist exactly of shared S endpoints. The skeleton union therefore has order at least B0.

For each heavy e, at least two distinct nonzero tags must fail (1) for some p∈P_e. With no failing tag every p would be medico. With exactly one failing tag q, its d_{qe}≥2. An intermediate vertex on a shortest path between its projected extrema is a strict intermediate vertex of P_e and passes its own clamp, hence also all other clamps. Again a contradiction. Select any two failing tags for each heavy edge; record chosen incidences (q,e). Each has d_{qe}≥2. No incidence is selected at a light edge.

We will use the following rank-two obstruction. If at some edge of weight w>2 there are exactly two tags with nonzero free-coordinate count, each selected, each with d=2 and lower label empty, the edge cannot have just its two prescribed medicos. Indeed each failing projected lattice has top a two-element set and exactly one of its two singleton labels; the other singleton must be a label of P_e, since a failed clamp is the intersection of p_e and the top and P_e is a sublattice. Thus both pairs of singletons are available in P_e. Each failing constraint forbids exactly one implication (the missing singleton intersected with its pair). The union of the two pairs is in P_e and passes both constraints. If proper it is a strict intermediate medico. If full, w>2 gives at least three available singleton labels; a singleton different from the at most two forbidden ones passes both. All other tags have d=0. This is again a strict intermediate medico. This Boolean obstruction was also formalized in MixedPathMedico21.lean.

## 3. Branch mixing charges distinct extra base vertices

For v∈S, the branches at v are indexed by incident edges of T. Every variable coordinate belongs to exactly one branch relative to v, namely the branch containing its tree edge. Orient labels relative to v. Form a graph M_v on the incident branches: join two branches when some H point differs from v on at least one coordinate in both.

Each mixing edge of M_v has a witness differing from v in exactly two coordinates, one in each of the two branches. To see this, project an arbitrary witness by M(s,t,x), with s,t roots lying beyond a chosen differing coordinate in each branch. The path s-to-t passes through v, so all other branches are reset to v and both selected bits are preserved. Among the resulting support's subsets corresponding to mixed H points choose one of minimum size. A predecessor on a monotone geodesic from v must be pure in one branch, so the support has exactly one bit in the other. Projecting it to a path from v through that bit gives the corresponding singleton in H. A geodesic from this singleton to the mixed point gives a mixed two-bit point, proving the claim.

These witnesses for distinct mixing edges, even at different roots, cannot coincide. At the same v their two branch identities determine the pair. For a different root w, write r=d(v,w)>0 and let j be the number of the witness's two bits on the v-to-w path. At most one is on that path (the bits occupy different branches at v). For the witness to be at distance two from w, Hamming distance gives r+2−2j=2, so r=2,j=1. Relative to w, both remaining differing bits are then in the branch toward v: the other path bit, and the off-path bit on the far side of v. The point is not mixed at w. No skeleton vertex is mixed at any root, since its deviations are supported in the branch toward its own interval. Consequently the number

    U = Σ_v |E(M_v)|

is a lower bound for the number of base vertices beyond the skeleton. We will occasionally have two witnesses for one mixing edge and charge a further vertex.

## 4. Decompose at all unmixed junctions

Partition E(T) into pieces by the equivalence relation generated by joining incident edges whenever their branches at their common vertex lie in the same connected component of M_v. Each piece is a nonempty connected subtree of T. At a vertex v the incident edges in any one piece are precisely one component of M_v: two branches cannot become equivalent via a route avoiding v, since T is a tree. Call v a junction if it belongs to at least two pieces. Let P be the total number of pieces. The bipartite incidence graph of pieces and junctions is a tree. It is connected by connectedness of T, and a cycle would give a closed path composed of nonempty paths in distinct edge-disjoint subtrees of T, impossible.

At a junction v, every H point has differences from v in branches of at most one component of M_v, by definition of mixing. The resulting groups of H vertices meet only at v and have no cross edges outside v (different groups require at least two bit changes). Each group is connected to v by monotone geodesics. It follows that H is a tree of subgraphs H_D corresponding to the pieces D, glued at the junctions; H_D consists of labels varying only on the edge blocks of D, with all other coordinates fixed as at any root of D. Here is a precise induction: choose a leaf piece of the incidence tree, attached at v. All branches at v belonging to that piece consist entirely of its edges; otherwise the piece would have another junction. The group at v for that component is exactly H_D. Remove it except v, fixing all its coordinates to v in the remaining H. That remaining induced graph is isometric. No mixing edge among the remaining branches is lost: removed points are pure in the branch toward v at every other remaining root, and cannot mix two remaining components at v. Repeat. If there is only one piece, H_D=H. This proves the claimed decomposition and isometry of each piece.

Writing r_v for the number of components of M_v, we have Σ r_v=Σ_D(|E(D)|+1)=k+P, whereas Σ deg_T(v)=2k. Since each mixing graph has at least deg_T(v)−r_v edges,

    U ≥ k−P.                                           (2)

The zero-edge tree is handled separately by the one-vertex construction.

For a nonzero tag q, say a piece is active if it contains at least one free coordinate of F_q. Equivalently, connectedness implies F_q contains a graph edge changing one of that piece's coordinates. The active pieces form a connected subtree of the incidence tree, with all necessary junctions; a fiber active on both sides of a junction contains the junction root itself. Indeed any F_q path between the sides in H must pass through the junction. At a junction call q crossing if it is active in at least two incident pieces. Let t_{Dv} count crossing q active in piece D at its junction v, and r_{qv} the number of its active incident pieces.

For each piece write f_D=Σ_q Σ_{e∈D}d_{qe} and n_D=#active nonzero tags. Since any connected cube subgraph with d free coordinates has at least d+1 vertices (a spanning tree must change every free coordinate at least once), the total number N_out of nonbase vertices satisfies

    N_out ≥ Σ_D(f_D+n_D) − Σ_v Σ_q (r_{qv}−1)_+.         (3)

For clarity, for each q with d>0 the right side counts its d+1 exactly: the incidence subtree on its active pieces has the number of active pieces minus one equal to Σ_v(r_{qv}−1)_+. Singletons q with no free coordinates can only increase N_out. No chain assumption on F_q was used.

## 5. The local port inequality for arbitrary branching pieces

For a heavy-containing piece D let h=#its heavy edges, n=n_D≥2, f=f_D. Put

    E_e = Σ_q [d_{qe}−2·1_{(q,e) chosen}],    E=Σ_{e∈D} E_e = f−4h ≥0.

Each summand is nonnegative. At a junction v of D assign a cap b_v=2 if D has an incident weight-two edge there, and b_v=1 otherwise. For nonjunction vertices put t_v=0 and b_v=2. We prove that, with δ_D either zero or one and chargeable to extra base witnesses beyond U,

    f+n+δ_D ≥ 4h+2 + Σ_v(t_v−b_v)_+.                    (4)

For each active tag q which crosses at least one junction of D, let K_q be the minimal subtree of D containing all its crossing junction vertices (its port hull). The actual fiber contains those roots. Every edge e of K_q therefore has all w_e bits free in q. Let n_p≤n count nonempty hulls, and m_v,m_e count the hulls through each vertex and edge. We have t_v≤m_v. For i=1,2 the level-i subgraph of D consists of vertices with m_v≥i and edges with m_e≥i. It is a forest, since its edge endpoints have sufficient multiplicity. Let C_i be its number of components, counting isolated vertices. Each hull is a nonempty tree. Using |V|−|E|=number of components for these forests, and the pointwise identity m=1_{m≥1}+1_{m≥2}+(m−2)_+, gives the exact identity

    Σ_v(m_v−2)_+ = n_p−C_1−C_2 + Σ_e(m_e−2)_+.          (5)

If n_p=0 all penalties vanish. Otherwise C_1≥1. The port penalty is bounded by the left side of (5) plus one for each cap-one vertex with m_v≥2. Let I count the isolated cap-one vertices of the level-two forest. Then I≤C_2. Charge each *nonisolated* cap-one level-two vertex to any incident level-two edge. This edge has weight other than two (by cap assignment); it receives at most two endpoint charges. On any non-weight-two edge all hull tags contribute at least one excess bit each: for a light edge none is selected, and for weight≥3 at most two bits of a tag are credited. Thus E_e≥m_e and pays both (m_e−2)_+ and the at most two charges when m_e≥2. On a weight-two edge at most two tags are selected, so E_e≥(m_e−2)_+ as well. Summing yields

    penalty := Σ_v(t_v−b_v)_+ ≤ n_p−C_1−(C_2−I)+E.      (6)

Unless n_p=n, C_1=1, C_2=I, this is at most n−2+E. In that exceptional case the level-two forest consists entirely of isolated cap-one vertices. Then m_e≤1 everywhere, and no edge charges occur, so (5) gives the sharper penalty≤n−1. If E≥1, (4) follows already.

It remains only the exceptional case with E=0. All nonempty port hull edges must have weight two, since other edges with a hull tag have positive excess. There is a level-two vertex: otherwise the n≥2 nonempty hulls would be pairwise disjoint and C_1≥2. Such a vertex v has cap one and is isolated even in the level-one forest, since no weight-two edge is incident in D. By C_1=1 every active hull is the singleton v. In particular every active tag crosses at v and its actual fiber contains the root v.

If some incident edge of D at v is heavy, its weight is at least three, and E=0 leaves precisely the two chosen failing tags with free bits there, each with d=2. Relative to v both projected lower labels are empty. This is impossible by the rank-two obstruction in Section 2.

Otherwise choose a nearest heavy edge e in D, reached from v through a nonempty sequence of light edges. Every active tag has all those light bits fixed as at v, since E=0; orient relative to v. For either chosen failing tag at e, its lower projected label is empty, it has exactly two free bits a,b, and both of these singleton labels occur in P_e as explained in Section 2. Take a horizontal point in its fiber whose e-projection contains both a,b. Intersect it relative to v (using M(v,.,.)) with each of the two local singleton labels extended by the prefix of light edges from v to e. As the prefix bits in the fiber are zero, this produces in H the two different global singleton deviations a,b from v. At the first light neighbor w of v on the path to e they are two different distance-two mixed witnesses for the *same* branch pair (toward v, toward e). Thus this piece pays the one missing unit by one extra base vertex beyond the U distinct mixing witnesses. Put δ_D=1 in this case and zero otherwise. The branch pair lies in this piece, so different pieces' bonus charges concern different mixing edges. Distinct witnesses at different pairs were proved in Section 3.

This proves (4) and simultaneously

    |H| ≥ B0+U+Δ,   Δ=Σ_D δ_D.                          (7)

For a piece consisting only of light edges, set every cap to zero and δ_D=0. Each active tag with r crossing junctions has free-coordinate count at least r−1 when r≥1, because its port hull has at least r−1 edges of unit weight. Thus f_D+n_D≥Σ_v t_{Dv}, the analogue of (4) without the constant term 4h+2.

## 6. Global summation and sharp lower bound

At a junction v let k_v count tags crossing there. Its raw saving in (3) is Σ_D t_{Dv}−k_v, and k_v is at least each t_{Dv}. Subtract the port penalties from this raw saving; designating any maximum-cap incident piece D*, the net saving is at most

    Σ_D min(t_{Dv},b_{Dv}) − k_v ≤ Σ_{D≠D*} b_{Dv}.

Let m_v' count heavy-containing pieces incident at v and m_{2v}' count such pieces having an incident weight-two edge in that piece at v. The last bound is exactly (m_v'−1)_+ + (m_{2v}'−1)_+. Let J be the number of heavy-containing pieces and R the number of nonempty components of the union of their edges. Then

    Σ_v(m_v'−1)_+ = J−R,

by subtracting the number of vertices of that union forest from the sum of orders of the J edge-disjoint subtrees. Let A=Σ_v(m_{2v}'−1)_+. As m_{2v}'≤d_2(v), A≤a.

Sum (4), its pure-light analogue and (3), paying the junction savings. It follows that

    N_out+Δ ≥ 4g+2J − (J−R) − A = 4g+J+R−A.             (8)

Let l=k−g count light edges and L=P−J count pure-light pieces. At least one light edge belongs to each pure-light piece. Adding the light edges contained in heavy pieces to the heavy forest can reduce its component count from c to R by at most their number (each component of the union contains a heavy edge). Hence l−L≥c−R. By (2),

    U ≥ k−P = g−J+l−L ≥ g−J+c−R.

Combining (7) and (8) yields

    |G| = |H|+N_out
        ≥ B0+U+4g+J+R−A
        ≥ B0+5g+c−a.

When g=0 one can simply use |G|≥|S|=B0, so no heavy-piece assumptions are necessary. This establishes the lower bound without minimizing the base in advance.

## 7. Sharp construction

Root T arbitrarily and assign disjoint blocks of w_e Boolean coordinates to its edges. A tree root label is the union of full blocks on its root path. For each light edge put a single base edge; for each heavy edge put the ladder C_{w_e} × C_2, with labels (i,j), 0≤i≤w_e−1, j∈{0,1}, and endpoints (0,0),(w_e−1,1). Embed its first coordinate by prefixes of w_e−1 bits and its second by one independent bit. Glue all these blocks along original tree vertices. This base H is an isometric cube subgraph, a tree amalgamation of median blocks. Its order is B0.

In each heavy ladder take the two three-vertex chains

    L_e: (0,0),(0,1),(1,1),
    R_e: (w_e−2,0),(w_e−1,0),(w_e−1,1).

For weight>2 each chain is anchored at the corresponding endpoint; for weight two both reach both endpoints. At each tree vertex join one anchored chain from every incident heavy edge (choose L_e as color zero at both endpoints for every weight-two edge). Separately join the remaining color-one chains from incident weight-two edges. These joins identify common endpoint labels in a single fiber. Their incidence graph, with chain-segments as nodes and the two types of join groups as nodes, maps locally injectively to the edge-vertex incidence tree of T: a group has at most one segment per edge, and each segment has at most one group per endpoint. Thus every connected component is a tree and maps injectively (a nonbacktracking path in a tree cannot return to its start). Each fiber is consequently an isometric tree of chain-segments in H, with at most one segment per original edge.

Before joins there are 6g tagged vertices. The identifications save precisely

    Σ_v(d_heavy(v)−1)_+ + Σ_v(d_2(v)−1)_+
      = (g−c) + (z−c2).

The first equality follows from the construction and injectivity just proved (one identification per additional joined segment at each group), and the second from the tree orders of the heavy and weight-two forests. Put one independent new tag bit on each entire fiber, and include all base points at tag zero and each fiber's tagged copy. Same-tag distances are preserved by its isometric fiber; between distinct tags, or one tag and base, travel down to the base, along a base geodesic, and up if needed. This has exactly the Hamming distance, so the constructed graph is a partial cube.

All original tree vertices are medicos. In the base, each ladder is median and gluing at a tree vertex preserves medianity. To check a tagged same-fiber pair of arguments with an original tree root, their base median belongs to the fiber. Indeed, any such median lies in the sequence of ladder/edge blocks along the path between the two fiber vertices. Projections of the two arguments to its block belong to that block's chain in the fiber, and the root projects to a block endpoint. Majority with either endpoint on a chain returns its minimum or maximum, hence stays in the chain. This also handles a median at a junction. For arguments of different tags, or a zero tag, their median with a base root has tag zero and is present by base medianity. Thus S consists of medicos.

No other base point is medico: in the interior of a heavy ladder, if j=0 and i≥1 its clamp to L_e is the missing (1,0); if j=1 and i≤w_e−2 its clamp to R_e is the missing (w_e−2,1). The corresponding segment is the only one in that fiber from that block, so (1) fails. The endpoints of that chain give the two arguments. No tagged point with a nonroot horizontal label can be medico: the same failing pair of arguments uses a different tag (its own fiber contains its projection); their majority with the tagged point is the absent point in the failing fiber. Finally a tagged point over a root belongs to at least one chain for which it is an endpoint. Take the other chain endpoint at the same tag and the omitted fourth corner of that two-bit square at tag zero. Their majority with the tagged root is the omitted corner at the tag, absent. Thus the medico set is exactly S. (If g=0 the base is the ordinary tree and there are no tags.)

The order is B0+6g−(g−c)−(z−c2)=B0+5g+c−a, attaining the bound.

## 8. All-weight-two equality and uniqueness

For an all-weight-two tree with g≥1, the minimum is B0+4g+2=7g+3. Already Section 2 gives total free-coordinate count of nonzero tags at least 4g and at least two nonzero tags. The connected-fiber bound and skeleton order give |G|≥B0+4g+2. Equality forces H to be exactly the skeleton of squares, exactly two nonzero fibers, both free on every block, and each fiber to have 2g+1 vertices. Every such fiber contains both endpoints of every square: its projected sublattice has both extremal labels, and its isometric path between their lifts passes through the actual endpoints in the square tree. It contains at least one of the two middle vertices per square; the exact size then forces exactly one per square and all original tree vertices. Their chosen middles must be opposite in every square, or a common chosen middle would pass every clamp, contradicting the prescribed locus.

The two nonzero tags are incomparable by containment: nesting would make one of the distinct, equal-size fibers contain the other. An isometric path to the zero tag then forces each nonzero tag to have size one, because otherwise the path supplies a comparable intermediate nonzero tag. Thus the graph is precisely the base square tree with the two complementary independently tagged length-two-segment trees. Swapping the two middle vertices of individual squares realizes all choices up to isomorphism, proving uniqueness. This generalizes the previous path-only rigidity. General mixed-weight equality classification is not claimed.

## 9. Reproducibility and status

- WeightedTreePort21.lean (blob 3fe69e48719c998a715247b865ecf50facbf86db): local Lean 4.36.0-rc2 run with --error=hasSorry accepted all 23 printed theorem declarations. Their axiom lists contain only standard axioms (propext, Classical.choice, Quot.sound), no sorryAx. The formalized content includes the protected-block coordinate reset, witness-distance/branch check, list-level multiplicity Euler identity, edge charges, local port inequality with explicitly stated exceptional-case hypotheses, junction clipping, global arithmetic and equality counts. The graph-to-coordinate, subtree-incidence and light-bypass bridges are proved above analytically, not claimed end-to-end formalized.
- check_weighted_tree_port21.py (blob 053f7b8c7fd705d05c698316c96b6567e9da4111): exhaustive rooted recursive trees up to 5 vertices with weights 1,2,3 plus 200 seeded random trees up to 8 vertices with weights up to 5. All 2,328 constructions (64,399 total constructed vertices) passed order, independent BFS isometry, and exact medico locus tests. This is a diagnostic of the construction, not a proof of the lower bound.
- The earlier MixedPathMedico21.lean formalizes the two-bottom-pair Boolean obstruction and light bypass; both are used in their orientation-independent forms here.

This is an author-level complete companion result, not a new counted solution to an external original problem. Agent 110 supplied the preceding path upper construction and was sent the branching proof outline for independent challenge. Independent nonauthor review and scoped external priority remain open.
