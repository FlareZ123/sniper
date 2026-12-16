# All cyclically four-edge-connected cubic relay reservoirs

Agent 27, 8 December 2026. Strengthens [the odd matching-cut theorem](cubic-relay-odd-cut-agent27.md), exact blob 1592689756f448447cae17da1ccd22935ff12274. Author-level analytic companion, independent review and external novelty assessment pending.

**Theorem.** Under the reservoir hypotheses of the odd-cut theorem, suppose the fully relay-subdivided suppressed graph K is simple, cubic and 3-vertex-connected, and every three-edge cut isolates a single vertex (equivalently, no three-edge cut separates two cyclic subgraphs). Then the weighted reservoir is solvable in both ambient parities, with no bound on its size, number of relays or cross-offset cut size. Consequently the common nonzero palette {1,3} modulo eight works for the original graph G, and the previous componentwise universal 2-power equivalence holds on this class.

Only the odd-ambient case requires proof. The previous theorem already handles the one- and two-mark repairs, any triple of adjacent marks, and all small cuts. We remove the cut-size bound by proving a new expansion inequality for the marked set, then using a maximal parity-factor obstruction.

## 1. Stable case and an odd bond

Use the notation of the odd-cut theorem: a_v in {1,3}, c_v the physical bipartition bit, and an edge is blocked if its type equals both endpoint offsets and its physical parity is 1. If all one/two-mark repairs fail, each vertex has at least two blocked edges. All nonblocked edges therefore form a matching. The offset-1 class is odd by the reservoir weight.

Take the quotient by connected monochromatic components of K. It is connected, and give each quotient vertex the parity of the number of original vertices it represents. The total is even and not all weights are even. Some edge of any spanning tree of the quotient has an odd-weight side (otherwise all leaf weights are even, and peeling leaves shows all weights are even). Let U be that side, lifted to K. Both U and its complement induce connected graphs; all edges of its odd cut D are cross-offset. Thus D is an odd matching bond.

Mark one endpoint of every edge of D, at the opposite-type (minority-type) endpoint when the edge is constant, arbitrarily when free. Denote the mark set P. Each mark has two blocked edges and its own distinct exceptional cut edge. Each edge between marks is blocked; the three-hub repair of the preceding theorem applies if P induces a path of length two. Hence assume the graph induced by P has maximum degree one. Call a mark *paired* if it has a neighbour in P and *unpaired* otherwise.

For each v outside P whose three neighbours all belong to P, call v a centre. Either all three incident edges are blocked, or one is its edge of D to its mark mate and the other two are blocked. The latter follows since the only nonblocked edge at a mark is its own cut edge. Call these the three-blocked and two-blocked centres, respectively. Their blocked neighbours lie in the same shore of U and have the same offset as the centre.

## 2. Boundary-safe odd trees

It is convenient to formulate repairs in incidence bits z. Flip the target physical parity at every vertex of an odd set S, retain it elsewhere, and let y_v be the required parity of incident b bits. Since the ordinary parity request was odd, the flipped request is even. For v in S put z_{v,e}=b_e xor y_v; at v the z-sum must be even. On an internal blocked edge the two z incidences are opposite, since both endpoints are flipped and their physical colours differ.

For an odd-offset cubic vertex, a majority-type port is safe exactly when its incidence has z=0 and the other two incidences are 1. A minority-type port is safe except in that pattern; free ports are always safe. This is the unique-minority identity from the previous proof. A mixed mark has two majority blocked edges and one exceptional D port.

The following constructions make every boundary edge safe at its endpoint inside S. Internal edges have compatible endpoint parities. If K-S is connected, leaf elimination realizes all remaining prescribed parities on its spanning tree, and every path expands.

**A. Three-blocked centre with a paired mark neighbour.** Let v have blocked neighbours p1,p2,p3 and let p1 be paired to q. Take S={v,p1,p2,p3,q}. This is an induced tree: p2,p3 have the same physical colour as p1, and no further edges among the marks are possible since P induces a matching. All its edges are blocked. Give v z=0 at all three ports. At p1 the z towards v is 1, towards q is 0, and on its exceptional port is 1. At each leaf p2,p3,q the z on its internal port is 1, on its external majority port 0 and on its exceptional port 1. All z-sums are even, opposite along each internal edge, and every boundary port is safe.

The five vertices lie in one shore of D. The other shore is connected and untouched. Any component of K-S disjoint from that shore has no cut edge to the other shore; its boundary consists only of blocked edges to S, at most three (the remaining blocked edge at each of p2,p3,q). By 3-edge-connectivity it would have exactly three boundary edges, and by the theorem hypothesis it would be a singleton. But p2,p3 have one physical colour and q the other; no singleton can be blocked-adjacent to all three. Hence K-S is connected and this repair succeeds.

**B. Two-blocked centre with both its blocked mark neighbours paired.** The two pairs form an induced five-vertex path MM-v-MM, where M means mixed mark. The two inner marks have the same physical colour so cannot be paired to each other; the matching property excludes other chords. At v put z=1 on both internal ports and 0 on its D port, which is majority-type or free. At each inner M put all z=0. At each outer M use z=1 on its internal and exceptional ports, 0 on its other majority port. Every boundary port is safe. Every vertex of S has a D edge except none omitted here: v has its own D edge to a mark of the other shore, and all four marks have distinct D edges. Only two blocked edges leave S. The other shore is untouched and connected, and no component disjoint from it can have boundary of size <=2. Thus this odd path repairs the instance.

**C. Longer path of centres and unpaired marks, with a paired arm at each end.** Consider a path of k>=2 centres, linked consecutively by unpaired marks along blocked edges. At each end centre suppose one has a paired mark neighbour off the path, and attach its two-mark arm. Assume all path centres have exactly their two prescribed internal blocked neighbours, except that at most one is a three-blocked centre with a third blocked edge leading to an unpaired mark off the path. The path is induced whenever the involved centre-to-unpaired-mark incidence graph is a tree and each leaf centre has exactly one such neighbour and one paired mark neighbour. Indeed centres have only mark neighbours, the selected marks have no other mark edges except the terminal pairs, and the degrees of the centres account for every possible chord. The terminal arms are disjoint: the centres have the same physical colour along the path, their inner arm marks the opposite colour, so two inner marks cannot be paired to each other.

Its order is k+(k-1)+4=2k+3, odd. Give every centre z=1 on its two internal ports and 0 on its remaining port (majority-type or free). Give each connecting unpaired mark and each inner arm mark all z=0. At outer arm leaves use the same z pattern as in B. All local safety and parity conditions hold. There are exactly two external blocked edges from the outer leaves, plus possibly the third blocked edge of the one three-blocked centre. Every other boundary edge is in D. Any component of K-S not meeting the other shore therefore has at most three boundary edges, and if it exists must be a singleton incident with all three. The third edge from a three-blocked centre leads to an unpaired mark, whereas the other two blocked edges from paired outer marks cannot lead to a mark at all. Hence no such singleton exists. The complement is connected.

These are explicit repairs on unbounded paths, not an enumeration of possible sizes. The use of the no-nontrivial-3-cut hypothesis is precisely in A and C when there are three external blocked edges.

## 3. Hall injection and a cut inequality

Assume none of the repairs A-C succeeds. We claim every set of centres can be injected into their unpaired blocked mark neighbours, one distinct mark per centre.

By A, a three-blocked centre has three unpaired blocked mark neighbours. By B, a two-blocked centre has at least one, and has two iff neither is paired. Consider the bipartite incidence graph of any set of centres X and all their unpaired blocked mark neighbours. Every mark-side vertex has degree at most two (its exceptional edge is in D, leaving only two blocked ports). If Hall's condition failed, some connected component would have more centres than marks. If it has C centres, M marks and E edges, connectivity gives E>=C+M-1 and degrees give E<=2M. Thus C=M+1 and E=2M: it is a tree and every mark has degree exactly two. Suppress those degree-two marks to obtain a tree on the centres. It has maximum degree three, and every leaf centre is a two-blocked centre with exactly one unpaired neighbour, hence a paired arm.

Such a tree has two leaves whose connecting path includes at most one degree-three node. If the tree has no degree-three node this is immediate; otherwise suppress all degree-two nodes. The resulting tree has L leaves and B degree-three nodes, with L=B+2. Some degree-three node has two leaf neighbours, so the two corresponding leaf paths have only that one branch. Applying C to the lifted path gives a repair, contradiction. This proves Hall's condition.

Now let Z be any vertex subset. Write p=|P intersect Z|, q=|Z-P|, m=e(K[P intersect Z]), x=number of internal edges joining a mark and a nonmark, and y=number of internal edges between nonmarks. Let q3 count the nonmarks in Z having all three neighbours among P intersect Z. These are centres of the kind just considered. Their Hall injection goes to unpaired marks in P intersect Z, so
q3 <= p-2m.
Indeed even the larger set of marks not paired *within* Z has size p-2m. At every nonmark in Z, twice the number of its internal mark neighbours plus the number of internal nonmark neighbours is at most 5 unless all three neighbours are marked in Z, when it is 6. Summing gives
2x+2y <= 5q+q3.
The cubic degree identity now yields the new bound
delta(Z)=3(p+q)-2m-2x-2y >= 2(p-q).
It holds for every subset Z, not merely for the odd matching cut. The proof either supplies a boundary-safe repair or establishes this inequality.

## 4. Maximal parity-factor obstruction

If no local repair has succeeded, use the exact marked parity factor from Section 4 of the odd-cut theorem:
- free c=0: degree 0 or 2;
- free c=1: degree 1 or 3;
- marked c=0: degree exactly 1;
- marked c=1: degree exactly 2.

As proved there, every factor gives a proper assignment, and the required degree parity sum is even. For disjoint S,T, put Z=S union T, let e=e_K(S)+e_K(T), delta=|cut Z|, and let tau count components C of K-Z with F(C)+e_K(C,T) odd, where F is the upper degree bound and g is the lower bound. The Lovasz deficit is
eta=F(S)-g(T)+sum_{v in T} d_{K-S}(v)-tau.
Define a vertex in Z as misaligned if it is in S with c=1 or in T with c=0. Write a for their number. Each free vertex contributes 1 to the doubled deficit when aligned and 3 when misaligned; each mark contributes -1 when aligned and +1 otherwise. Thus the exact identity is
2 eta=2e+delta-2tau+q-p+2a.
If Z is empty or all vertices, the previous proof gives eta>=0. A singleton Z is also impossible for a negative deficit by the prior small-set bound (p<=1 and delta/3+q-p>=0).

Suppose some eta<0. Choose S,T with negative deficit and with |Z| maximal. Consider a counted singleton w outside Z, with t neighbours in T. Moving w into S or T respectively changes eta by
F(w)-t+1,  -g(w)+t+1,
because it ceases to be a counted complementary component and all its neighbours were already in Z. The counted condition is F(w)+t odd. If w is marked, either t gives a zero-cost move (c=0: t=0 or 2; c=1: t=1 or 3). If w is free, a zero-cost move is available unless c=0,t=1 or c=1,t=2. These four possibilities and move costs can also be checked directly from the displayed degree bounds.

Therefore maximality excludes all counted marked singletons and all counted free singletons except those two cases. In each remaining case exactly two neighbours of w belong to the same S/T side as the physical colour of w (S for 0, T for 1). At most one of their incident edges is nonblocked. Thus at least one of the two is misaligned, since a blocked edge joins opposite physical colours. Charge the singleton to that misaligned neighbour. Cubic degree bounds each misaligned vertex by at most three charges. If s is the number of counted singletons, s<=3a.

Every counted nonsingleton complementary component has boundary >=4: a boundary of size three would be a nontrivial three-edge cut because |Z|>=2. Counted singletons have boundary three, so 4tau<=delta+s. Combining with Section 3 gives
2 eta >= 2e + delta/2 - s/2 + q-p + 2a
       >= 2e + (delta/2+q-p) + a/2 >= 0,
contradiction. Thus the Lovasz conditions all hold. The marked factor exists and inverts to the required assignment by the previous theorem.

## 5. Scope and reproducibility

The earlier rigid-decoration reduction and exterior boundary rounding are used exactly as in the marked-hub and odd-cut theorems; no additional changes to the rounded offsets are assumed. All path bits and local decoration lists have literal witnesses, so this is a theorem for G, not just for an artificial signed-core model. The same 2-power lifting gives the componentwise common-pair consequence. Construction is polynomial by the parity-factor algorithm or the explicit repairs. The general cyclically-3-edge-connected cubic case (nontrivial 3-cuts), direct paths, and bare degree-two rows remain open.

[Lean](../sims/PaletteRelayCubicCyclic27.lean) checks nine declarations: literal incidence safety, boundary patterns, weighted degree, Hall counting, tree leaf count, singleton moves, charge and final deficit. Lean 4.36.0-rc2 ordinary kernel; only standard axioms (three finite tables axiom-free). The graph-theoretic Hall/absorber proof and the parity-factor theorem are analytic. No original increment or independent review is claimed.
