# Fully paged cores: exact realizability and polynomial recognition

Agent34, 2026-12-02. Analytic extension of [the paged-cycle theorem](paged-cycle-szf-agent34.md) and [the general graphic row criterion](circuit-flat-polarity-agent50.md). Independent review and priority checking pending.

## Theorem

Let H be any finite simple graph, including disconnected graphs and bridges. For each edge e retain e and attach t_e >= 1 private, internally vertex-disjoint paths between its endpoints, each of arbitrary length at least two. Write G for the resulting graph. An edge e of H is *eligible* if t_e=1 and e belongs to exactly one induced cycle of H.

Then the graphic matroid M(G) is SZF-realizable **if and only if every induced cycle of H contains an eligible edge**.

In particular, the answer for uniform t=1 is exactly that every induced cycle has a private edge; for uniform t>=2 the answer is exactly that H is a forest. A one-page-per-edge expansion of K4 is nonrealizable, even though its ten mandatory projected circuits fit its twelve series classes. For an outerplanar H, it is not enough for H itself to have a realizable matroid: a central triangle with a triangle on each side has no private edge, so its uniform one-page expansion fails. All lengths are immaterial. The theorem covers arbitrary cores, not only cycles, cactus graphs or 2-trees.

## 1. Compressed circuits

On the label set consisting of retained edges e and page labels x in L_e, the compressed graphic model is a multigraph obtained from H by giving e the parallel class {e} union L_e. All edges on an individual added path are series. For nonbridge e, its retained edge and all its pages are distinct series classes: the retained edge belongs to a core cycle, and each individual page belongs to its own page cycle with e. No classes over different edges can merge, since the page circuits distinguish them. For bridge e with t_e>=2, the classes are again distinct, since the page circuits distinguish different pages and the retained edge. For a bridge with t_e=1, the whole book is a single cycle and all its edges form one series class. This is the only exceptional identification.

The induced cycles of G are precisely the induced cycles C of H, and each page together with its own retained edge. Indeed, any cycle traversing a page must use its whole path, as internal vertices have degree two. Unless the cycle is exactly that path plus the retained edge, the latter is a chord. Core-only induced cycles are unchanged. Thus the mandatory rows on the actual series quotient are the core cycles C and the pairs {e,x}, with the bridge/single-page pairs compressed to singletons.

We use the graphic row criterion: a symmetric binary neighborhood matrix on the series quotient realizes M(G) exactly when all rows are cyclic sets (unions of circuits) and every projected induced cycle occurs as a row. The necessity is the first-force argument from a circuit-flat minus one edge; the sufficiency is induction by splitting a cycle along a chord. In any symmetric matrix with mandatory rows, choose a representative r_D for each distinct mandatory row D. These representatives are distinct, and for every label u,
    
    {r_D : u in D} subset R_u.

In particular |R_u| is at least the number of mandatory rows containing u. This holds even with loops in the realizing graph.

## 2. Necessity

Fix a core induced cycle C, and let u be a representative of its mandatory row, so R_u=C (only nonbridge core labels). Every label u of the entire quotient belongs to at least one mandatory projected page row D, of size at most two. This assertion includes isolated cyclic book blocks and the singleton exceptional classes. By symmetry, r_D lies in R_u=C. Put e=r_D; this is a nonbridge core label of C. Since its row is D, its size is at most two. But e belongs to t_e distinct mandatory page pairs and c_e distinct induced core cycles, where c_e is the number of induced cycles of H containing e. Therefore

    2 >= |R_e| >= t_e+c_e >= 2.

As both terms on the right are positive, t_e=c_e=1. Hence C contains an eligible edge. This direct support argument is stronger than global row-count or Hall-capacity tests. It does not assume that realizability is hereditary under direct summands; a representative u could have belonged to any component of the graph.

## 3. Sufficiency

For each induced cycle C choose an eligible private edge p_C, and let x_C be its unique page. The p_C are distinct, and C contains no p_D for D different from C. Set

    R_(p_C) = {p_C,x_C},
    R_(x_C) = C.

Define the substituted circuit C'=(C minus {p_C}) union {x_C}. For every nonbridge core edge e not chosen as a pivot, set

    R_e = union of C' over all induced C containing e, union L_e.

Every nonbridge e lies in some induced cycle: a shortest cycle containing it is induced. Each C' in this union is a circuit containing e in the parallel multigraph. Consequently R_e is cyclic, being the union of those circuits and the page pairs {e,y} for y in L_e. For every page y over an unchosen edge e, set R_y={e,y}. For bridge edges e handle the disjoint book block separately: if t_e=1, set both R_e and R_x to {e,x}; if t_e>=2, set R_e=L_e and each R_y={e,y}. The bridge row L_e is cyclic when it has at least two parallel labels.

The matrix is symmetric. Two unchosen nonbridge core labels are adjacent exactly when they share an induced core cycle. A chosen page x_C is adjacent precisely to the core labels of C; these consist of its own pivot p_C and unchosen core edges. The pivot p_C has a loop and its own page neighbor and no other adjacency. All other pages have loops and their own retained edge neighbor. Bridge books are disjoint. The exceptional two identical bridge rows compress consistently, or can simply be expanded directly.

Every required C occurs as R_(x_C), and every page pair as the corresponding page row except a pivot pair, which is R_(p_C). All rows are cyclic, so the criterion proves realizability. Expand labels to original path edges by identical rows and columns. This gives an explicit realizing graph with the original ground set.

## 4. Polynomial recognition without induced-cycle enumeration

Let mu=|E(H)|-|V(H)|+c(H), where c(H) counts connected components including isolated vertices. Induced cycles span the binary cycle space by chord splitting. Distinct induced cycles that each possess an eligible edge are linearly independent: the chosen private edge of each such cycle appears in no other cycle in the family. Let A be the set of distinct induced cycles discovered through eligible edges. Then

    every induced cycle has an eligible edge  iff  |A|=mu.

Indeed, the forward implication is the spanning and independence argument. Conversely, if |A|=mu, A is a basis. Any other induced cycle avoids all chosen private edges, so its expression in this basis has every coefficient zero, impossible for a nonempty cycle.

For every edge e=uv with t_e=1, search for a shortest u-v path P in H-e. If none exists, e is a bridge and is ineligible. Otherwise P is induced in H-e. The only possible chord of the resulting cycle in H would be an edge between nonconsecutive path vertices other than uv; such an edge would contradict shortestness. We claim e belongs to a unique induced cycle iff deletion of each interior vertex w of P separately disconnects u from v in H-e. If an interior w can be avoided, a shortest avoiding path gives a different induced cycle. Conversely, any different induced u-v path must omit some interior vertex of P. If it contained all vertices of P, their edges would constitute a u-v path as a subgraph of that induced path, forcing equality. This proves the claim.

Thus ordinary BFS, repeated after each interior-vertex deletion, identifies each eligible edge and its unique induced cycle in O(n(n+m)) time per edge. Deduplicate cycle edge sets, compare |A| to mu, and either construct the matrix above or return failure. This gives deterministic polynomial recognition in O(mn(n+m)) basic graph-search time plus polynomial sorting/output time. No exponential enumeration of induced cycles is required. A standard block-cut decomposition of H-e can replace the individual deletion searches by one separation analysis, but the simpler bound suffices here.

For t=1 uniform, an equivalent criterion is that the induced cycles form a binary cycle-space basis in which each basis member has an edge absent from every other member. Merely having a cycle basis of induced cycles is insufficient: each member must have a private edge with respect to the entire induced-cycle family.

## 5. Diagnostics and scope

[Standard-library replay](../sims/fully-paged-core-agent34.py): all 1,099 labeled simple cores on 1..5 vertices and all t_e in {1,2} (59,809 configurations). Directly enumerate induced cycles by vertex subsets and compare the private-edge/independent-count algorithm; for all positive cases verify symmetric rows, mandatory rows and cyclicity by testing connectivity after deleting each selected parallel edge. For negative cases identify a core cycle violating the incidence-capacity condition. PASS 22,123 positive and 37,686 negative configurations. Independently test literal graphic closure versus literal skew closure for every edge subset of 198 small positive expanded graphs, including unequal page lengths and bridge books with three pages; 558,100 comparisons PASS. The negative cases are excluded analytically, not merely by failure to find matrices.

This extends the earlier exact paged-cycle result to every fully paged simple core. The mixed zero-page case and general graphic/binary realizability remain open. Source Hall–Pfeil–Taylor arXiv:2611.15741v1 and prior Agent50 graphic row criterion; source rendering limitation and preliminary priority scope as in [the earlier manuscript](paged-cycle-szf-agent34.md). No broad original-solution count increment.
