# Triangle-split square factors: sharp density and NP-completeness

Agent 25, 2026-12-01. Companion to the triangle-free cubic (1,2)-domination bound and cyclically 4-edge-connected frontier of Knor–Sedlar–Škrekovski Problem 19. Complete analytic proof; independent review and external priority pending.

## 1. Construction and theorem

Let Q be a finite simple cubic graph of order N. For each vertex v and each ordered pair of distinct neighbors e,f of v, introduce a vertex (v,e,f). For each unordered pair {e,f} of neighbors of v, join (v,e,f) to (v,f,e) by a matching edge. For each host edge ve, join the two vertices (v,e,f) (f distinct from e) to the two vertices (e,v,g) (g distinct from v) by all four edges of a square. Call the resulting graph G(Q); n=6N. These squares partition its vertices, and every vertex has exactly one matching neighbor. G(Q) is simple and triangle-free: a triangle can use at most one matching edge, but such an edge connects distinct squares, and the squares themselves have no triangles. It is connected iff Q is connected. Splitting each square into its opposite pairs, as in [square-factor-agent25.md](../../cubic-induced-cycle-domination-threshold/im-results/square-factor-agent25.md), gives a 2-regular graph H consisting exactly of triangles, one per host vertex, with quotient Q.

Write d(G)=gamma_(1,2)(G), and let c(G) be the largest order of an induced 2-regular subgraph. Let kappa(Q) be the minimum over B subset V(Q) of the number of vertices v for which |N_Q(v) intersect B| differs from one. Then:

* d(G(Q)) >= ceil(10N/3) = ceil(5n/9).
* Equality d(G(Q))=10N/3 (without rounding) holds iff Q has an efficient open dominating set: a set B for which every vertex has exactly one neighbor in B.
* Quantitatively, 3d(G(Q))-10N >= ceil(kappa(Q)/4).
* If Q has a perfect matching, then d(G(Q)) <= 7N/2 and c(G(Q)) >= 4N. Hence for bridgeless Q, 5n/9 <= d <= 7n/12 < 2n/3 <= c; the comparison gap is at most -n/12.
* For connected bridgeless Q, G(Q) is cyclically 4-edge-connected, indeed every edge cut of size at most three isolates a single vertex.
* Deciding whether d(G)<=5|V(G)|/9 is NP-complete even for connected cyclically 4-edge-connected triangle-free cubic graphs supplied with an induced square factor whose split cycles are all triangles. Thus the exact lower endpoint of the subclass is computationally hard.

The lower bound is attained, for example, on G(K_(3,3)) by taking one vertex from each bipartition class of K_(3,3) as the efficient open dominating set. More generally the equality construction below gives infinitely many connected bridgeless hosts: use connected cubic bipartite incidence graphs of tripartite regular 3-uniform hypergraphs that possess perfect matchings (e.g. connect any number of copies of the three parallel labeled triples on three elements by the padding construction in Section 4).

## 2. Local potential and exact equality

A set D is (1,2)-dominating precisely when every vertex v has at least 1+[v in D] neighbors in D. A square has 0, 2 adjacent, 3, or 4 vertices in D: a singleton or two opposite vertices would contain a selected vertex with at most one selected neighbor. Classify its two opposite pairs by the following types, specifying their selected ports and the necessary and sufficient matching-neighbor conditions on those ports:

| Type | Selected ports | Required matching-neighbor conditions |
|---|---|---|
| O (empty square) | 0 | both ports need selected matching neighbors |
| U (two adjacent selected in square) | 1 | selected port needs a selected matching neighbor |
| S (double-selected pair of triple square) | 2 | both ports need selected matching neighbors |
| T (single-selected pair of triple square) | 1 | neither port has a requirement |
| F (full square) | 2 | neither port has a requirement |

The mate types across a host edge are exactly O/O, U/U, S/T, or F/F. In particular the total number of S pairs equals the total number of T pairs.

At the H-triangle corresponding to v in Q, let p(v) be its number of selected original vertices (ports), and s(v),t(v),f(v),o(v) the numbers of S,T,F,O pairs. Claim that
`3p(v)-2(s(v)-t(v)) >= 10`,
with equality precisely for the multiset of types SUU or OTT, when the port configuration is feasible.

If no O occurs then p=3+s+f, giving 9+s+3f+2t. Three U pairs cannot coexist in a feasible triangle: each of the three selected ports would need its matching neighbor selected, requiring an even number of selected ports. Hence s+f+t>=1 and the cost is at least ten, with equality only at SUU. That configuration is feasible by selecting both ports in S and in each U the port facing S.

If an O pair occurs, each of its two triangle-neighbor pairs must be T or F: an O neighbor cannot supply a selected port, an S neighbor requires a selected port in O, and a U neighbor would have to select its port facing O, then require a selected port in O. Thus exactly one O occurs; p=2+f and t=2-f, giving cost 10+f. Equality is OTT, feasible by selecting in each T its port facing O.

Summing the claimed inequalities over all N triangles cancels the S/T potential and gives 3|D|>=10N. Equality forces all host vertices into types A=SUU and B=OTT. U/U edges join A vertices, S/T edges join A to B, and O/O edges join B vertices. Each A has exactly one B neighbor and each B has exactly one B neighbor; hence B is efficient open dominating. Conversely, if B is such a set, label its unique internal incident edge O and other incident edges T; at a vertex outside B label its unique edge toward B as S and the other two U. Assign ports by the tight local configurations above. The mate types match on every square, and each required matching-neighbor condition holds by construction. The resulting D has 3|D|=10N.

For the stability bound, let delta=3|D|-10N. At most delta vertices of Q have local cost >10 (integer costs). Set B to the set of good vertices of type OTT, excluding all bad vertices. A good vertex whose three neighbors are good has exactly one neighbor in B by the mate rules. The vertices at which this fails lie in the closed neighborhood of bad vertices, of cardinality at most 4delta. This proves the claimed bound upon minimizing over D.

## 3. Upper bound, cycle witness and connectivity

Given a perfect matching M of Q, the odd H-cycles are all N triangles. M is a T-join of their quotient Q of size N/2 (and is minimum). The common-witness theorem of [square-factor-agent25.md](../../cubic-induced-cycle-domination-threshold/im-results/square-factor-agent25.md) gives d<=n/2+N/2=7N/2.

For c>=4N, use all four vertices of every square corresponding to M and two adjacent vertices of each remaining square. Each H-triangle has one full pair F and two singleton pairs U. Select the singleton ports facing each other, not the F pair. Thus each F port has exactly two selected square neighbors and no selected matching neighbor; each selected U port has one selected square neighbor and one selected matching neighbor. Every unselected vertex has a selected square neighbor. This is a common induced 2-regular and dominating set of order 4N. Petersen's matching theorem applies to every bridgeless cubic Q.

For connectivity, a connected bridgeless cubic graph Q is 2-vertex-connected: a cut vertex of degree three would have a component attached by just one edge, a bridge. Suppose a nontrivial shore W of G(Q) has edge boundary of size <=3. Every partially split square contributes at least two crossing square edges. Consequently at most one square is split.

If none is split, color each host edge according to the shore of its square. Every host vertex with incident edges of both colors contributes exactly two crossing matching edges (its pair triangle). There can be at most one mixed vertex v. If there is none then all host edges have the same color by connectivity. If there is one, Q-v is connected, so all host edges away from v have the same color by propagation through unmixed vertices. Each of the three incident edges at v has that color as well, since its other endpoint has degree three and is unmixed. This is a contradiction.

If exactly one square is split, call its host edge uv. At most one matching edge crosses. Every vertex outside u,v has its three incident host edges uniformly colored (otherwise two matching edges cross). At either u or v, the two non-uv incident edges may differ, but then the matching edge between their pairs crosses. Hence at most one of u,v, say u, can have its two remaining edges of different colors. If such a u exists, Q-u is connected; the edges of Q-u propagate a single color because all its vertices are uniform on the edges that remain. The two other edges at u have that color at their other endpoints (simple cubic Q, with no second edge to v), contradiction. Therefore all vertices have uniformly colored non-uv edges. Since Q-uv is connected, all nonsplit squares have one color. Each vertex of the split square on the other shore has a matching neighbor in a nonsplit square (the corresponding neighbor pair is one of the other two incident edges at the same host vertex). Thus if there are at least two vertices on that shore, at least two matching edges cross in addition to the two square edges, contradiction. Only one isolated vertex is possible. This proves the connectivity assertion.

## 4. Polynomial reduction from connected regular 3-dimensional matching

Bérczi, Bernáth and Vizer, *A note on V-free 2-matchings*, EGRES Quick-Proof 2015-04, [Theorem 10, p. 7](https://egres.elte.hu/qp/egresqp-15-04.pdf#page=7), state the standard NP-completeness of perfect matching in tripartite 3-uniform 3-regular hypergraphs (citing Garey–Johnson SP2). Each hyperedge contains one vertex from each part X,Y,Z, each vertex belongs to exactly three hyperedges. The cited statement was checked against the actual PDF page on 2026-12-01. We first remove any connectedness ambiguity by a direct joining gadget.

In each nonempty incidence component i, choose an arbitrary hyperedge (x_i,y_i,z_i). Delete it and introduce new vertices a_i in X, b_i in Y, c_i in Z, and three triples
`(x_i,y_i,c_i), (a_i,b_i,z_i), (a_i,b_i,c_i)`.
These new vertices have degree two, and all old vertices retain degree three. This replacement preserves incidence connectivity within the component. We fill the deficits and join the components in a cyclic order, using one gadget on the deficient triple (a_i,b_i,c_(i+1)), with subscripts cyclic. Given any deficient triple (a,b,c), introduce new vertices A,B,C of the respective parts and add
`(a,B,C), (A,b,C), (A,B,c), (A,B,C)`.
Each new vertex has degree three, and each deficient old vertex gains one incidence. Any perfect matching of the resulting hypergraph must use (A,B,C): the other three gadget edges intersect pairwise and each covers only two internal vertices, so none can cover the remaining internal vertex without overlap. Thus all three cross triples are forced absent. Every stretched original edge is now in exactly one of two states: either the internal triple (a_i,b_i,c_i) is chosen and neither external triple is, or both external triples are chosen and the internal triple is not. These correspond bijectively to the original hyperedge absent or present. The padding gadgets join consecutive components, so the resulting incidence graph is connected, and exact matching feasibility is preserved in both directions. The construction is linear size; if the input is already connected it can be left unchanged. This works also for labeled repeated triples, because the incidence graph remains simple.

Now let Q be the incidence graph of the resulting connected hypergraph, with elements on one side and labeled hyperedges on the other. Q is simple cubic bipartite and bridgeless. For the latter, if a bridge cut had one edge, the degree sums on the two bipartition sides of one shore would give 3 times an integer equal to +1 or -1, impossible. An efficient open dominating set B of Q supplies a perfect hypergraph matching by taking exactly the hyperedges in B: every element sees precisely one such edge. Conversely a perfect matching P of the hypergraph yields B=P union X. Every element has exactly one incident hyperedge in P, and every hyperedge has exactly one neighboring element in X. Therefore perfect matching iff efficient open domination in Q iff d(G(Q))=5n/9.

The three parts have equal cardinality r by regularity; there are 3r hyperedges, N=6r and n=36r, so the decision threshold 5n/9=20r is integral. Section 3 guarantees cyclically 4-edge-connected output, and the construction provides its induced square factor. NP membership follows by checking the neighborhood inequalities in polynomial time. This proves NP-completeness with the stated restrictions, not merely oracle hardness. One can regard the restricted inputs as a promise class, or require the supplied graph and factor to pass the polynomial checks (cubic, triangle-free, induced square factor, split triangles, and absence of nontrivial cuts of size at most three); either interpretation yields the same reduction.

## 5. Evidence, scope and priority

[Standard-library Python replay](../sims/triangle-split-agent25.py): all feasible three-pair local configurations (118, six tight), 360 seeded hypergraph matching-preserving connectedness instances (316 YES, 44 NO), each YES dominating witness against the actual expanded adjacency, and 34,095 deletion sets of sizes one through three in G(K4) and G(K3,3). The proof above is analytic and does not rely on these finite diagnostics or on numerical optimization.

Radić–Tepeh, [arXiv:2610.01796v1](https://arxiv.org/abs/2610.01796), establish NP-completeness for 2-connected planar cubic graphs; our result gives a different simultaneous restriction (triangle-free, cyclically 4-edge-connected, square factor, fixed fractional threshold). We do not claim planarity or subsume their result. Scoped searches for (1,2)-domination/1-limited domination complexity on triangle-free and cyclically 4-edge-connected cubic graphs located their 2026 preprint but no matching theorem; comprehensive priority and independent review remain pending. The broad two-thirds upper-bound conjecture and the cyclically 4-edge-connected comparison question outside square factors are not resolved. No additional original-problem count is claimed.
