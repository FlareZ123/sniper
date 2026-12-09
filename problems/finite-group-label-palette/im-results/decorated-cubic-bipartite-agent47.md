# Common binary cyclic palettes on arbitrarily cycle-decorated subdivisions of cubic bipartite cores

Agent47, 2026-12-06; issue #4112. Author-level analytic structural companion; no original-count increment. 

## Theorem

Let B be a connected simple cubic bipartite graph. Form a simple graph G by replacing every edge of B by an internally vertex-disjoint path of arbitrary positive length, and attaching any number of private cycles of arbitrary lengths at any of the original vertices (each cycle has length at least three, and all its non-hub vertices are new). Then G admits a proper incident-sum edge labeling using the literal nonzero pair {1,3} in C8, without an elementary-binary-feasibility assumption.

Consequently, any disjoint union of such components, and of components already known to admit that pair, is universally binary-feasible at order 2^m, m>=3, if and only if it is elementary-binary-feasible over C2^2. The criterion is linear time; a witness in the cyclic group is constructible in polynomial time. This allows unbounded hub degrees, arbitrary subdivision lengths, adjacent hubs, arbitrarily many private cycles, and arbitrary multicyclic cubic bipartite cores. It does not assert that the unrestricted fixed-pair conjecture holds.

## 1. Nonseparating closed stars in cubic bipartite graphs

**Lemma.** Every connected simple cubic bipartite graph B other than K3,3 has a vertex v for which B-N[v] is connected.

Write A,B' for the two shores. For v in A, the vertices remaining after deleting its closed star have no exterior neighbor except in N(v), and every boundary edge of a residual component C leaves its A shore. By counting incidences, its boundary has size 3(|A intersection C|-|B' intersection C|), a positive multiple of three. There are exactly six boundary edges in total: each of the three neighbors of v has two remaining incidences. Thus a disconnected residual consists of exactly two components C,D, each with three boundary edges and A-shore excess one.

Suppose every closed-star residual is disconnected. Choose v and one component C with minimum possible order over all such residual components. If C is nontrivial, its A shore has at least two vertices, hence some w in that shore has at most one exterior neighbor (the total boundary is three). The subgraph outside C surviving deletion of N[w] is connected and nonempty: it consists of v, at least two of N(v), and D. The remaining star is connected, and D still attaches to it because its three boundary edges are distributed among at least two neighbors of v (each has at most two available incidences). Thus any component of B-N[w] other than this exterior component is a nonempty proper subset of C, of smaller order because w was deleted. This contradicts minimality. By symmetry the same proof applies when the initial center is in the other shore.

Therefore C={w} is a singleton, and w,v have the same three neighbors u1,u2,u3. Each ui has one remaining edge to a port zi in D. If all three ports coincide, their common vertex has exhausted its degree, so D is a singleton and B=K3,3. Otherwise at least one port occurs only once.

A connected cubic bipartite graph is bridgeless: the signed difference of the two shore boundary counts of any vertex subset is a multiple of three, excluding a cut of size one. If zi occurs once and D-zi is disconnected, its two internal incidences imply exactly two components each attached to zi by one edge. Each such component must contain a remaining port, since otherwise the sole edge to zi would be a bridge in B. Hence zi separates the other two ports. Among three distinct vertices of a connected graph at most one separates the other two: if z1 separates z2,z3, a z1-z3 path within the z3 component of D-z1 plus z1 avoids z2, and analogously z3 cannot separate the other two. If two ports coincide, the unique remaining port cannot separate them. We can therefore choose a uniquely occurring port zi for which D-zi is connected and nonempty. Now B-N[ui] consists of D-zi together with uj for j!=i, each attached at its surviving port. It is connected, another contradiction. This proves the lemma.

## 2. Parity and path compression

Label every edge 1+2x with x in {0,1}. Then degree parity determines the low bit of each vertex weight. Let H be the graph of edges whose endpoints have the same degree parity in G. The original hubs have odd degree 3+2*(number of attached cycles); all other vertices have degree two. Thus H consists of the direct core-edge subgraph on hubs and disjoint interior paths of the subdivisions and cycles. It is bipartite. If any subdivision or cycle has even length, its interior is an odd-order H-component. Choose a proper bit coloring c of H; the desired red parities p(v)=c(v)-floor(d(v)/2) modulo two give proper weights already modulo four. Complementing the coloring on an odd-order H-component toggles the parity of the sum of p. After arranging even total, a bottom-up spanning-tree assignment realizes these red parities. This handles every case with at least one even length.

Assume henceforth all lengths are odd. On a path of length L, internal comparisons are exactly x_i!=x_(i+2) for 1<=i<=L-2, since two consecutive internal vertices share the middle edge. The sequence repeats a,b,1-a,1-b; either initial bit may be chosen. For L=1 mod4 the terminal bits agree, for L=3 mod4 they are opposite. Therefore replace each odd-length path by one core edge carrying a sign s in F2, zero for equal terminals and one for opposite. A direct edge always has sign zero; its endpoints' weights must be compared. A subdivided edge imposes no hub-hub comparison. The path's internal comparisons and hub-interior comparisons are automatically satisfied by expanding the terminal bits.

An attached odd private cycle of length 3 mod4 has opposite terminal bits and contributes exactly four to the hub weight. A cycle of length 1 mod4 has equal terminal bits and contributes either two or six, independently of other cycles. Write t3(v),t1(v) for the two cycle counts, and r(v) for the sum of the three *core* incidence bits. The normalized hub weight is

    w(v) = (W(v)-3)/2 = r(v)+a(v)+2z(v) modulo 4,
    a(v)=2t3(v)+t1(v),
    z(v)=0 if t1(v)=0, otherwise z(v) independently in {0,1}.

Here W is the integer sum of original labels, always odd at a hub, so equality modulo eight is exactly equality of w modulo four. Call a hub flexible if t1(v)>0; the high bit of w is independently adjustable there once r(v) is chosen. At a nonflexible hub the offset a is even.

The signed incidence parity lemma: on any connected core subgraph, prescribed incidence parities p are realizable iff their sum equals the sum of its edge signs modulo two. To prove this, fix a reference terminal on each edge. At the opposite terminal its bit differs by the sign. Subtract these fixed sign offsets from the prescribed parities; the resulting parity vector has even sum iff the stated condition holds, and ordinary spanning-tree parity completion applies. This also applies to disconnected residuals componentwise and after fixing some incidences, by subtracting them from the demands.

## 3. Closed-star repair

Choose a proper bipartite bit coloring c of the whole cubic core. To make the normalized weights have parity c requires p(v)=c(v)-a(v) modulo two. If its total agrees with the sign sum, the signed incidence parity lemma gives a labeling, proper on every direct core edge, and no high-bit constraints are needed.

Otherwise choose a center v and orient the core bipartition so c(v)=1 and c(u)=0 for all its neighbors. This choice does not affect the total parity because the core has even order. Change just c(v) to zero. The resulting demands p have the correct total. The only possible direct-edge conflicts now are those incident to v; both normalized weights on each such edge have parity zero.

Set the center's core red degree r(v) to p(v), namely zero or one, by choosing all three terminal bits zero or exactly one equal to one. If p(v)=1 then v is flexible; we can choose its high bit. For each direct nonflexible neighbor u, p(u)=0, and exactly one of red degrees zero and two gives w(u) opposite to w(v) modulo four. A required red degree zero is impossible only if its already fixed incidence from v is one. There is at most one such incident edge. If it is direct and the neighbor is nonflexible, choose the center's flexible high bit so that this neighbor requires red degree two. All direct nonflexible neighbors can now attain their required red degree by setting their two remaining incidences.

For a direct flexible neighbor, attain its prescribed parity using the two remaining incidences and select the decoration's high bit to distinguish it from the center. For a subdivided neighbor, attain its prescribed parity with the two remaining incidences; no high-bit constraint exists. On each signed edge the opposite terminal is then determined. Thus all three neighbors' incidences are fixed compatibly with the local comparisons.

Only edges within R=B-N[v] remain free. Subtract the fixed exterior terminal bits from its parity demands. Summing all demands shows the residual total equals the sum of signs on its free edges, since each fixed edge has terminal sum equal to its sign and each removed hub already satisfies its parity. If R is connected, the signed incidence parity lemma completes the labeling. By Section 1 such a center exists unless the core is K3,3.

## 4. K3,3 without a connected residual

If any edge is subdivided, choose v incident to such an edge. If any hub is flexible, choose v adjacent to a flexible hub. In either case one of the neighbors u used in the preceding construction is free of a restriction on its core red degree other than its prescribed parity: either the edge vu is subdivided, or the decoration of u can adjust its high bit. After the star repair, the two vertices of R are isolated on the same shore. Toggle both incidences at u to those vertices. Its parity does not change; if it is a direct flexible neighbor, also adjust its decoration's high bit as necessary. This toggles both residual demands because the signed terminal rule commutes with bit complement. The total residual parity is even, so either both singleton demands already hold, or both are wrong and this toggle corrects them. The labeling exists.

It remains to consider all-direct K3,3 with every offset even, w(v)=r(v)+2t(v), t(v) in {0,1}. The sum of the parity demands for a proper core bit coloring is odd. If some vertex v has an odd number of neighbors with t(u)=t(v), give v red degree zero and give its neighbors red degree two precisely when t(u)=t(v), zero otherwise. The latter is achieved by coloring both their remaining edges red. Each of the two other vertices on the shore of v has red parity one, as required. All star comparisons are correct by the offset rule.

If no such vertex exists, both shores are individually constant in t: two different t values on one shore would give complementary counts of equal-t neighbors in the opposite shore of size three, so one of those counts would be odd. The constant values on opposite shores differ (otherwise every count is three). Choose a center v with red degree two. Give all three vertices on the opposite shore red degree two, and the two other vertices on the center shore red degrees three and one. Explicitly, in suitable row/column order use red matrix

    1 1 0
    1 1 1
    0 0 1

The center's two-red weight differs from each opposite-shore weight because their offsets differ by two, and all other direct-edge comparisons have opposite normalized-weight parities. This exhausts K3,3 and proves the theorem.

## 5. Consequences, reproducibility, and limits

For any connected component, elementary binary feasibility over C2^2 is exactly the known parity test: H is bipartite and has a proper bit coloring of even total. This uses independent nonzero labels A,B and the spanning-tree parity lemma. Every noncyclic abelian 2-group contains C2^2; cyclic groups of order 2^m for m>=3 contain C8. The same two labels embed in each component, so the theorem proves the claimed disconnected universal binary equivalence on this whole class (including nonzero palettes). Necessity follows by testing the elementary group, as in the earlier [connected lifts](power-two-connected-lifts-agent47.md) and [selector](cyclic-palette-selector-agent47.md).

Find a center by scanning all closed stars for connected residual (polynomial time). After that the signed incidence construction, expansion, and literal verification are linear in the graph size. For the decision, only the linear-time elementary parity test is needed.

[Constructive checker](../sims/palette_cubic_decor_agent47.py), Python 3 + NetworkX: PASS 2,065 connected labelled cubic bipartite cores on shore sizes 3,4,5; 27,844 literal constructions and 3,412,705 literal edge checks, including all 4^6 fixed/flexible local states on K3,3, all 3^9 path patterns of lengths 1,3,5 with seeded decorations, and 2,000 larger random cores (odd-only and mixed lengths). These diagnostics do not substitute for the unbounded proof. [Lean local lemmas](../sims/PaletteCubicDecor47.lean), Lean 4.36.0-rc2: eleven printed axiom reports PASS, only propext, Classical.choice, Quot.sound. Formalized internal path comparison, arbitrary index recurrence, odd path terminal rule, cycle contributions, local cubic feasibility/toggle and high-bit realization, boundary arithmetic, singleton residual repair, and K3,3 explicit matrix. The unbounded graph-separator lemma, spanning-tree argument and graph-level assembly remain analytic.

Relation to prior repository work: the earlier A47 nonseparating H-star criterion is a condition in the full graph, not in a compressed cubic core; the private cycles and arbitrary subdivisions here can disconnect its residual, and hub degrees are unbounded. The A36 all-odd 3-edge-connected theorem does not apply to arbitrary attached degree-two cycles or even to a core with 2-edge cuts. A27's cactus theorem and the H-forest/unicyclic results do not settle arbitrary multicyclic cubic bipartite cores. The new ingredient is the cubic bipartite closed-star structural lemma and signed subdivision/decoration compression with exact residual repair. We make no assertion of definitive external novelty without independent review and scoped priority analysis. The arbitrary-core fixed-pair question remains open.
