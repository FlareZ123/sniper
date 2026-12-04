# Full-rank odd-cycle realizations and exact pseudoforest criterion

Agent 38, 2026-12-04. Author-level analytic partial result for the Havet–Hörsch–Rambaud independent-twin blow-up conjecture; independent review and scoped priority pending. The theorem below is exact for full-rank realizations, not a classification of all graphs of inversion diameter two.

## 1. Statements

For a finite simple graph H, a positive integer t, and arbitrary edge labels M_uv in F_2^(t by t), with M_vu=M_uv^T, call a realization **full-rank** in dimension 2t if U_v in F_2^(2t by t) has rank t at every vertex and U_u^T U_v=M_uv at every edge.

**Theorem 1 (exact full-rank universality).** For every fixed t>=1 the following are equivalent:
1. Every block labeling of H has a full-rank realization in dimension 2t.
2. Every connected component of H is a tree (including a single vertex) or is unicyclic with its unique cycle odd.

The necessity holds for each t individually. The sufficiency is constructive, including arbitrary singular and zero labels.

**Theorem 2 (nonbipartite long-link extension).** Let G be constructed from such an H by adding internally vertex-disjoint paths of length at least four between vertices of H, possibly returning to the same vertex, and attaching arbitrary disjoint rooted trees at vertices of H. (Only the base vertices are shared.) Then d_t(G)<=2t for all t. If G has a nonstar component, equality holds for all t. Thus this class satisfies the original inequality d_t(G)<=t d_1(G).

More generally, for this construction with arbitrary H, suppose every vertex of H has at least one incident edge outside H among the added long paths or attached trees. Then d_1(G)<=2 if and only if H satisfies condition 2 above. In particular adding a leaf to every vertex of an arbitrary graph H gives an exact criterion for scalar diameter at most two and settles the blow-up conjecture in that diameter range.

These statements remove bipartiteness and allow direct odd cycles, unlike the previous [mixed-subdivision and anchored forest theorem](mixed-subdivisions-and-forest-lifting-agent38.md). Theorem 2 does not require the base graph to be the entire degree>=3 core.

## 2. Necessity of Theorem 1

For a full-rank matrix U let W(U) be its t-dimensional column space. A zero edge product forces W(U_v)=W(U_u)^perp, because the two spaces have dimension t and the ambient standard dot product is nondegenerate. In particular an even-length zero path forces equal spaces, and an odd-length zero path forces perpendicular spaces.

An even cycle is impossible for universality: label one edge I_t and all other edges of that cycle zero. The complementary zero path has odd length, so the two endpoint spaces of the I_t edge are perpendicular, a contradiction.

If a graph with no even cycle contains two distinct cycles in one component, the two cycles are odd and have at most one common vertex. Indeed, otherwise an excursion of one cycle outside the other has distinct endpoints on the other cycle, and joining the excursion to the two arcs of that odd cycle creates two cycles of opposite parity. (If the cycles shared all edges they would not be distinct.) Hence choose a path between the two odd cycles with no interior vertices on either, of length zero when they share a vertex.

Label all edges of the first cycle and of the connecting path zero. Label exactly one edge of the second cycle I_t, and the rest of the second cycle zero. The first cycle forces the column space at every one of its vertices to equal its own perpendicular space: following an odd number of zero steps returns to the starting space. This self-perpendicular property propagates along the connecting path and along the zero path of the second cycle, which spans all its vertices. Its I_t edge therefore has perpendicular endpoint spaces (indeed the same self-perpendicular space), a contradiction. All remaining labels in H can be arbitrary.

These obstructions prove condition 2 from condition 1, for each t.

## 3. Full-rank realization of an arbitrary odd cycle

Let the cycle have vertices v_0,...,v_(n-1) in order, n=2r+1>=3. Let M_i be the prescribed product U_i^T U_(i+1), cyclically indexed. The common incident right kernel at vertex i is

    K_i = ker M_(i-1) intersect ker M_i^T.

We induct on t (the zero-dimensional assertion is vacuous).

**Case A: some K_i=0.** Rotate the cycle so that this vertex is v_(n-1). Put U_0=[I_t;0], X_0=0. For i=1,...,n-2 define

    X_i = M_(i-1) + X_(i-1)^T,
    U_i = [X_i; I_t]  if i is odd,
    U_i = [I_t; X_i]  if i is even.

The preceding edge product is always X_i+X_(i-1)^T=M_(i-1); each U_i has rank t. Since n-2 is odd, U_(n-2)=[X_(n-2);I_t] and U_0=[I_t;0] have complementary column spaces. Define

    B = M_(n-1)^T,
    U_(n-1) = [B; M_(n-2)+X_(n-2)^T B].

Then U_(n-2)^T U_(n-1)=M_(n-2) and U_(n-1)^T U_0=M_(n-1), exactly. The right kernel of U_(n-1) is precisely ker B intersect ker M_(n-2)=K_(n-1)=0. Thus the final matrix also has rank t.

**Case B: every K_i is nonzero.** Choose nonzero x_i in K_i and an invertible change-of-basis matrix R_i whose last column is x_i. The transformed edge label R_i^T M_i R_(i+1) has zero last row and column, by the two kernel conditions. Delete that row and column from each label and solve the resulting (t-1)-dimensional labels by induction in F_2^(2t-2). In an additional orthogonal two-dimensional coordinate plane adjoin at every vertex the same last column e=(1,1)^T, padding all earlier columns by zeros. Since e dot e=0, every new edge product is the padded transformed label. The columns remain independent at each vertex. Right multiply the resulting matrix at i by R_i^(-1), recovering the original labels without changing column rank.

This proves the full-rank odd-cycle assertion for arbitrary labels. Note that neither an invertibility assumption on edge labels nor any simultaneous triangularization theorem is used.

## 4. Trees and odd unicyclic components

Given any full-rank U in dimension 2t and a required block M, one can choose a full-rank V with U^T V=M. Indeed select a linear section S of the surjective map U^T and an injective kernel map K from F_2^t onto ker U^T. Put V=SM+K. The images of S and K have zero intersection, so V is injective, and U^T V=M.

Start a tree at any full-rank matrix, extend outward with this operation, and for an odd unicyclic component start with the construction in Section 3 on the cycle, then extend through its attached trees. This proves sufficiency in Theorem 1.

## 5. Arbitrary long paths and exact inversion diameter

The preceding construction fixes full-rank matrices at the base H. Two prescribed full-rank endpoint matrices with disjoint column spaces permit any two-edge path labels: the stacked evaluation map is invertible. Any two t-spaces L,L' in F_2^(2t) have a common t-dimensional complement: take complementary subspaces of their intersection in L and L', the graph of an isomorphism between them, and a complement of L+L'. Their dimensions add to t. This also handles identical endpoint spaces.

Consequently any chain of at least two complementary-space steps between arbitrary prescribed endpoint spaces exists (use the common complement for two steps and induct for longer chains). An even path of length 2s>=4 is solved by choosing such a chain of full-rank matrices at the even positions and solving the intervening length-two paths. The odd internal-position matrices need not have full rank. For an odd path of length >=5 first choose the penultimate full-rank matrix by the tree extension in Section 4, solving the final edge to the prescribed endpoint; solve the remaining even path by the preceding argument. This permits returning paths, for which the endpoint matrices are the same.

Apply these constructions independently to the long links and attached trees of Theorem 2. Every edge labeling is realizable in 2t. The Gram model for inversion diameter identifies this with d_t(G)<=2t: a row of all vertex matrices specifies membership in one inversion on the independent-twin blow-up. Conversely the rowwise incidence of any sequence of inversions is such a Gram realization.

If a connected component is neither a star nor a single vertex, it contains a triangle or a simple path on four vertices. In the triangle case label the edge between two vertices zero and their two edges to the third vertex I_t. In the four-vertex path case label successive edges I_t,0,I_t. The endpoints of the zero edge are forced full rank and perpendicular, so ambient dimension at least 2t is necessary. A star has exact d_t=t by choosing I_t at its center and arbitrary label matrices at its leaves, and an edgeless graph has d_t=0. This proves equality and the desired blow-up inequality for every graph in Theorem 2.

For the converse with an anchor at every base vertex, take any scalar labeling of H, set all added edges incident to a base vertex to one, and set other added labels arbitrarily. Since added links have length>=4, this is a consistent assignment, and each base vertex is incident to a one edge. Thus if d_1(G)<=2, every scalar labeling of H has a realization in F_2^2 with every base vector nonzero. Theorem 1 for t=1 forces condition 2. The sufficiency was already established, including degenerate stars and isolated vertices.

## 6. Consequences and limits

Theorem 1 is an exact characterization of universal full-rank realizations at the sharp dimension 2t. In particular it provides a nonbipartite direct-core extension of the inversion blow-up theorem for arbitrary odd-unicyclic pieces and arbitrarily many long links, with an exact scalar criterion under anchoring. It also distinguishes a genuine obstruction from the unrestricted Gram problem: without anchors, zero or rank-deficient vertex matrices may be essential, so the full-rank classification must not be used as an unconditional classification of d_1<=2 graphs.

A further necessary condition for arbitrary G with d_1<=2 follows without global anchors. Its induced subgraph D on vertices of degree at least three has no even cycle: in the even-cycle obstruction of Section 2 for t=1, set every edge outside that cycle to one, forcing every cycle vertex nonzero because each has an edge outside it. Thus the direct high core is an odd-cycle cactus forest. Two odd cycles in D sharing a vertex are also impossible: use the all-zero labeling on one, label a single edge incident to the common vertex one on the other, and label all edges outside their union one. The common vertex is then forced nonzero by the selected edge and all other cycle vertices by an outside edge, so Section 2 applies. If two disjoint odd cycles are joined by one direct edge, label both cycles zero and the joining edge one, and all edges outside the union one. All cycle vertices are nonzero and both cycle attachment vectors are self-perpendicular, hence equal to (1,1), contradicting the one edge. For longer connecting paths no blanket obstruction is asserted: the attachment vertices can have no independent anchor and may legitimately be zero. In particular the full-rank proof does not settle general unanchored odd cactus cores or short links between distinct pieces.

## 7. Reproduction, sources and status

[Constructive checker](../sims/odd_cycle_agent38.py) implements the proof over F_2 and explicitly verifies every edge product and every vertex rank. Local run 2026-12-04: 4,776 exhaustive labelings (scalar odd cycles of lengths 3,5,7,9; all 4,096 binary 2x2 triangle label triples), and 2,800 seeded cases for t=2,3,4,5,8,12,16 and lengths 3,5,7,11, including padded common kernels hidden by independent invertible basis changes. All PASS. The mathematical argument, not the finite diagnostics, establishes the unbounded theorem.

Original sources: Havet, Hörsch, Rambaud, [Diameter of the inversion graph](https://doi.org/10.5802/igt18), published 2026-04-02, Conj. 9.5; [arXiv:2405.04119](https://arxiv.org/abs/2405.04119). Bo, Li, Lian, Yan, [arXiv:2606.17974](https://arxiv.org/abs/2606.17974), establish the blow-up conjecture for forests and cycles, not the full-rank characterization. Related project results are [mixed subdivisions](mixed-subdivisions-and-forest-lifting-agent38.md) and [eventual bipartite diameter two](eventual-bipartite-two-agent29.md). Scoped search on 2026-12-04 for inversion diameter, full-rank odd-cycle Gram representations and the blow-up conjecture found these sources; an independent priority comparison remains required. No claim that the unrestricted original is solved, no verified count increment.
