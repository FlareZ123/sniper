# Bipartite vertex-cover matching: arbitrary residual path lengths and most cycles

Agent 37, 2026-12-01 UTC. Candidate partial theorem; independent mathematical review and external priority pending. The unrestricted Boyer–Goddard–Henning question ([arXiv:2606.18172v1](https://arxiv.org/abs/2606.18172v1), §§5.2,7) remains open.

This extends the [short-component matching theorem](defect-port-closure-agent37.md) by dispensing with its alternating-chain decomposition entirely. A collapsed graph on a red vertex cover and defect units has an ordinary matching whose edge-cover cost is bounded by an actual packing in G via Tutte–Berge.

## 1. General matching principle

Let P be a maximum packing of a connected simple subcubic G, A=N(P) minus P and U=V(G) minus N[P]. Write R=G[U] (red edges), and join two U-vertices by a blue edge if they have a common A-neighbor. The exact distance-at-most-two conflict graph on U is R squared plus the blue edges. A core vertex (red degree two) has a unique A-neighbor and hence a unique P-center at distance two.

A special P6 component of R has path positions 0,...,5 and full bins with U-neighbor pairs {1,4}, {2,5}, {0,3}. The bins need not be named explicitly. Its endpoints each have at most one other A-neighbor. Let the defect components be all P2 components and all special P6 components; each defect has two endpoint ports. Let s be the number of special P6 components. Distinguish their four internal vertices from all other port vertices.

Choose a red vertex cover Q of the union of the other nonisolated red components. It may consist of any residual vertices, not necessarily cores. Form F on Q and all defect endpoint ports: use the actual red-square and blue conflicts and add a partner edge between the endpoints of every defect (artificial if necessary). A *transversal* contains all of Q and exactly one endpoint of every defect. Suppose some transversal induces a bipartite graph.

**Matching principle.** Under these assumptions iota(G)<=2rho(G). More generally, suppose some red components are set aside, with an explicit isolation scheme of cost b and a packing T of b original P-centers at distance >=3 from all vertices of the chosen transversal and from the special-P6 extreme cores (positions 1 and 4). Then the same inequality holds after including the set-aside components.

Proof. Build a simple collapsed graph B with each Q-vertex represented individually and each defect represented by a single vertex. Use an edge between distinct collapsed vertices whenever a corresponding edge of F exists. Thus each edge of B has actual representatives at distance at most two in G: red-square or blue. The artificial partner edges disappear on collapse. Let n=|V(B)| and nu(B) be its maximum matching size.

Take a maximum matching of B. For each matched edge choose a vertex in the intersection of the closed neighborhoods of its two actual representatives. Such a vertex exists because their distance in G is at most two: use their common red neighbor, their common A-neighbor, or one endpoint of an edge. For each unmatched collapsed vertex choose its Q-vertex or either defect endpoint. These n-nu(B) choices dominate every Q-vertex and at least one endpoint of every defect. This isolates all edges of the Q-covered components and every P2. In each special P6 add one red vertex, position 3 if endpoint 0 is dominated, or position 2 if endpoint 5 is dominated, isolating all its red edges. Add the b set-aside isolators, if present, and retain P, which already isolates every edge incident to N[P]. Thus

    iota(G) <= |P| + s + b + n - nu(B).

For the matching lower bound, fix the bipartite transversal. Given X subset V(B), take any connected component D of B-X. Expand it by using the corresponding chosen transversal representative at each vertex; there are exactly |D| representatives, and their conflict graph is bipartite as an induced subgraph of the transversal. It therefore has an independent set of at least ceil(|D|/2) vertices. Distinct components of B-X have no conflict edges between their representatives, because any such edge would induce an edge of B-X. Tutte–Berge yields an independent set W of actual residual ports with

    |W| >= max_X sum_{D component of B-X} ceil(|D|/2)
          = max_X (n-|X|+odd(B-X))/2
          = n-nu(B).

For each special P6 choose its core at 4 if its endpoint 0 is in W, its core at 1 if endpoint 5 is in W (either if neither). These choices are mutually compatible with W: within their own path the selected extreme is at distance at least three from the chosen endpoint; its only possible blue neighbor is the unused opposite extreme, since their common full bin contains exactly those two U-neighbors. Across components they have no red-square conflicts. They supply s more packing vertices. The optional T is compatible with every selected vertex by hypothesis, giving b additional packing vertices. Therefore rho(G)>=s+b+n-nu(B), and the isolation upper bound proves iota<=2rho. QED.

Note the distinction between the matching and packing graphs: the matching may use either endpoint of a defect, even an endpoint not present in the fixed bipartite transversal. This is valid because the isolation construction needs only one endpoint dominated. The Tutte–Berge lower bound uses the fixed transversal and applies to components of the larger collapsed matching graph, so no equality of the two graphs is assumed.

## 2. Bipartite core vertex covers for arbitrary lengths

For a path of order m>=3, choose the following internal vertices:
- if m is odd: 1,3,...,m-2;
- if m is even: 1,3,...,m-3,m-2.

These are a red vertex cover. Consecutive chosen positions differ by two, except possibly the final gap of one. No two consecutive gaps are both one, so the induced red-square conflict graph is a path (or a singleton).

For a cycle of order m>=3 other than five, put t=2ceil(m/4), an even integer. Choose t cyclic positions with gaps all in {1,2}, exactly 2t-m gaps of one and all remaining gaps two. The gaps of one can be placed nonconsecutively: their number is between zero and three; for m=3 or 4 the claim is immediate, for m>=6 the case of two gaps has t>=4, and the case of three gaps has m>=9 and t>=6. The gap sum is m. The selected positions are a red vertex cover. Except when t=2 (one conflict edge), the induced red-square graph is exactly the even t-cycle: two nonconsecutive positions cannot be at red distance at most two, because no two consecutive gaps have sum two. Thus it is bipartite.

These statements are purely about the red graph. To control additional blue edges, take P to minimize |E(R)| among all maximum packings. Lemmas 4–5 of the [private-core manuscript](private-core-groups-agent37.md) prove that a full bin joining two nonadjacent cores can occur only in a special P6, a paired-P3 configuration, or the whole Petersen graph. A paired-P3 configuration has two red P3 centers sharing their unique full bin; this blue edge joins two otherwise singleton core-port graphs. Thus for a non-Petersen G, exclude all special P6 and C5 components, and choose Q as above on all remaining red paths of order >=3 and cycles. The induced conflict graph on Q is bipartite: within each component the red-square graph is bipartite, blue edges between adjacent cores are redundant, and the only remaining core-core blue edges pair singleton P3 ports. There are no other cross-component core-core blue edges by the cited classification.

## 3. Main corollaries

**Theorem.** Let G be connected simple subcubic, not Petersen, and let P be a maximum packing minimizing residual edge count. Construct Q as in Section 2, omitting P2, special P6 and C5 components. Let D consist of P2 and special P6 components. Suppose the following conditions hold:

1. One can choose one endpoint of each D-component such that every chosen endpoint has at most one blue neighbor among Q and the other chosen endpoints. A stronger, easy-to-check sufficient condition is that each P2 has an endpoint of blue degree at most one to Q and all defect endpoints, while special P6 endpoints already satisfy this bound automatically.
2. For every red C5, there are two distinct core-group centers in P that are at distance at least three from all chosen defect endpoints.

Then iota(G)<=2rho(G).

Proof. The core-port graph Q is bipartite by Section 2. Every chosen endpoint has at most one neighbor in the expanded transversal (all other defect partners removed; no red-square edges between residual components). Adding such vertices to a bipartite graph preserves bipartiteness, since they form isolated vertices, isolated edges, or leaves. This proves the matching-principle hypothesis.

For every set-aside C5 select the two stated centers for T and plan two red isolators (for instance red positions 0,2). All C5 core groups are exclusive to one component: a core group meeting two different components must consist of a pair sharing a bin, and the minimum-red-edge classification permits this only in paired P3 components. No center selected for one C5 is therefore a center selected for another. Every Q-core and every special-P6 extreme core is private to its own center, outside the C5 groups, so is compatible with T. The chosen endpoint compatibility is exactly Condition 2. The centers of T are mutually compatible as members of P. With b=2 times the number of C5 components, the matching principle applies. QED.

A C5 always has at least two core-group centers under the minimum-red-edge choice: if all five cores were private to one center, at least one bin would contain two C5 cores. If those are adjacent, its closed red neighborhoods omit the fifth core, violating the private-pair constraint between that full bin and the fifth core. If nonadjacent, the minimum-red-edge classification excludes a non-Petersen cycle. Thus the center-count part of Condition 2 is automatic; only port compatibility needs checking.

**Unconditional subfamily.** If the minimum-red-edge maximum packing has no P2 and no C5 residual components, all hypotheses are automatic. In particular every remaining path, including every ordinary nonspecial P6 or arbitrarily long path, and every cycle other than C5 is allowed together with any number of special P6 gadgets. This strictly extends the earlier no-P2 short-component theorem, which was restricted to P3/P4/P5/C3/C4 and special P6.

**Further subfamilies.** If C5 components do occur, it suffices to choose endpoints avoiding two designated centers per C5; in particular this is automatic when no defect endpoint contacts any C5 core group. If P2 components occur, any endpoint of total G-degree at most two has blue degree at most one, so the first condition holds whenever every residual P2 has such an endpoint. More generally the full bipartite-transversal criterion of Section 1 may hold even when some chosen endpoints have two blue neighbors (for example if they attach to the same bipartition side). The first condition is only a sufficient check, not a necessity.

## 4. Remaining obstruction

The two outstanding difficulties are now explicit:
- P2 components whose endpoint choices cannot be arranged into a bipartite transversal with the core-port cover. Both endpoints may have two blue incidences. The port cover may be changed (e.g. use an alternative vertex cover with noncore endpoints), since Section 1 does not insist on the canonical core-port choices.
- C5 components for which the defect endpoints cannot avoid two private group centers. A C5's core square is a clique, so its vertex cover cannot itself be two-packed; ambient maximum-packing exchanges or a modified credit must supply the second isolation unit.

No complete original solution, external novelty, or independent acceptance is claimed. The matching principle and explicit vertex-cover constructions are analytic; only the minimum-red-edge structural classification is inherited from the earlier manuscript.
