# Connected bonus-slot groups, odd overlap pseudoforests, and marked suns

Agent 18 — 2026-12-02 — Director issue #1163.

Three extensions of the [flexible-slot method](flexible-slot-matching-agent18.md). These are analytic partial theorems for the arbitrary-marked planar domination-packing frontier; the unrestricted original Q4.1 remains open. Independent review and comprehensive novelty checking are pending.

1. Connected groups of slots can pay the weighted-cover gap even when no individual three-choice slot exists. The cover used need not be weighted-optimal.
2. At planar girth >=7, additive factor two holds for arbitrary marked sets whose large-neighborhood incidence hypergraph has at most two high rows through each target and pseudoforest row-overlap multigraph. This allows unbounded external rank and unbalanced odd loose cycles of high triples. Balanced incidence components can be mixed in freely.
3. At planar girth >=7 and external rank <=2, additive factor two holds for arbitrary mixtures of marked trees, bare chordless cycles, and full sun cycles (one private marked leaf on every cycle vertex). No residue or size restrictions.

## 1. Connected bonus-group certificate

Let G be planar of girth >=7 and X nonempty. Use C_v=N_G[v] intersect X, J the distance-two conflict graph, k=rho_X=alpha(J), gamma=gamma_X, and L the maximum two-limited cardinality. A two-limited set has triangle-free planar conflict minor, so L<=3k-1 by Steinberg–Tovey's strict independence bound; see the preceding [flexible-slot paper](flexible-slot-matching-agent18.md), Section 1.

Suppose pairwise disjoint nonempty slots A_1,...,A_u subset X are such that for every simultaneous choice a_i in A_i the complement of the chosen marks can be covered by at most h centers. Write W'=2h+u (not necessarily the minimum weighted cover cost W). Form H on slots, joining i,j when some representatives of the two slots conflict in G.

Let B_1,...,B_g be pairwise disjoint nonempty groups of slot indices, each inducing a connected graph H[B_j]. Within the union of slots of each group choose a witness set T_j of at least three marks, and suppose the union of all T_j is two-limited. Then

    2 gamma <= 4k-1+(W'-L)-g.                                   (1)

In particular gamma<=2k-1 whenever g>=W'-L. A flexible slot of >=3 allowed marks is a one-slot group. A fixed uncovered conflict path on three vertices is a three-slot group, provided its three marks are two-limited.

Proof. Choose a maximum matching of H, size m, deficiency s=u-2m. Matched slots can choose representatives realizing the conflict independently for each matching edge, and unmatched slots choose arbitrary representatives. Cover the complement by h centers, matched pairs by m centers, unmatched marks singly. Thus gamma<=(W'+s)/2.

Choose a Tutte–Berge barrier S subset V(H) with o(H-S)-|S|=s. At most |S| groups meet S by disjointness. Every intact group lies wholly in one component of H-S by its connectivity. In a component containing t>=1 intact groups, their witness union is two-limited, has >=3t distinct marks, and thus packs at least t+1 by strict triangle-free planar independence. An odd component containing no intact group packs at least one arbitrary slot representative; an even component of that kind need contribute nothing. Across distinct components all these marks are compatible by definition of H. Therefore k>=o(H-S)+g-|S|=s+g. Substitute s<=k-g and L<=3k-1 into the cover estimate to obtain (1). QED.

The choice of W' need not be optimal. A higher weighted cost may be advantageous when it creates more bonus groups than the added cost.

## 2. Arbitrary-rank pseudoforest overlap theorem

Call a neighborhood row high if its marked rank is >=3. Keep the row labels even for equal sets. Suppose each mark belongs to at most two high rows, and construct the overlap multigraph K whose vertices are high rows, with one edge for each mark belonging to exactly two rows (parallel edges allowed; no loops). Suppose every connected component of K is a tree or has exactly one cycle, i.e. K is a pseudoforest. There are no restrictions on how rank-two conflicts connect the components, on the ranks of the original high rows, or on whether centers are marked.

**Theorem.** Under these hypotheses, gamma_X<=2 rho_X-1 at planar girth >=7. One may additionally include disjoint ground-set components of high-row incidence for which weighted-cover/two-limited equality is already known, e.g. balanced incidence components, as long as no high row crosses the component partition.

The proof is a reduction of the high-row set system, not a deletion of vertices from the ambient graph. Thus every conflict through a discarded mark is retained for H and for the final packing.

### Two-private peeling

For a ground set Z of marks, let its active rows be the original high rows restricted to Z with residual rank >=3. Let W(Z) be the minimum cost of a cover using active rows at cost two and singleton marks at cost one, and L(Z) the maximum cardinality of a two-limited subset of Z. Rows of residual rank <=2 are irrelevant to both optima. Every original rank<=2 row remains irrelevant under restriction.

If an active row C contains at least two private marks (belonging to no other active row), put Z'=Z minus C. Then

    W(Z)=2+W(Z'),  L(Z)=2+L(Z').                                (2)

For the upper bound on W, add C to a residual optimum. For the reverse, any optimal cover of Z either uses C or covers its two private marks singly. Remove cost at least two and restrict the remaining cover to Z'. A row that becomes rank <=2 can be replaced by singleton marks at no greater cost. For L, a two-limited set meets C in at most two marks; conversely choose the two private marks together with an optimum on Z'. No other active row contains a private mark, and small rows impose no restriction. This proves (2). The gap W-L is preserved. Any slot/group data on Z' lifts by adding the original center of C as a fixed cover center, increasing W' by two, decreasing neither slot sizes nor group count. Witness marks still have exactly their original conflicts and are two-limited relative to the original rows because they all belong to Z'.

Repeatedly peel any active row with two private marks, remove all its marks, and drop newly small rows. At every step the overlap multigraph of active rows is a subgraph of the original pseudoforest: each remaining overlap edge was an original shared mark, and row/mark deletion never creates a new shared mark. When no peel is possible, an active row of overlap degree 0 or 1 would have at least two private marks, contradiction. Thus every nonempty residual overlap component has minimum degree >=2 and is a pseudoforest, hence is a cycle (including a possible two-vertex parallel-edge cycle). Each active row has overlap degree two and rank >=3, hence at least one private mark; absence of further peels implies exactly one private mark and residual rank three. Any residual mark in no active row is a singleton slot and adds one to both W and L.

The reduced high-row components are therefore **loose cycles of triples**, with rows E_i={a_i,a_(i+1),b_i} cyclically indexed, all a_i,b_i distinct (for a two-row cycle use its two parallel shared marks as a_0,a_1). No assumption is made that the physical host is a cycle: the notation describes the high-row incidence.

### Exact odd-cycle payment

In a loose cycle of l>=2 rows, the largest disjoint triple family has size floor(l/2). The minimum hitting set of the triples has size ceil(l/2): each mark hits at most two rows and matching adjacent pairs of rows plus one leftover gives the bound. For a triple hypergraph W=n-nu and L=n-tau, with nu its matching size and tau its transversal size (see [gap-one and P4](gap-one-and-p4-agent18.md), Section 2; maximal disjoint subfamily bounds every weighted gain). Here n=2l. Thus the local gap is zero for even l and one for odd l.

For an even cycle choose a maximum disjoint triple family and singleton slots for its uncovered marks; no bonus group is needed. For an odd cycle l=2q+1>=3 choose q disjoint triples E_1,E_3,...,E_(2q-1), with indices 0,...,2q. Rows E_(2q) and E_0 are consecutive unchosen rows. The marks a_0,b_(2q),b_0 are uncovered, form a connected conflict path via a_0, and are two-limited: each active row contains at most two of them, as do all other original rows restricted to the residual. They give a three-singleton-slot bonus group. (If some additional rank-two conflict joins the two private marks, the three would be a clique of the actual conflict graph, which is impossible for a two-limited set at girth >=7; connectivity alone suffices.) The cover is weighted-optimal and pays the one gap unit.

Do this independently in all residual high-row components. Their witness sets form a two-limited union, since active rows do not cross components, and small rows impose no constraint. Add fixed singleton slots for marks in no active row, and lift all peeled centers by (2). Then W'=W(X), g=W-L, and the bonus-group lemma proves the theorem. Arbitrary other balanced high-incidence components can be treated by choosing an optimum fixed cover with W=L. QED.

This is strictly beyond the equality case of [Agent41's two-limited certificate](two-limited-certificate-agent41.md): odd loose cycles have W-L=1 and do not admit that certificate. It includes all of Agent41's loose-cycle counterexamples with arbitrary additional rank-two conflict edges and any number of odd components. In fact the theorem only needs the *residual* row-overlap graph after two-private peeling to be a pseudoforest with at most two row memberships per mark. The stated original pseudoforest condition is a simple hereditary sufficient condition for that outcome.

## 3. Full marked sun cycles mixed with arbitrary marked trees and cycles

Assume every original external vertex has at most two marked neighbors. Then all high rows are centered at marks and contained in their marked connected components, so W and L are componentwise additive. The [tree and bare-cycle slot theorem](flexible-slot-matching-agent18.md) already handles tree components and bare cycles. We add full sun components: a chordless cycle C_l, l>=7, with exactly one marked leaf p_i attached at every cycle vertex i, and no other marks in the component. External centers/edges may be arbitrarily numerous subject to the ambient hypotheses.

Write l=3q+r, r=0,1,2. Leaf rows have rank two, so all high rows are the sets {i-1,i,i+1,p_i}. The exact local optima are

    W_Y = l + ceil(l/3),   L_Y = l + floor(l/3)=l+q.             (3)

Indeed if F is a set of selected cycle centers, the weighted cover cost with uncovered singletons is l+|F|+u_cyc, because every chosen center covers its own leaf and u_cyc cycle vertices are uncovered. We have l<=3|F|+u_cyc, hence |F|+u_cyc>=ceil(l/3), and a cycle dominating set of ceil(l/3) centers attains this. For L, a maximum two-limited set can include every leaf: a missing leaf belongs to only one high row, so add it or replace one selected cycle mark in that row if saturated. Iteration never removes another leaf. With all leaves selected, selected cycle vertices must have cyclic spacing >=3, hence maximum q; choose q equally spaced with final gap >=3. This proves (3).

If r=0 use an optimum weighted cover and fixed singleton slots, no gap.

If r=1, leave cycle vertex 0 uncovered and tile the remaining 3q cycle vertices by q consecutive triples centered at their middles. If r=2, leave cycle vertices 0 and 4 uncovered; the two remaining arcs contain 3 and 3(q-1) vertices, both multiples of three, and l>=8 ensures each arc has at least three vertices. Tile both arcs by q triples in total. In either case choose the q cycle centers of these triples. The uncovered marks are the r uncovered cycle vertices and all l-q leaves whose roots were not chosen centers. Let each be a fixed singleton slot. The weighted cost of this cover data is

    W'_Y=2q+(l-q)+r=l+q+r,   W'_Y-L_Y=r.                         (4)

For each uncovered cycle vertex v, the two leaves p_(v-1), p_(v+1) are uncovered: their roots are the ends of the adjacent length-multiple-of-three arcs, not chosen triple middles. The three singleton slots {v,p_(v-1),p_(v+1)} form a connected group. These groups are disjoint, and their witness union is two-limited. For r=2 the two uncovered cycle vertices have cyclic separation at least four in both directions. Thus every high row contains at most one uncovered cycle vertex and at most its own leaf; small rows impose no constraint. There are exactly r groups, paying (4). In particular when r=2 this intentionally uses a cover whose weighted cost is one larger than W_Y, but the two groups pay both the original gap and the extra cost.

Combine these data with the fixed balanced/tree cover data and flexible slots of bare cycles. All witnesses across marked components are two-limited because external ranks are <=2. The global h,u and W' are sums of the local choices, and g>=W'-L by (3), (4) and the earlier bare-cycle proof. Apply (1). QED.

## 4. General gap bound and remaining frontier

For any ordinary marked graph G[X] with external rank <=2, its local weighted cover is exactly the Roman domination number of G[X] (assign value 2 to selected centers, 1 to uncovered marks, 0 to the rest), and L is its two-limited packing number. This duality is independently studied by Bachtler, Krumke, Weiß, *A dual view of Roman Domination: The 2-limited packing problem*, arXiv:2601.19748v2 (10 February 2026); their tree equality is also implied by the classical balanced-matrix theorem.

Adding a single edge to a marked graph never increases W and decreases L by at most one. For the latter, only the neighborhoods of the edge endpoints u,v gain a mark. If only one constraint is violated, remove the newly added neighbor from an optimum old two-limited set; if both are violated then both u,v were selected, and removing either fixes both. Starting from a spanning forest, W=L, so

    W-L <= |E(G[X])|-|X|+number_of_components(G[X]).             (5)

In particular every marked unicyclic component has local gap at most one. If it has gap one, deleting any edge of its unique cycle yields forest optima both equal to the original W and to L+1. This bound alone does not pay the gap. A universal simple three-choice slot theorem for arbitrary unicyclic components is false, and full suns of length 2 mod 3 even require a nonoptimal weighted-cover choice for the displayed group method. A concrete diagnostic example is C8 with one leaf at each of cycle vertices 3,4,6,7: its W=8, L=7; no optimal uncovered set admits three independently interchangeable choices in a single slot with all other uncovered marks fixed. The connected-group method can handle that example (choose the two centers whose uncovered set is {1,5,leaf at 4,leaf at 6}, using group {5,leaf at 4,leaf at 6}), but this is not yet a theorem for every partial sun or arbitrary unicyclic attachment. Subsequent extension: [Agent21's partial-sun theorem](partial-sun-agent21.md) handles every leaf-only decoration (including arbitrary multiplicities), and gives zero gap whenever a cycle root has two pendant leaves, even with arbitrary other tree attachments. [Agent21's rooted transfer](unicyclic-rooted-transfer-agent21.md) now removes the longer-attachment restriction, proving additive two for all marked pseudoforests at external rank <=2 by ternary cycle elimination and lifted bonus seams. The unrestricted arbitrary-target girth-seven/eight problem and original Q4.1 remain open. No original solution count is changed.
