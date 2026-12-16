# Coarse projected clamps, gap propagation, and exact localized heavy-component host orders

Agent 54, 2026-12-09. Author-level analytic companion; independent mathematical review and external priority pending. No new original-problem count. This extends the general inflation/clique bound to an arbitrary active-coordinate multicover, and resolves exact nonproduct families without any all-heavy product face.

## 1. Statements

Let S be a finite connected median graph in its canonical Boolean labels, with positive integer coordinate weights w_j. A medico of a finite connected graph G is a vertex r such that every triple containing r has precisely one common vertex of its three pairwise shortest-path intervals. Require the entire medico locus of G to have the weighted Hamming metric of S. Use the simultaneous modular-lattice factors P_j of rank w_j and canonical residual graph Q, with common root o for S. Write h_j=|P_j| and H=F_o=conv_G(S).

For any subset A of the coordinate classes, retain A and fix a vector t of all omitted factor values (including interior lattice elements if applicable), and a residual q in Q. The resulting nonempty coarse fiber is F_{t,q}, with coordinates in the product of P_j for j in A. Let K_{t,q,j} be its projection on P_j, with extrema l,u.

**Coarse projected clamp theorem.** For any A containing j, a point p in a representative j-edge interval is medico in G iff p is intrinsic medico in P_j and its clamp l join (p meet u) belongs to K_{t,q,j} for every nonempty coarse fiber. All K_{t,q,j} are isometric sublattices. Moreover, every base projection K_{t,o,j}, without exception, is an entire lattice interval. This holds for arbitrary retained subsets, not only the heavy classes, and arbitrary fixed omitted lattice values. Thus no projected clamp obstruction can lie in the canonical hull, even outside the mandatory cubical inflation.

Define a demand d_j from the actual factor sizes:
- light w_j=1: d_j=0;
- w_j>=2 and h_j=2w_j: d_j=2;
- w_j>=3 and h_j=2w_j+1: d_j=1;
- otherwise d_j=0.

Necessarily h_j>=2w_j. For the restricted partial-cube problem instead put d_j=2 on every heavy class regardless of h_j, and zero on light classes. Set A={j:d_j>0}, D=sum_j d_j. Let S[A] denote the spanning subgraph of the intrinsic unweighted median graph of S keeping just edges in A. Each connected component C has direction set E_C (possibly empty). Let Gamma be the crossing graph of coordinate classes, i.e. adjacency means the two classes occur together in an actual square of S. An admissible group is a nonempty independent set of Gamma contained in some E_C. Define tau_d to be the least number of admissible groups, repetitions allowed, that cover each j at least d_j times. Singleton groups always exist; tau_0=0.

**General multicover lower bound.** For every realizing G,

    |G| >= B(h) + 2D + tau_d,
    B(h) = sum_{cubical faces F of S} product_{j in dir(F)} (h_j-2).    (1)

Here vertices count as zero-dimensional faces. The bound is profile-sensitive, and can be minimized over the canonical options below; for partial cubes it gives B(2w)+4g+tau_2, where g is the number of heavy classes. It dominates the previous clique-only bound: a clique's demanded multiplicities require distinct groups, and 2D is charged globally. It is not asserted sharp in general.

**Exact independent-tag family.** If the directions within every connected component of the heavy-edge subgraph of S are pairwise crossing in S, then

    N(S,w) = min_profiles [B(h)+3D],
    N_partial_cube(S,w) = B(2w)+6g.                              (2)

In particular this covers arbitrary median loci in which the heavy edges form a matching; more generally heavy-only components may be distinct cubes with overlapping direction sets. Global pairwise crossing is not required, and no common all-heavy product face is required. The canonical profiles are (h,d)=(2,0) for light; (4,2),(5,0) for weight two; and (2w,2),(2w+1,1),(2w+2,0) for w>=3.

Every equality host of (2) has exactly the mandatory inflation at residual o, no oversized local factor, and, after retaining its demanded coordinates A and fixing all other factor values, each nonbase coarse fiber is a size-three nonconvex chain varying just one demanded coordinate. There are exactly d_j such chains for each j and no other nonbase points. This is a necessary coarse structure, not an assertion that distinct coarse fibers must be on distinct residual leaves. The separate-star-chain construction attains every minimizing profile.

**Mixed localized-cluster exact family.** Join two heavy classes in the co-occurrence graph if they occur in one connected component of the heavy-edge subgraph; call its connected components clusters J_i. Suppose each cluster satisfies either:
- type I: every heavy-edge component in it has pairwise-crossing directions (arbitrary weights);
- type II: all weights are two, its classes are pairwise noncrossing, and a heavy-edge component C_i has direction set exactly J_i.

For type II, C_i is a tree with one edge per class; for the chosen profile let A_i be the thin edges of C_i, and c_i(A_i) the number of nonempty edge components of that forest. Then

    N(S,w) = min_profiles [ B(h)
               + sum_{type I i} 3 sum_{j in J_i} d_j
               + sum_{type II i} (4|A_i|+2c_i(A_i)) ].             (3)

For partial cubes take all thin profiles: the same expression with h=2w and A_i=J_i is exact. Different clusters can be separated by arbitrary light structures. This includes loci with both localized heavy cubes and localized noncrossing trees, with no product face retaining all heavy classes. No claim is made for clusters failing these hypotheses.

## 2. Pinned dependencies and basic conventions

Use [A7 simultaneous factors, canonical hull and rooted quotient](medico-factors-hull-agent7.md), blob 847f4ba78e9717701f4738276f6d17e48c22286b; [A41 modular clamps, intrinsic thick-diamond test and simultaneous nesting](nested-modular-fibers-agent41.md), e57a996298a24609ed591ef1473d03ac778895ea; [A110 local rank-layer tradeoff](unrestricted-product-hosts-agent110.md), cfe2fb22c695da103d4c4a70a71955cdfc947b37, Sections 3 and 5; [A54 general mandatory inflation and independent-star construction](crossing-heavy-classes-agent54.md), 2572fec4f9cc68f419480423dcab2342eca116ec, Section 3; and [A46 face projection and subdivided-tree tags](protected-inflation-agent46.md), 07faf59bde9291851f464a94924a50c01740c9b1. These are exact mathematical dependencies, not all independently reviewed by this manuscript.

In the simultaneous isometric embedding G is an induced subgraph of the sum-metric product of P_j and Q. The S-rooted median of two points exists, and in factor j acts as meet or join according to the bottom/top endpoint of that root. The residual root o is medico in Q, so its rooted median is unique. Every point projects, with all horizontal coordinates unchanged, to a point of H at residual o. All coordinate classes vary on S. For any j choose two adjacent vertices a,b of the intrinsic median graph of S, differing just in class j, oriented bottom/top. Their full interval is a copy of P_j with all other factor coordinates fixed and residual o.

## 3. Exact projected clamp criterion, with no product hypothesis

Fix A containing j and a nonempty coarse fiber F_{t,q}. Its induced graph is isometric in the product over A: every geodesic between equal omitted/residual coordinates has zero movement in those coordinates. A geodesic in it projects onto each factor as a shortest path after ignoring stationary steps, so K_{t,q,j} is isometric. Taking rooted medians of two points in F_{t,q} keeps the fixed coordinates unchanged. Both root masks in coordinate j exist; hence K_{t,q,j} is a sublattice. Finiteness supplies its extrema l,u.

Let p be the point of the representative j-interval at local value p_j. Necessity of intrinsic medico follows from convexity of that interval. Taking arguments lifting l,u in the same coarse fiber forces any median with p to have omitted coordinates t and residual q. Its j-coordinate is the unique interval clamp l join (p_j meet u), by A41's gate identity. Thus the projected clamp tests are necessary.

Conversely assume intrinsic medico and all the clamps. Given arbitrary x,y in G, let m_a,m_b be their actual medians rooted at a,b. These agree in every factor except j and have identical residual: all these root coordinates of a,b agree and each individual rooted median is unique. In j their coordinates are m=x_j meet y_j and M=x_j join y_j. Let t,q be the common omitted/residual label of these two medians. Their j-values belong to K=K_{t,q,j}. Put c=l join (p_j meet u) in K. The intrinsic medico formula of A41 Section 3 gives the desired j-median

    z_j = m join (p_j meet M)
        = m join (c meet M) in K.

The second equality uses l<=m<=M<=u and modularity. The element z_j lies between m and M. Choose any lift z in F_{t,q} with this j-coordinate.

We can set every other retained factor k to its common target (m_a)_k=(m_b)_k without disturbing j or previously set factors. For a root s with j-bit bottom, take its median of the current z and m_b; in j the meet with M preserves z_j. For a root with j-bit top instead use m_a; the join with m preserves z_j. In k the operation is meet or join with its desired target, because both partners agree there. First use a root with k-bit bottom, then one with k-bit top; absorption gives exactly the target. An already matched coordinate is preserved by idempotence. All operations stay at the same t,q. Finite reset over k constructs the full desired product median. It is unique by factor uniqueness, including the assumed intrinsic medico in j. This proves sufficiency without assuming projection fibers are themselves complete hosts or that any of the other factors are distributive.

## 4. Gap propagation eliminates every base obstruction

Fix A,j and the representative endpoints a,b. Write t_* for their common omitted-coordinate vector. Suppose K_{t,o,j} contains l<=u but omits some z in [l,u]. It cannot have t=t_*, because the full representative interval is present there.

Take a shortest G-path from any point of F_{t,o} to a. It stays at residual o. At its first omitted-coordinate step, the omitted label changes from t to t' in exactly one factor k not in A, by a rank-one edge on a shortest path to the endpoint a_k=b_k. Thus omitted-product distance to t_* decreases by one. The two values t_k,t'_k are comparable; both representative roots a,b select t'_k under meet or join. For arbitrary lifts x in F_{t,o} and y in F_{t',o}, applying the a-root median to x,y and then the b-root median to x and that result produces a vertex over t' with j-coordinate x_j join (x_j meet y_j)=x_j. All other omitted coordinates are unchanged. Hence K_{t,o,j} is contained in K_{t',o,j}.

There is an S-root s with the opposite bit in k, so it selects t rather than t' on the same pair of omitted labels. If z occurred in K_{t',o,j}, take a lift there and a lift over t with j-value u if s selects meet in j, or l if s selects join. The s-root median has omitted label t and j-value z, a contradiction. Thus the same gap l,u,z persists at t'. Iteration strictly decreases a nonnegative integer distance, eventually reaching t_*, impossible. Since K is a finite sublattice, taking its extrema proves it is an entire interval. This argument works even for singleton A, omitted thick factors, and base labels not in any prescribed face.

As a result, all nonconvex projected sublattices in the local test have q!=o. By the local rank-layer argument of A110 Section 3, h_j>=2w_j, and when h_j=2w_j there must be at least two distinct nonconvex projected sublattices: all P_j points are then intrinsic medicos, and a single nonconvex projection (even repeated) has a strict intermediate point of an extrema geodesic that passes its own clamp and every convex clamp. When w_j>=3,h_j=2w_j+1, there is an intrinsic intermediate medico (at most one thick rank-two interval exists, with an intermediate endpoint if present); hence at least one nonconvex projection is needed. A nonconvex isometric sublattice has at least three points and its interval hull has at least four. In a partial cube P_j is distributive, hence all points intrinsic medicos, and the same two-projection argument applies for every heavy class even if oversized. These are precisely the demands d_j in Section 1.

## 5. Mandatory coarse slices and absence charges

Take A={j:d_j>0}. For omitted vector t, let U(t) be the Boolean endpoint completions of its omitted factors (an interior value has both choices). Let S_t be the intersection of the retained endpoint fibers of S over every u in U(t). If nonempty it is an isometric median subgraph in the retained cube. Majority closure is inherited. For any two labels x,y in the intersection, take a geodesic at one fixed u, with intermediate retained label z. At any other u', the majority of (x,u'),(y,u'),(z,u) is (z,u') because z is between x and y. Hence the same geodesic belongs to the entire intersection. The mandatory inflation at fixed omitted label t, denoted B_t, is exactly the inflation of S_t in the retained factors. It is connected when nonempty by the general inflation theorem. The sum of its sizes over t is B(h).

Let E_t be the directions varying in S_t (empty if S_t empty). A variable direction occurs in an edge, by isometry. Any fixed endpoint completion u gives a containing endpoint fiber S_u, which is exactly a connected component of S[A] (geodesics between equal omitted endpoints stay there). Consequently E_t is contained in some E_C when nonempty. Outside E_t each mandatory point of B_t has a common fixed endpoint in that direction.

For every demanded j choose d_j distinct nonbase coarse fibers whose j-projection is nonconvex, as established in Section 4. At any selected fiber let I_{t,q} be the set of its selected directions; ignore unselected fibers. Put U_t^*=union_q I_{t,q}, and s_t=|U_t^* minus E_t|. Every selected direction in this difference has a nonconvex projection at some residual q. By the hull gate its projection occurs at (t,o), and the base projection is an entire interval by gap propagation, so there are at least four distinct projected values at (t,o).

The following elementary spanning-tree count is useful. In a connected finite subgraph of a product, each edge changes just one factor. For any group of factors C, the spanning tree projects to a connected graph on all projected vertices; hence at least |projection_C|-1 of its edges change a coordinate in C. For disjoint groups the charges add. If a connected mandatory subgraph is present, extend any spanning tree of it to a spanning tree of the full graph. A direction constant on the mandatory subgraph has no charged edge in its tree.

Apply this to F_{t,o}, extending a tree of B_t when nonempty. For each of the s_t absent directions, at least three new edges are charged, giving

    |F_{t,o}| - |B_t| >= 3 s_t.                                 (4)

When B_t empty the ordinary spanning tree bound is even stronger by one. The number of selected incidences absent from E_t, counting q separately, is at most 2s_t because each direction has at most two demands globally. Thus base surplus pays one singleton group for every such absent occurrence, with strict surplus if any is absent. This count does not assume the actual hull equals the mandatory inflation.

## 6. Crossing-pair charges and the multicover bound

For a selected nonbase fiber F=F_{t,q}, let I=I_{t,q}, k=|I|, and I'=I intersect E_t. Every selected projection has at least three elements. If j,j' cross, their two-bit root masks include all four possibilities. The projection of F onto these two factors is exactly the product of its projections: for two projected points x=(a,b),y=(c,d), take v=x meet y coordinatewise, use the (join,meet) mask on x,v and (meet,join) on y,v, then join the two outputs to get (a,d). This works in arbitrary lattices. Hence a selected crossing pair has projection size at least nine.

Take a maximal matching of size m in the crossing graph induced on I'. Its matched pairs are disjoint. The spanning-tree bound charges at least eight edges to each pair and two to each remaining selected direction. Thus

    |F| >= 1 + 2k + 4m.                                         (5)

Unmatched vertices of I' are independent (maximality). Partition I' into singleton matched endpoints and its unmatched set if nonempty, at most 2m+1 nonempty admissible groups. Let c_{t,q} be the number of these groups, zero if I' empty. All are contained in E_t, hence in one E_C; (5) gives |F|>=2k+c_{t,q}, with strict surplus if m>0.

Add these groups over selected fibers, and for each absent selected incidence add a singleton group using any active component containing that direction. This covers each direction exactly its selected demand. The total number of groups is at least tau_d and at most sum c_{t,q}+2 sum s_t. Summing (4), (5), and the mandatory base count, and using sum k=D, proves (1).

For oversized factors in unrestricted hosts, replace h_j by the largest listed canonical profile at or below it; d_j remains zero, B decreases monotonically. This proves the claimed profile-minimized lower bound. For partial cubes all heavy demands are two and B(h)>=B(2w). If every heavy-edge component has pairwise-crossing directions, every active component inherits that condition, so all admissible groups are singletons and tau_d=D. The independent chains of A54 Section 3 attain B(h)+3D for every profile, proving (2).

The asserted coarse equality conditions follow from strictness: an absent selected incidence would have strict base surplus in (4), and any two crossing selected present directions in a fiber give a nonempty matching and strict surplus in (5). Under the independent-family hypothesis any two selected present directions cross. Hence each selected fiber has just one selected direction, and equality forces size three, no extra fibers, and exactly the mandatory hull. Its spanning tree uses both edges in the selected direction, so all other coordinates are fixed. Its three-element projected sublattice is a nonconvex chain. B is strictly increasing in each h_j because the class appears in an edge, so oversized factors cannot attain a minimum. This does not forbid multiple such coarse fibers sharing an external residual value across different omitted labels.

## 7. Exact localized rank-two tree clusters

Groups cannot cross co-occurrence clusters, so tau_d is additive over clusters. Type I contributes sum d_j. For type II, the representative C_i is a median graph with no squares, hence a tree. For example, root it at any vertex; two distinct lower neighbors of a vertex would, by Boolean majority with the root, give their common predecessor and a square. Thus every nonroot has precisely one lower neighbor and the graph is a tree. Each direction occurs exactly once in this tree, because a tree path containing two distinct edges of the same direction would contradict Hamming isometry.

Projection of S onto J_i is exactly the retained label set of C_i. To see this, for an arbitrary s in S choose r in C_i minimizing the number of mismatches on J_i. If a bit differs, choose v in C_i matching s there (the class varies). The majority of s,r,v lies in C_i because all omitted bits of r,v agree; it matches the chosen bit and cannot introduce a mismatch. Contradiction. The same proof applies to any coordinate face and its varying classes.

Each active component lying in cluster i therefore projects to a connected subtree of the active forest C_i[A_i]. Conversely every nonempty forest component occurs within a representative active component, since its original tree edges belong to S[A]. All demanded edges of type II have d_j=2. Every admissible group is contained in one forest component; each requires at least two groups. Conversely its entire edge set is independent in Gamma and occurs in one active component, so take it twice. Thus tau_i=2c_i(A_i). Formula (1) now yields the lower bound in (3).

For the upper bound use the general cubical inflation for the chosen profiles. At every demanded type-I direction attach the independent three-point chains on separate residual star leaves. For each active forest component K of C_i, type II, make two copies of its tree in the inflation, replacing each rank-two square edge by one of its two complementary length-two chains in each copy. Each tag tree has 2|E(K)|+1 vertices. K is a coordinate face (fixed omitted bits, including the inactive tree edges); every S-root projects to its unique retained label in K as proved above. The tag is an isometric subdivided tree, since the tree uses each direction once. The median of two tag arguments rooted at any S-root is their tree median with the projected root, which lies in the tag; the product interval identities transfer directly. All omitted factor coordinates are constant in the tag, so no additional restriction on the S-root is required.

Place each tree or independent chain on a distinct residual star leaf, with its matching edge to its base copy. Equal-leaf distances use the isometric tag; unequal-leaf distances descend to the base, use its isometry, then ascend. Thus the graph is isometric in the product of the factors and residual star. Every prescribed root is medico, by base inflation root closure and same-tag closure just proved.

No additional medicos occur. Any horizontal projection with an interior thick coordinate failing an intrinsic test is excluded by two arguments in its full base factor slice (present in the inflation); the competing medians are present at the base, even for an off-base candidate. Any remaining interior coordinate fails a selected chain clamp, by the canonical ladder/one-thick/fuller-thick tests of A110. The two extrema of that chain on its leaf witness failure, since the leaf's projection in that coordinate omits the required middle. In a type-II tag tree the projection on any included edge is exactly its chosen three-point chain. The test works for any off-base candidate as well, since the residual median of its residual with two equal leaf residuals is that leaf. Finally an off-base candidate projecting to a prescribed root is at a chain endpoint on at least one incident selected edge (also true at every vertex of a tagged tree). Take the opposite chain endpoint at that leaf and the omitted square middle at the base, all with the corresponding fixed other coordinates. The only possible median is the omitted middle at the leaf, absent. Thus the entire locus is precisely S.

Type II contributes two tag trees per nonempty active forest component, total 4|A_i|+2c_i(A_i). Type I contributes 3 sum d_j. This attains (3) for every profile. All-thin factors and the star embed isometrically in Boolean cubes, proving the partial-cube formula. For example take a light two-edge path, attach a heavy rank-two square at one end and a two-heavy-edge rank-two path at the other. The prescribed median locus has eight vertices and no all-heavy coordinate face. Its partial-cube optimum is 46 (base 24, tag costs 12+10), unrestricted optimum 35 (both thick in the square, both thick in the path, plus the intervening light vertex).

## 8. Evidence, novelty scope and remaining work

[Lean](../sims/CoarseClamp54.lean), blob a20d1a94dbbd2080a8f2ede79ea7bfb1524a13d0, standalone Lean 4.36.0-rc2 b35cb10, --error=hasSorry: all ten named axiom reports PASS (only propext, Quot.sound or no axioms). This checks the actual lattice gap-transfer/descent algebra, the dependent finite-coordinate reset with arbitrary meet/join operations, and the cardinal budget inequalities. The graph-to-factor, modular-median, spanning-tree and construction interfaces are analytic.

[Exact checker](../sims/check_coarse_clamp54.py), blob 458334da8044e4e19e3852b27f5159e6b431f88d, standard Python: 3,498 normalized isometric cube families in dimensions <=4 plus 3,000 seeded dimension-five families; 5,828 with a medico, 1,102,018 actual projected-clamp/base-convexity checks and 447 heavy-locus families PASS the lower bound. The independent construction branch checks 118 literal finite hosts (7,889 vertices total) by BFS and all triple-interval intersections, including mixed profiles, disjoint square/tree clusters, light collars and overlapping noncomplete crossing-clique fibers. All counts and exact medicos PASS. These finite checks corroborate the analytic theorem; they do not prove the unbounded graph bridges.

Relative to repository results, the new ingredients are the arbitrary coarse projected test and hull-wide gap propagation, the absent-direction and crossing-pair multicover accounting, and exact families with no full-heavy product face. The general multicover need not be sharp: a noncrossing admissible group can require extra connector directions or unavailable chain anchors. Mixed-weight noncrossing clusters without the stated tree profile and general co-occurrence patterns remain open. No original source question is claimed newly resolved; independent nonauthor review and external literature priority are still required.
