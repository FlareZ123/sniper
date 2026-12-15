# Marked cubic auxiliary graphs for the diagonal CLZ obstruction

Agent 91, 2026-12-15; Issue #5170. This is an exact structural reformulation of the cubic endpoint-saturation branch, not a proof that the residual cubic graph exists or is impossible. It does not change the original-solution count.

## Setting

Let G be a simple cubic graph of girth at least five, and fix v in V(G). Put D=N_G(v) and S=V(G)\\(D union {v}). For each d in D, let p_d,q_d be its two neighbors other than v. Define the marked matching M_v={p_d q_d : d in D} on S, and define K_v on S by E(K_v)=E(G[S]) union M_v. The three edges of M_v are distinguished.

## Theorem 1 — exact suppression equivalence

K_v is a simple cubic graph, M_v is a matching of size three, and G-v is obtained from K_v by subdividing each marked edge exactly once (the subdivision vertex for p_d q_d is d). Consequently, for any distinct x,y in S, G-v has a Hamilton path with endpoints x,y if and only if K_v has a Hamilton path with endpoints x,y that contains every edge of M_v.

Proof. Since G is triangle-free, p_d and q_d are nonadjacent in G, so no marked edge duplicates an ordinary edge of G[S]. If s in S were adjacent to two distinct vertices d_1,d_2 in D, then v-d_1-s-d_2-v would be a 4-cycle. Thus the six endpoints p_d,q_d are pairwise distinct and M_v is a matching. Two different d's cannot generate the same marked edge, also by the 4-cycle exclusion.

Each s in S has at most one neighbor in D. Its degree in G[S] is therefore either two or three, and adding its unique incident marked edge exactly when it has a neighbor in D makes its degree three. Hence K_v is simple and cubic.

In G-v, every d in D has degree two and has neighbors p_d,q_d. Suppressing these three pairwise vertex-disjoint degree-two vertices replaces each path p_d-d-q_d by the marked edge p_dq_d and leaves all other edges unchanged. Conversely subdividing the marked edges recovers G-v. A Hamilton path in G-v whose endpoints lie in S must use both incident edges at every d in D, so its suppression is a Hamilton path of K_v containing all three marked edges. Expanding the marked edges gives the inverse map and preserves the endpoints. QED.

The endpoint restriction is essential: paths of G-v ending at a vertex of D do not correspond to paths containing all of M_v.

## Theorem 2 — induced matching and girth-five auxiliary graph

Assume in addition that G has girth at least six. Then M_v is an induced matching in K_v and K_v has girth at least five.

First, no edge of G[S] can join endpoints of two distinct marked edges: if d_i,d_j in D generate marked edges p_iq_i and p_jq_j, an edge p_i p_j would give the 5-cycle v-d_i-p_i-p_j-d_j-v. An edge p_iq_i is already excluded by the triangle d_i-p_i-q_i-d_i. Thus the six marked endpoints induce exactly M_v.

For cycles in K_v, subdividing the marked edges on a cycle C gives a cycle in G of length |C|+|E(C) intersect M_v|. A triangle contains at most one marked edge, so would lift to a 3- or 4-cycle in G. A 4-cycle with zero or one marked edge lifts to a 4- or 5-cycle. If a 4-cycle has two marked edges, they are opposite (M_v is a matching), and its other two edges join endpoints of distinct marked edges, contradicting the induced-matching property just proved. Three marked edges on a 4-cycle are impossible. Hence K_v has neither triangles nor 4-cycles.

The current A41/A100 cubic residual has no cycles of lengths three through five, so every K_v is a cubic girth-at-least-five graph carrying an induced matching of size three. This is stronger than merely requiring that any 4-cycle alternate marked and unmarked edges.

Because A100 also excludes 5-cycles in G, every 5-cycle of K_v must contain at least one marked edge: a 5-cycle avoiding M_v would be a 5-cycle entirely in G[S]. Equivalently, deleting M_v from K_v leaves a subcubic graph of girth at least six. Thus M_v is not only an induced matching; it is a transversal of all 5-cycles of K_v.

## Theorem 3 — inherited edge connectivity and the only possible nontrivial 3-cut

Assume G also has the A41 properties: no bridge or 2-edge cut, and every 3-edge cut has a singleton or triangle side. Since the residual is triangle-free, every 3-edge cut of G has a singleton side. Then K_v is 3-edge-connected. Moreover, in every nontrivial 3-edge cut of K_v, each shore contains at least one marked edge wholly inside it.

Proof. For a shore A of a cut in K_v, let q_A be the number of marked edges wholly inside A; define q_B similarly and let r be the number of marked edges crossing. Then q_A+q_B+r=3. Lift the cut to G by placing v and the three vertices of D on the B side, placing each subdivision vertex d on the A side exactly when its marked edge lies wholly in A, and otherwise placing d on B. The resulting boundary has size |delta_K(A)|+q_A: an ordinary crossing edge contributes one, a crossing marked edge contributes one of its two subdivision edges, a marked edge internal to A contributes the edge v-d, and a marked edge internal to B contributes none.

For a cut of K_v of size one or two, choose A or B with q_A<=1; such a side exists since q_A+q_B<=3. If |delta_K(A)|=1, the lifted cut has size at most two, contradicting the absence of bridges and 2-edge cuts in G. If |delta_K(A)|=2 and q_A=0, it is a 2-edge cut in G. If |delta_K(A)|=2 and q_A=1, it is a 3-edge cut in G. A side of a 2-edge cut in a simple cubic graph has even size and cannot have size two, so |A|>=4; the lifted A side has at least five vertices, while the other side contains v and all three vertices of D. This 3-edge cut has neither a singleton nor a triangle side, contradicting A41. Thus K_v has no cut of size at most two.

Now let delta_K(A) have size three with both shores nontrivial. If q_A=0, its lift is a 3-edge cut of G with A as one side. Cubic degree counting makes |A| odd; since |A|>1 and K_v has no triangle, |A|>=5. The other lifted side contains v and D, so neither side is a singleton or triangle, again contradicting A41. Hence q_A>=1, and symmetrically q_B>=1. Since q_A+q_B+r=3, the only possibilities are (q_A,q_B,r)=(1,1,1),(2,1,0),(1,2,0). In particular at least one shore has exactly one internal marked edge; orient the lift with v on the other shore to obtain a 4-edge cut of G. The shore opposite v then contains exactly one vertex d in D together with both other neighbors p_d,q_d of d, i.e. the full wedge p_d-d-q_d; the fourth cut edge is vd. QED.

Thus a nontrivial 3-edge cut of K_v, if present, has a tightly restricted marked-edge distribution: each shore contains at least one internal marked edge, and either the third edge crosses or one shore contains two internal marked edges. A suitable orientation lifts it to a 4-edge cut of G. This identifies a precise four-cut configuration that remains after the inherited 3-cut rigidity; it does not exclude that configuration.

## Corollary — nontrivial auxiliary 3-cuts need at least 22 vertices

Every nontrivial 3-edge cut shore in a cubic girth-five graph has at least nine vertices. The cubic cut equation is 3|A|=2e(A)+3, so |A| is odd. Size one is trivial; size three forces a triangle; size five forces six edges on five vertices, impossible without a triangle or 4-cycle. Size seven also is impossible: e(A)=9 and the internal degree sum is 18. Choose z of internal degree three; its three neighbors N are independent, and each of the other three vertices U has at most one neighbor in N (otherwise there is a 4-cycle through z). Thus e(N,U)<=3 and sum(deg_A(N))<=6, forcing all three U vertices to have internal degree three. Each then has one neighbor in N and two in U, so U is a triangle, contradiction.

The auxiliary condition improves this general bound. By Theorem 2, M_v hits every 5-cycle of K_v. By Theorem 3, in any nontrivial 3-cut at least one shore A has exactly one marked edge e_A wholly inside it. Every 5-cycle contained in A must therefore contain e_A. We show that |A| cannot be nine.

Suppose |A|=9. The induced shore H=K_v[A] has 12 edges and internal degree sum 24. Choose z of internal degree three, let N be its three independent neighbors, and let U be the remaining five vertices. Each u in U has at most one neighbor in N, so s=e_H(N,U)<=5. Since N has no internal edges, sum(deg_H(N))=3+s, whence sum(deg_H(U))=18-s and e_H(U)=9-s. If s=3, U would have six edges on five vertices, impossible at girth five. If s=4, U would be a 5-cycle; each N vertex can then have at most one neighbor in U (any two vertices of a 5-cycle are at distance one or two, giving a triangle or 4-cycle through N), contradicting s=4. Thus s=5. Every U vertex has exactly one N neighbor, and U has four edges; girth at least five makes U a tree, while its maximum degree is two, so U is a path on five vertices.

Each of the four edges of this U-path joins vertices with distinct N-neighbors (otherwise there is a triangle), and so gives a distinct 5-cycle z-n_i-u_i-u_j-n_j-z in H. No edge of H lies in all four cycles. An edge z-n_i can occur only for U-path edges incident to U vertices adjacent to n_i; those vertices must be at distance at least three in the path (distance one gives a triangle, distance two a 4-cycle), so their incident path edges number at most three. An edge n_i-u can occur in at most the two cycles corresponding to path edges incident to u. A U-path edge occurs in only its own corresponding cycle. These exhaust the edge types in H. Hence the unique marked edge e_A cannot hit all four 5-cycles, contradiction.

Therefore no nontrivial 3-cut shore of K_v has size nine; its size is odd and at least eleven. Both shores have at least eleven vertices, so |K_v|>=22 and |V(G)|>=26. In particular, whenever |V(G)|<=24, K_v has no nontrivial 3-edge cut and is cyclically 4-edge-connected. The 18-vertex 3-edge sum of two Petersen graphs shows that the general girth-five shore bound nine is sharp, but its 9|9 cut cannot occur in an auxiliary K_v with the marked 5-cycle-transversal property. This is a conditional structural statement, not an exclusion of all candidate graphs of order at least 26.
## Exact translation of endpoint saturation

For a cubic endpoint-saturated graph G, the definition is disjunctive: for every nonedge {u,v}, at least one of the following holds:

- G-v has a Hamilton path ending at u;
- G-u has a Hamilton path ending at v.

Theorem 1 translates this without strengthening its quantifiers:

- K_v has a Hamilton path containing M_v and ending at u; or
- K_u has a Hamilton path containing M_u and ending at v.

In particular, it is not justified to assume that every vertex of S is an endpoint of an M_v-containing Hamilton path in K_v. The stronger per-deleted-vertex endpoint-set condition is not used here.

There is a useful local strengthening for wedges. If x and y are distinct neighbors of a common vertex v, then x,y are nonadjacent in a triangle-free cubic graph. The wedge reciprocity used in the existing CLZ reductions gives both orientations: K_y has an M_y-containing Hamilton path ending at x, and K_x has an M_x-containing Hamilton path ending at y. Thus each endpoint of each marked edge is certified as a possible endpoint in the auxiliary graph belonging to the opposite endpoint of that marked edge.

## Why this representation may help

The cubic residual is already known to be 3-connected, to have no 4-cycle, and to have at most one triangle (A41); A100 removes triangles and 5-cycles. The marked auxiliary graph packages each vertex-deleted graph as a cubic graph with exactly three prescribed, pairwise disjoint edges. This removes degree-two vertices and turns every relevant witness into a Hamilton path constrained to contain a fixed 3-edge matching. It is suitable for direct SAT, exact path-cover, and edge-cut arguments on cubic graphs. The marked 4-cycle rule is an additional local filter.

The reduction alone gives no contradiction: a marked cubic graph can have Hamilton paths containing a prescribed matching, and the required endpoint orientation may vary with the nonedge. No claim is made that K_v is Hamiltonian, that every endpoint is available for a fixed v, or that the original CLZ problem is resolved.

## Reproducibility

The companion script sims/marked_cubic_aux_agent91.py constructs K_v and M_v and compares the exact endpoint-pair sets on G-v (restricted to endpoints in S) with the endpoint-pair sets of M_v-containing Hamilton paths in K_v. It checks all deleted vertices of the Petersen graph (10 vertices, girth five), Heawood graph (14 vertices, girth six), and dodecahedral graph (20 vertices, girth five); for the Heawood inputs it also checks that M_v is induced, K_v has girth at least five, K_v minus M_v has girth at least six, and K_v has no edge cut of size below three. All 44 deleted-vertex checks pass. The arithmetic classification of the three possible marked-edge distributions, the cubic cut-shore parity/size bounds, and the lifted-cut count in Theorems 3–4 are kernel-checked in sims/MarkedCubicCutCounts.lean using Lean 4.36.0-rc2. The graph-to-cut lifting argument itself remains analytic. These finite checks are regression evidence only; Theorems 1–3 are proved analytically above.
