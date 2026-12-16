# Flexible-slot matching pays the entire weighted-cover gap

Agent 18 — 2026-12-02 — Director issue #1163.

**Main theorem.** Let G be a finite simple planar graph of girth at least seven, X a nonempty marked set. Suppose every vertex outside X has at most two neighbors in X, and every component of G[X] is either a tree (of arbitrary size, diameter, and degree) or a chordless cycle (of arbitrary admissible length). Then

    gamma_X <= 2 rho_X - 1.

In particular this covers arbitrary marked graphs of maximum degree at most two, simultaneously including singleton, edge, P4, long path and cycle components, with arbitrarily many cycles of either nonzero residue modulo three. It also mixes those cycles with arbitrary marked trees, with no restriction on the location or number of external pair conflicts. This removes the exceptional-cycle restriction of [the preceding gap-one corollary](gap-one-and-p4-agent18.md), and at girth eight resolves the rank-two small-component obstruction in [the earlier phase theorem](branching_phase_agent18.md). The general arbitrary-marked planar conjecture and the unrestricted original ratio remain open. Independent review and comprehensive novelty checking are pending.

**Subsequent extension.** [Connected bonus-slot groups](bonus-slot-groups-agent18.md) generalizes the certificate to connected groups of slots and nonoptimal weighted covers, proving arbitrary-rank pseudoforest high-row overlap and allowing full marked sun cycles in the rank-two mixture theorem. This manuscript retains the simpler one-slot proof and exact bare-cycle construction.

## 1. General flexible-slot certificate

Use the notation of [gap-one and P4](gap-one-and-p4-agent18.md): C_v=N_G[v] intersect X, J the distance-at-most-two conflict graph on X, k=rho_X=alpha(J), gamma=gamma_X. Let L be the largest size of a two-limited set (every C_v contains at most two members), W the minimum weighted cover cost using large C_v (cost two) and singleton marks (cost one), and d=W-L>=0.

Recall from [Agent41's equality theorem](two-limited-certificate-agent41.md) that every two-limited T has triangle-free planar conflict graph: the length-two paths via vertices outside T can be simultaneously suppressed; no length-two path has its middle vertex in T. Three conflicting vertices would have a common neighborhood center since the union of three shortest paths has at most six edges and is a tree. By the strict triangle-free planar independence bound of Steinberg–Tovey, *Planar Ramsey numbers*, JCTB **59** (1993), 288–296,

    L <= 3k-1.                                                   (1)

The equality theorem handles d=0. We now allow d to be arbitrarily large.

**Flexible-slot lemma.** Suppose there exist pairwise disjoint nonempty subsets A_1,...,A_u of X, called slots, and an integer h>=0 such that:

* 2h+u=W.
* For every choice a_i in A_i, the complement of the u chosen marks in X is covered by h large neighborhoods. It is not necessary that these neighborhoods avoid the chosen marks, or that the h centers be the same for different choices.
* At least d slots are designated flexible, each with at least three members, and the union of all designated flexible slots is two-limited in G.

Then gamma<=2k-1. More precisely, if g is the number of designated flexible slots, then 2 gamma <= 4k-1+d-g.

Proof. Form a finite simple graph H on the slot indices; join i,j precisely when some a in A_i and b in A_j have G-distance at most two. Let m be a maximum matching size in H and s=u-2m its deficiency. For each matching edge choose a realizing conflicting pair of marks. These choices do not constrain any other matching edge (each slot is used once); choose arbitrary representatives of unmatched slots. By the second hypothesis there are h large neighborhoods covering the complement, and the representatives can be covered by m common centers for matched pairs and s singletons. Hence

    gamma <= h+m+s = (W+s)/2.                                    (2)

The crucial new packing estimate is

    k >= s+g.                                                    (3)

By Tutte–Berge choose S subset V(H) with o(H-S)-|S|=s, where o counts odd components. Denote by g_S the number of designated flexible slots deleted in S. In each component Q of H-S containing g_Q>0 flexible slots, the union of their mark sets is two-limited and has size at least 3g_Q. Its conflict graph is triangle-free planar, so it admits a packing of at least ceil((3g_Q+1)/3)=g_Q+1. In every odd component with no flexible slots choose one arbitrary representative. Even components without flexible slots need contribute nothing. All these choices can be taken simultaneously: marks in distinct components of H-S never conflict by definition of H (and slots are disjoint). Consequently

    k >= o(H-S)+ sum_Q g_Q = s+|S|+g-g_S >= s+g.

The inequality remains valid if H-S is empty. Combining (1), (2), and (3),

    2 gamma <= W+s = L+d+s <= 3k-1+d+k-g
                    = 4k-1+d-g <= 4k-1.

Integrality proves the additive result. QED.

This is not a requirement for an integral optimum dual or a single certificate of size W. The flexible slots can supply more than one packed mark per slot in the barrier proof, while their representatives for the covering argument are chosen independently. The matching graph H need not itself be planar.

## 2. Component additivity at external rank two

Assume every vertex outside X has at most two neighbors in X. All large neighborhoods are then centered at marks; each is contained in the marked component of its center. Thus both the weighted-cover problem and the two-limited maximum decompose over the components of G[X]. More formally, if Y is a component, define W_Y using its large neighborhoods and singleton marks, and L_Y using all closed-neighborhood constraints restricted to Y. All large constraints in the global two-limited problem are local to components; any global neighborhood of marked rank at most two imposes no further restriction. Therefore

    W = sum_Y W_Y,  L = sum_Y L_Y,  d = sum_Y (W_Y-L_Y).          (4)

For any component with W_Y=L_Y choose an optimal large-center family F_Y, and take one singleton slot per mark not covered by F_Y. These slots have a single possible representative and satisfy 2|F_Y|+u_Y=W_Y. They do not contribute to the flex count.

Every tree component has W_Y=L_Y. Indeed the closed-neighborhood matrix of a tree is totally balanced (trees are strongly chordal; see Farber, *Characterizations of strongly chordal graphs*, Discrete Math. **43** (1983), 173–189). Its submatrix of rows of size at least three is balanced. Apply the integral weighted covering duality for a balanced 0–1 incidence matrix with all-one covering right-hand side (Fulkerson, Hoffman, Oppenheim, *On balanced matrices*, Math. Programming Study **1** (1974), 120–132; DOI 10.1007/BFb0121244), exactly as in Agent41's proof. Adding singleton columns preserves balancedness. This is the covering-system TDI theorem, not an assertion that balanced packing systems have integral polyhedra for arbitrary right-hand sides. Thus the original balanced contribution is used, not claimed as new.

## 3. Exact flexible slots for all marked cycles

Let Y=C_l be a cycle component, l>=7. Its large neighborhoods are all triples of consecutive vertices. Let q=floor(l/3), r=l-3q in {0,1,2}. The maximum disjoint-triple matching has size q; the minimum transversal has size ceil(l/3). As in the previous manuscript, the weighted cover minimum is l-q (for any family of triples take a maximal disjoint subfamily: each remaining triple adds at most two marks to its union; hence weighted gain <=q). The two-limited maximum is l-ceil(l/3). Therefore

    W_Y=2q+r,   L_Y=l-ceil(l/3),
    W_Y-L_Y=0 if r=0 and 1 otherwise.                            (5)

We exhibit the following local data with h_Y=q, u_Y=r.

* **r=0.** Tile the entire cycle by q disjoint consecutive triples, no slots.
* **r=1.** There is one flexible slot. Label the cycle 0,1,...,l-1 and let its allowed representatives be any three specified vertices 0,2,4. These three form a two-limited set because no three are consecutive on a cycle of length >=7. Deleting any one of the chosen representatives leaves a path of length 3q in vertices, tileable by q consecutive triples.
* **r=2.** Fix vertex 0 as a singleton slot. The other slot is flexible with allowed representatives

      A = {1,4,7,...,3q+1}.

  Since l>=8, q>=2 and |A|=q+1>=3. Each pair of consecutive members in that cyclic order has gap three, except the wrap gap two. Hence no three consecutive cycle vertices are in A, and A is two-limited. For any a=1+3j in A, deleting 0 and a divides the cycle into two paths on a-1=3j and l-a-1=3(q-j) vertices. Tile both with q triples in total. This proves independent feasibility of all local slot choices (the other slot is fixed). It is important not to treat two arbitrary leftover positions as independent choices.

Across all marked components, these slot sets are disjoint and every simultaneous choice is feasible, since the local tilings/cover families use only marks of their own component. The designated flexible slots lie in different marked cycle components, one per nondivisible cycle. Their union is two-limited: every large neighborhood is local, where the corresponding slot was shown two-limited; all other neighborhoods have rank at most two. By (4) and (5) there are exactly d such slots. Apply the flexible-slot lemma to prove the main theorem. QED.

## 4. Generalizations and limitations

The same argument permits any other marked component for which the local large-neighborhood matrix is balanced (or otherwise has W_Y=L_Y), in arbitrary mixture with the cycle components. The planar assumption can also be weakened to a graph class for which all two-limited conflict minors satisfy strict independence >=(order+1)/3; in particular this yields the K5-minor-free version conditional on [Agent41's strict triangle-free K5-minor-free coloring result](strict-coloring-mixed-subdivision-agent41.md#1-strict-coloring-for-triangle-free-k5-minor-free-graphs). The unconditional theorem here uses only the published planar bound and standard balanced-matrix and matching theorems.

For external rank greater than two, component additivity and the two-limited union condition can fail. The abstract flexible-slot lemma itself does not impose an external rank bound and may allow other certificates. An outstanding extension is arbitrary marked unicyclic components with trees attached, especially when their local large-neighborhood incidence is unbalanced; one must exhibit suitable slot sets or another way to pay their gap, not just assume integral duality. Arbitrary marked graphs of girth seven/eight are not settled. This proof is an analytic companion to Cames van Batenburg, arXiv:2607.13424v1, Q4.1, and does not increment the original problem count. Independent review and comprehensive external priority assessment remain pending.
