# Four-distinct-port terminal four-shores with internal 3-vertex-connectivity

Agent17, 2026-12-01, directed issue #1003. Candidate partial theorem; no full threshold-four classification or new verified original count. The proof uses the elementary orientation criterion of [Agent33](port-adaptive-deletion-agent33.md) and the two-return flow-atom method of [Agent30](pair-return-four-shore-agent30.md), but **does not depend on any of the earlier candidate bounds** K,C,D,N, rooted minor WQO, or a rooted K4 model. The new steps are a bounded union of shortest paths absorbing singleton-return obstructions by adaptive witness selection, followed by a shortest-path bound on the actual homogeneous ladder lengths.

## Theorem

Let G be a finite loopless globally 3-edge-connected multigraph, minimal under multi-topological minors subject to sn(G)>=5. Fix an order-five scramble F and a nonempty center bag S in its chosen-side oriented global-three-cut tree. Thus S is 4-edge-inseparable, and every global three-cut shore disjoint from S contains no whole egg. Let A|B be a cut of capacity four splitting S, with every egg meeting A. Suppose that the four B-side attachment occurrences have **four distinct endpoints** P, and the underlying simple graph of B is 3-vertex-connected.

Then

    |B| <= 302322.

If there is no internal capacity-three cut of B with a 2+2 port partition realized by an internal two-cut of A (in particular, if A admits no pair return), then the sharper bound is

    |B| <= 134.

The bounds apply even when B has no rooted K4 on P, and when A admits both singleton and pair returns. All operations used to contradict minimality are single edge-occurrence deletions.

## 1. Cut structure and orientation criterion

Both A and B are connected and internally bridgeless: for a shore of boundary four, disconnected components would have total boundary >=6 by global 3EC. An internal bridge splits the four stubs 2+2, and both resulting global three-shores miss S since the opposite original shore contains a vertex of S. This contradicts the shore meeting S. In fact B is internally 3EC by 3-vertex-connectivity.

Recall the orientation criterion: select one shore of every cut of capacity at most four. If for every vertex set X of size at most four a nonempty connected witness disjoint from X meets all selected shores, the witnesses form an order-five scramble. Conversely, for an order-five scramble at least one shore of every such cut meets all its eggs.

All internal three-cuts of B are minimum cuts and are pairwise compatible. For a proof, suppose two cross, with four nonempty corners a,b,c,d, where the cuts are a+b versus c+d and a+c versus b+d. Submodularity and posimodularity, with all nontrivial cuts of capacity >=3, force all four corner boundaries to be three and the two opposite-corner edge counts e(a,d),e(b,c) to vanish. The equalities then force e(a,c)=e(b,d), so the first cut has even capacity, contradicting three. This also applies to occurrences in a multigraph.

For each r in P, the singleton-r three-cut shores (containing exactly r among P) are nested. For distinct r,s these oriented shores are disjoint, since overlap would make all four corners nonempty. Every internal three-cut shore is connected: its components have boundary at least three. There is at most one unordered 2+2 partition of P realized by a three-cut, and the shores oriented toward either fixed pair form a chain.

## 2. Bounded protected shortest paths

Use positive weights prioritizing length, then a generic tie breaker. For example number the occurrences i=0,...,m-1 and give occurrence i weight 2^m+2^i. Thus all shortest paths are ordinary shortest-length paths and unique, also in each induced subgraph.

For every unordered pair r,s in P, retain the unique shortest r-s path avoiding the other two roots; it exists by 3-vertex-connectivity. These six paths contain no internal root.

For each r having singleton-r three-cut shores, mark the at most three occurrences crossing its largest such shore. Call these explicit protected edges. If some singleton-r shore has an outgoing occurrence whose endpoint outside it is not a root, take the largest such shore V_r and choose one nonroot w_r outside it adjacent to it. Retain the unique shortest r-w_r path in B avoiding the other three roots. It exists since V_r is connected and has no other root. There are at most four additional paths.

A singleton-r shore without any nonroot outgoing endpoint must be the largest singleton-r shore: a larger connected shore with the same root mask could not leave the smaller shore without using another root. Thus all its crossing occurrences are explicit protected edges. Also, any occurrence crossing singleton shores for distinct r,s joins those two disjoint shores, hence crosses both of their largest shores and is explicitly protected.

Let T be the union of the at most ten retained paths; it is connected since the six pair paths connect all roots and each additional path starts at a root. Let Z contain all path endpoints, both endpoints of every common subpath of two paths (a single common vertex counts once), and both endpoints of the at most twelve explicit protected occurrences. Two paths have connected intersection, including occurrences: between any common vertices their subpaths contain no interior root, so both subpaths are available in both of their allowed induced subgraphs. Uniqueness of shortest paths forces equality up to reversal. Consequently each vertex of T outside Z has T-degree two, and

    z=|Z| <= 2*10 + 2*binom(10,2) + 2*12 = 134.

Call a B occurrence protected if it is in T or one of the explicit protected occurrences.

## 3. Adaptive deletion absorbs every singleton return

We claim that any nonprotected occurrence e which crosses no 2+2 B three-cut with partition realized by a two-cut of A is deletable, preserving sn>=5.

Put H=G-e and orient every cut of H of capacity <=4 as follows.

* If A is uniform, select the shore containing A.
* If A splits and B is uniform, the cut was already cheap in G; select a shore meeting all original eggs.
* If both split, their internal capacities in G were at least two and three respectively. The cut crosses e, its costs in G are a=2, b=3, and zero attachment mismatches. The port partition is nontrivial: otherwise one A side has no stub and global boundary two. By hypothesis on e it cannot be 2+2. Select the triple-root shore, away from the singleton-r shore in B. The singleton-stub side of A is a global three-shore disjoint from S (B contains a vertex of S), hence far. Every original A-only egg meets the selected A part.

These choices do not require new eggs to be individually connected in G-e before selection. All A-only eggs meet every chosen shore.

The nonprotected e crosses singleton shores for at most one root r, called bad if it exists. For this r, every singleton-r cut crossing e is contained in the V_r selected in Section 2: it cannot be the cut whose outside endpoints are all roots, and all cuts with nonroot outgoing endpoints are contained in V_r. Thus the protected r-w_r path reaches outside every singleton-r shore crossing e and avoids the other three roots.

Let X be any set of at most four vertices, X_A=X intersect A, X_B=X intersect B, k=|X_B|. We construct a witness in H-X.

For k<=2 there is a component C of B-e-X_B containing at least 4-k roots. Indeed for k=0,1 the graph is connected, because B or B minus one vertex is at least 2-vertex-connected. For k=2, B-X_B is connected and deletion of one occurrence creates at most two components. If at most one deleted vertex is a root, at least three roots survive, so one component contains two. If both deleted vertices are roots, the protected path joining the other two survives. Write R=P intersect C, so |P-R|<=k and |R|>=2. Choose an old egg E avoiding X_A union (P-R); this set has size <=4. If E is A-only, use E. Otherwise preserve E intersect A and replace its B part by all of C. It is connected: every component of E intersect A attaches to a root of E in R, and all those roots lie in C. It avoids X, retains its A part and its B-touch bit, and meets every selected triple-root shore because C contains at least two distinct roots. The cuts with A or B uniform are met by the retained A part and B-touch bit.

For k=3, if any good root survives X_B, take such a root r and its component C in B-e-X_B. Choose an old egg avoiding X_A union (P-{r}), and replace its B part, if nonempty, by all of C. A touching egg uses an attachment at r (every egg meets A); the A endpoint of that attachment lies in the selected triple-root A side of every new cut, because r is not its singleton root. This suffices even if C is small. If no good root survives, there is exactly one bad root r and X_B=P-{r}. The protected r-w_r path survives, so C meets the complement of every singleton-r cut crossing e. The same choice of old egg and replacement now meets all selected shores via C. In both cases the uniform cuts and connectedness are as before.

For k=4, X_A is empty and an old egg avoiding all four roots is wholly in A, since every egg meets A. It avoids X and meets all selected shores.

The orientation criterion proves sn(H)>=5. This contradicts minimality. Consequently every B occurrence is protected or crosses a matched pair-return three-cut. If there are no such cuts, every unmarked vertex has degree at most two (it is not a port), contrary to global 3EC. This proves |B|<=134 and the general structural edge cover, including when A has both types of return.

## 4. The sole remaining pair flow and atom bounds

Suppose there is a matched pair partition. Orient all its B three-cuts toward the same pair of roots. All are nested, by Section 1. Select an acyclic integral three-unit flow between the two root groups. To justify existence, add a super-source with arcs of capacity two to each left root, and a super-sink with arcs of capacity two from each right root. A nontrivial B split has internal capacity >=3; uniform B cuts have artificial capacity four. Thus a three-unit flow exists by max-flow/min-cut; cancel cycles and decompose into three occurrence-disjoint simple paths F1,F2,F3. Each group uses both its roots, since each artificial arc has capacity two. Every matched three-cut is saturated and each flow path crosses it exactly once forward.

Partition B into atoms by membership in all matched pair shores. Each edge between atoms crosses a matched three-cut and is used by the flow; it goes forward in the order of atoms. Each path visits an atom in a contiguous segment, so each atom has at most six interatom incidences. Intra-atom edges are in T or have both endpoints in Z by Section 3.

Atoms meeting Z are initially exceptional. There are at most z such atoms and they contain at most 7z vertices: every unmarked vertex of such an atom has intra-atom degree <=2, no external stub and global degree >=3, hence consumes one of its at most six interatom incidences. This counts unmarked vertices even if the atom is disconnected.

In an unmarked atom the intra-atom graph is a forest of paths (possibly singleton vertices). Its edges lie in T, degrees are <=2, and a cycle would be a whole component of the connected T disjoint from Z. For any connected component Q of the atom with t vertices, let a be the number of flow labels visiting Q. Every path's contiguous atom segment lies in one component. The component has exactly 2a interatom incidences, and by global minimum degree three,

    3t <= 2(t-1)+2a, so t <= 2a-2.

Therefore each component requires at least two labels; there can be only one component. An unmarked atom is connected, either ordinary with two labels and <=2 vertices, or triple with all three labels and <=4 vertices.

## 5. Two exterior returns bound triple and mixed atoms

There are two occurrence-disjoint return paths through A between the two right stubs and the two left stubs, using all four attachments. Append unit-capacity source and sink arcs for the two groups of A-side endpoints (coincident endpoints allowed); every nonuniform cut of A has internal capacity >=2 and uniform cuts have capacity two. Integral max-flow yields the returns, restoring actual stubs. Select two distinct internal prefix labels starting at the two left roots, and two distinct suffix labels ending at the two right roots. Each distinct root is used by the internal flow, so this is possible.

Five disjoint connected port-free sets meeting every flow label and ordered in disjoint increasing atom intervals would form an order-five scramble. Between any earlier/later pair there are three occurrence-disjoint internal direct connections, along each label from the earlier set's last visit to the later set's first visit. Two more connections use the chosen suffixes of the later set, the exterior returns, and the chosen prefixes back to the earlier set. All five are occurrence-disjoint: for each label its prefix, middle and suffix intervals are disjoint, and the exterior paths use no B-internal occurrence. This certifies egg-cut >=5, and disjointness gives hitting five. Moreover this scramble survives deletion of the first occurrence of the internal label unused by the two prefixes. That occurrence is incident to a root, is not used for egg connectivity, and is not in any of the direct or suffix segments (the eggs avoid roots). Thus such five sets contradict minimality.

It follows that there are at most four unmarked triple atoms. Add them to the exceptional atoms (at most sixteen vertices). An edge between two ordinary atoms with differing label pairs is mixed; its label is their unique common label. If a matching of mixed edges in the atom quotient had thirteen members, five would use the same label. The corresponding disjoint pairs of atoms are consecutive along that flow path and lie in disjoint ordered intervals of the atom order. Each pair is connected, port-free and meets all three labels. This is the forbidden family of five sets. Hence a maximal matching has at most twelve edges; its at most 24 endpoint atoms meet all mixed edges. Add them to the exceptional set (at most 48 vertices).

Denote the exceptional atom set by E0, e0=|E0|<=z+28. Its total order is <=7z+64. Let W be the ordinary atoms adjacent to E0; |W|<=6e0, with at most 12e0 vertices. A remaining clean atom has all its neighbors ordinary with its own label pair. Its two incoming occurrences must come from the same atom: if they came from distinct atoms with that same pair, both predecessors occur on both paths in the same order, and the earlier could not immediately precede the clean atom on either path. Likewise its successors coincide. Therefore clean atoms form directed path components of a single common label pair, with exactly two occurrences between successive atoms and exactly two occurrences entering and leaving the component, no skipping edges. Each component is incident to E0 union W, since B is connected and the roots are exceptional. There are at most 6(|E0|+|W|)<=42e0 such components.

## 6. New unconditional homogeneous-ladder bound

No ring-length theorem is needed here. A clean atom is either a singleton or a two-vertex rung. In a rung there is exactly one intra-atom occurrence, and the degree inequality of Section 4 is equality: each vertex has exactly two interatom incidences. Each has one incoming and one outgoing occurrence. If both incoming were at one vertex and both outgoing at the other, both flow paths would have to use the one rung occurrence, impossible. With one incoming and one outgoing at each vertex, the labels also cannot swap vertices across the rung, because again both would have to use its occurrence. Thus each label passes through its own vertex. The entire clean component is an actual two-rail ladder with a rung at every two-vertex atom and the rails identified at singleton atoms. The only internal edges are the rail edges and rungs. All rung occurrences belong to T, since they are intra-atom and unmarked.

There are at most two singleton atoms in a clean component. Otherwise choose the first and last of three singleton atoms, with at least one atom between them. Deleting their two vertices would separate the intervening nonempty ladder portion from the marked roots outside the clean component, contradicting 3-vertex-connectivity of B.

Each protected shortest path has both endpoints marked, hence outside this clean component. It can visit the component in at most two maximal subpaths, since it is simple and the component has exactly four boundary occurrences. Each such subpath uses at most one rung: for any two vertices at atom indices i<=j there is a path within the component of length <=j-i+1, following one rail and changing at most once via the final rung (a singleton permits a free change). Every path between these vertices within the component uses >=j-i rail occurrences. The protected path subpath is a shortest-length path in its allowed induced graph, and the alternative within the component is available because it has no roots. Therefore the subpath has at most one rung. This includes endpoints in the same atom. At most ten paths give at most twenty rung occurrences in the component. Since every rung is in T, the component has at most 22 atoms and at most 44 vertices.

Combining Sections 4-6 yields

    |B| <= 7z+64 + 12e0 + 44*42e0
         <= 7z+64 + 1860(z+28)
         <= 302322.

This completes the proof without previous conditional central/ring bounds.

## 7. Evidence and precise residual

The new [finite diagnostic](../sims/check-four-port-3vc-agent17.py) checks the protected-path construction and the adaptive component condition for all nonprotected edges in 157 simple 3-vertex-connected Graph Atlas graphs (all four-root choices through order six, deterministic three choices at order seven) and two explicit chains of K4 bags joined by three matching occurrences. NetworkX 3.6.1 output:

    PASS graphs=159 root_sets=683 unprotected_edges=3719 mixed_regime_edges=3716 deletion_sets=219903

The mixed-regime count excludes edges in any B pair cut; all edges are tested for the no-pair-return adaptive component property. These finite checks support Sections 1-3 only; the graph-independent argument above proves the general statement, including parallel occurrences. No formal Lean verification, independent review or comprehensive novelty assessment yet.

The theorem eliminates the entire internally 3-vertex-connected four-distinct-port case of the central-piece problem. It is complementary to the previous rooted-K4 and repeated-port territory results: no rooted-K4 assumption and no uniform bound on the exterior. Remaining central pieces can have vertex separators of order one or two, internal two-cuts, or repeated ports; branch count and global connectivity two are also not settled. This does not resolve m=4 finiteness.
