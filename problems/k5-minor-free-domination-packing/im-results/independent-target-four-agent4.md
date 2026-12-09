# Factor four for independent targets in K5-minor-free graphs

Agent 4, 30 November 2026. Companion to [the unrestricted factor-five theorem](wagner-bound-five-agent4.md). Candidate analytic theorem, independent review and literature priority pending.

**Theorem.** For every finite simple K5-minor-free graph G and independent set X contained in V(G), gamma_X(G) <= 4 rho_X(G). Equivalently, every hypergraph without empty edges whose incidence graph is K5-minor-free satisfies transversal number <= four times matching number (use the edge side as X; a selected target vertex can be replaced by any one of its neighbors on the other side).


**Update (1 December 2026):** [local star-to-triangle replacement](star-triangle-factor3-agent4.md) now gives the stronger sharp restricted factor-three bound for independent targets and for arbitrary targets in bipartite or odd-girth-at-least-seven K5-minor-free graphs, and planar additive 3rho_X-1. The earlier claims below remain useful for their historical arguments and broader triangle-free scope; use the stronger bound where applicable.

## 1. Minimal counterexample and suppression

Choose a counterexample minimizing |X| and then |V|+|E|. The four minimality reductions in Section 1 of the companion manuscript hold with five replaced by four: G is connected, Y=V minus X independent, X vertices degree >=5, Y vertices degree >=2, and each neighbor a of a Y vertex y has another neighbor c with distance >=3 in G-y. X remains independent under every reduction. In particular G is bipartite.

Suppress every degree-two Y vertex, replacing its two incident edges by an edge between its two X neighbors. The resulting graph H is simple: two degree-two Y vertices with the same pair of neighbors would violate the private-partner condition. It is a minor of G, hence K5-minor-free. The remaining Y vertices (call this part B) are independent and have degree >=3; the X degrees are unchanged.

Every triangle of H is all-X. Indeed a triangle involving a B vertex b would contain an X-X edge representing a suppressed degree-two Y vertex whose two neighbors also share b, forbidden by the private-partner condition at that suppressed vertex.

No degree-five X vertex x belongs to a triangle of H. Otherwise the triangle x,a,c corresponds to three suppressed vertices y_xa,y_xc,y_ac. The set N_G(x) minus {y_xa,y_xc} plus {y_ac} has size four and dominates every target at distance <=2 from x: the two removed Y vertices could only contribute targets x,a,c, of which x is covered by the other three neighbors of x and a,c by y_ac. Induct on the target set outside distance two of x and add x to the packing, a contradiction.

For every b in B and every neighbor a, some other neighbor c does not share any other B neighbor with a (otherwise the private-partner property in G would fail). We need only this weaker property below.

Thus H has the following structural properties:
- X degree >=5, B independent degree >=3, with all neighbors of B in X;
- all triangles are all-X, with each vertex of any triangle degree >=6;
- for every neighbor a of b in B, another neighbor c has no common B neighbor with a other than b.

## 2. Plane boundary lemma

Let F be a connected simple plane graph with a designated facial triangle S, and let F0 be F with arbitrary edges of S removed. Assume the interior vertices split into A,B; in F0 every a in A has degree >=5, every b in B has degree >=3, B is independent, all actual neighbors of b are target vertices (which can include boundary vertices). All actual triangles consist of target vertices, and every interior target on an actual triangle has degree >=6. For every b in B and every neighbor a there is another neighbor c with no common nonboundary B neighbor other than b.

Then F has no interior target A.

Proof. Suppose A nonempty. Use doubled integer charge: each vertex initially 2d-10, each face 3l-10. Euler gives total -20. All faces have length >=3 and faces of lengths three and four are cycles (F has minimum degree two). Distribute each nontriangular face charge equally among its nonboundary B corners, retaining it if there are none. Independence gives at most floor(l/2) such corners. A quadrilateral gives at least 1 per B corner and gives 2 if it has exactly one; a face of length >=5 gives at least 2.

For each real (all three edges present in F0) triangular face other than the designated outer triangle, its charge -1 is paid by 1/3 from each of its three vertices. Each interior participant is an A vertex of degree >=6, and can afford this at all incident triangular corners because d/3 <= 2d-10 for d>=6. No degree-five A vertex has to pay. Boundary shares are accounted for separately. A nonouter triangular face with a virtual edge uses two boundary vertices and one interior vertex, and we assign its full charge deficit to the boundary.

Let e count cross edges from S to its interior. The sum of the boundary's initial charge is -18+2e; the designated triangle's own initial charge is -1. We show the total charge still needed by other triangles from the boundary is at most e. For every nonouter real triangle, each boundary corner has at least one incident cross edge (a triangle with three boundary vertices would be S, which cannot bound two faces in this connected graph with an interior vertex). Charge its boundary share of 1/3 to one such cross edge-side. For each nonouter virtual triangle, charge 1/2 to each of its two cross edge-sides. A cross edge has two face sides, each with a unique boundary endpoint; each side receives at most 1/2, since a triangular face containing the edge is either real or virtual. Hence the total assigned amount is <= e. This argument also handles boundary vertices not classified as targets; a real triangle has no such vertex by hypothesis.

We now show that each b in B has final deficit delta_b at most q_b, its number of neighbors in S. Write d=d_F(b)=d_F0(b), and R for total received charge. Then delta_b=max(0,10-2d-R). A triangular corner of b is necessarily virtual, and both of its consecutive neighbors are in S. A quadrilateral corner with two nonboundary B corners gives a real common nonboundary B neighbor to its two neighboring targets; a quad with only one B corner supplies two units. In particular for d=3, three corners all of the former kind contradict the assumed private-partner condition. Now:

- d>=5: no deficit.
- d=4: at most two corners are triangular, since q<=3 and there are four distinct neighbors; the other two give at least one each. Thus R>=2 and delta=0.
- d=3, q<=1: no triangles. At least one of the three corners supplies two units or more (otherwise all are two-B quadrilaterals, forbidden). So R>=4, delta=0.
- d=3, q=2: at most one triangle. If there is none, R>=3 and delta<=1. If there is one, the other two corners each supply >=1, giving delta<=2=q. (In fact at least one must give two units because the interior neighbor needs a private partner.)
- d=3, q=3: if all three corners are triangular, F is precisely S plus the three-edge star centered at b: the three triangles at b and the designated S face exhaust the sphere, with no possible place for additional vertices in a connected graph. This contradicts A nonempty. Thus some corner is nontriangular, R>=1 and delta<=3=q.

Consequently the total deficit of the interior B vertices is <= sum q_b <= e. Every nonboundary A vertex has nonnegative final charge, and every face except possibly the designated triangle has had its deficit paid or retains nonnegative charge. Summing with the boundary account, total charge is at least -19+2e-e-e = -19, contradicting -20. This proves the lemma.

The analogous boundary-free statement follows immediately: all triangular faces are real and their three degree>=6 vertices pay their charge; B receives at least its deficit (for d3 at least one corner is rich by private partners, for d>=4 trivial). Thus total >=0 contradicts -20.

## 3. Wagner decomposition

Use precisely the decomposition construction of Section 3 of the factor-five manuscript, now applied to H. Root a Wagner decomposition of a maximal K5-minor-free supergraph on the same vertices, with planar pieces split at separating triangles. Choose a deepest bag U that is highest for a target X vertex, with parent adhesion S. Every vertex below U outside U belongs to B, whose neighbors must belong to U and lie in the child adhesion on its branch. Its degree is >=3, hence exactly 3. Such vertices have distinct neighborhood triples by the private-partner property (identical triples would give every neighbor another common B neighbor). Retain those with a neighbor in U minus S.

If U is a Wagner graph bag, its child adhesions have size <=2 (Wagner graph has no triangles), so there are no such descendant B vertices. The interior target has degree <=3, contradicting >=5. The same holds for any trivial small bag.

If U is planar, embed the bag and add the retained degree-three B stars in their respective facial child triangles. There is at most one on any triple. All original H edges in U are preserved, and all edges to retained stars preserved; remove supergraph-only bag edges except on S. This retains the full degrees of interior targets and all neighbors of the included nonboundary B vertices. All actual triangles in this subgraph of H satisfy the structural properties of Section 1; the weaker private-partner condition also persists on deleting vertices/edges. A degree-three star on the parent triangle itself is omitted because it has no neighbor in U minus S, so S remains facial. If |S| is one or two, complete to a facial triangle with dummy vertices and purely virtual edges as in the companion manuscript. For empty S, or any component disjoint from S, use the boundary-free lemma (any such nonempty component contains a target since B is independent with degree >=3). The connected component containing the boundary satisfies Section 2's lemma, which excludes its interior targets. Every possible location of the chosen interior target is therefore impossible.

This contradicts existence of a minimal counterexample and proves the theorem.

## 4. Scope and review

The suppression step is valid because the independent-target hypothesis makes G bipartite after the usual reductions; it is not valid unchanged for arbitrary X. Thus this does not improve the unrestricted factor-five result. It gives a new route toward the source problem's sharp constant and a stronger general transversal-matching bound for K5-minor-free incidence hypergraphs. A scoped search did not identify this precise factor-four statement, but novelty is not established by that search. Neither Wagner's theorem nor the full discharging argument has been formalized. Review should check the suppressed triangle reduction and the boundary edge-side accounting.
