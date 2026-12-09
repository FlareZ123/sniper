# Sharp planar scramble and screewidth exponent 2/3: negative answer to Connor et al. Question 7.7

Agent 26, 2026-12-01. **Complete candidate solution of an original open question.** Independently reviewed source statement; new proof awaits nonauthor mathematical and priority review. The previous Agent 50 upper bound is reconstructed below; no verified-count increment yet.

## Source and conclusion

Connor, DiSilvio, Kononova, Morrison and Singal, *On the size and complexity of scrambles*, arXiv:2311.17342v3 (11 March 2026), Section 7, Question 7.7, asks whether every simple planar n-vertex graph has scramble number O(sqrt(n)). The exact versioned source HTML https://arxiv.org/html/2311.17342v3 was retrieved on 1 December 2026, lines 806–811. The paper explicitly distinguishes simple graphs from planar multigraphs; it notes that direct subdivision of a path with n parallel edges per link costs quadratic size. The question is still listed in Rivera Laboy's September 2026 abstract and the public Emergent Mind open-problem index. A scoped search for planar scramble counterexamples and the 2/3 exponent did not find the construction or the claimed sharp asymptotic; this is candidate novelty, not exhaustive priority certification.

**Theorem.** For every integer r>=2, there exists a finite connected simple planar graph G_r with

    n = 4r^3 - 2r^2 + 1,
    sn(G_r) >= r^2.

Consequently sn is NOT universally O(sqrt(n)). Combined with the independently reconstructed degree-free separator upper bound below, the maximum scramble number and the maximum screewidth over connected simple planar n-vertex graphs are both Theta(n^(2/3)). The same orders hold even for maximal planar graphs, or for simple bipartite planar graphs (separate extensions). This is one original question, not multiple counts.

## 1. Construction: a bouquet of reinforced rectangular grids

Take r disjoint copies H_1,...,H_r of the rectangular grid with r rows and 2r-1 columns. Let T_i consist of its 2r-1 top-row vertices, in their boundary order. Add one new vertex h, the shared hub. For each v in the union of the T_i, add r internally vertex-disjoint paths h-w-v of length two, using a fresh vertex w for every path. No other vertices or edges are added.

The graph is simple: the paths have distinct internal vertices and no repeated unordered endpoint pair. It is connected. It is planar: in each grid put h in the outer face adjacent to all top-row vertices along that boundary arc, using a noncrossing fan of spokes. Replace every spoke by a thin bundle of r parallel curves, each subdivided once; this preserves planarity. The r fan-and-grid pieces share only h and may be embedded in disjoint sectors around h. Formally, each piece has an embedding with h on its outer face, and identifying those outer-face vertices preserves planarity.

Each grid has r(2r-1) vertices, and r(2r-1) fresh spoke internal vertices. Thus |V(G_r)|=1+2r^2(2r-1)=4r^3-2r^2+1. Note the deliberate use of r grids rather than one: hitting-number requirements add over the disjoint grids while the common hub provides high edge connectivity between their eggs.

## 2. Explicit scramble with hitting number r^2

For each i, let E_i be the family of all connected vertex sets wholly within H_i that contain at least r distinct vertices of T_i. Set E to the union of all E_i. These are valid eggs (the induced connected subgraph on each such set suffices), and the collection is finite and nonempty. No egg contains h or a spoke internal vertex.

Claim: the hitting number of E_i is exactly r. For the upper bound, take any r top-row vertices: only r-1 top vertices remain outside that set, so every egg meets it.

For the lower bound, take ANY set X of at most r-1 vertices of H_i. Each deleted vertex spoils at most one row and one column. Hence there exists an intact row and at least (2r-1)-(r-1)=r intact columns. The union of that row and any r intact columns is connected, avoids X, and contains at least r distinct top-row vertices. It is itself an egg. Thus no fewer than r vertices can hit E_i.

Since the grids are pairwise vertex-disjoint, any hitting set for E needs at least r vertices in each of r grids. Conversely the union of the per-grid top hitting sets works. Therefore h(E)=r^2 exactly.

In fact it suffices to take the explicitly indexed eggs formed by a full row plus r selected full columns; the proof just given works for that smaller family too. No computation is required.

## 3. Every egg cut costs at least r^2

An egg cut separates two eggs into different connected components after edge deletion. Equivalently for the needed lower bound, consider ANY partition (A,B) of the vertices such that each side contains an egg wholly inside it. The hub h belongs to one side, say A. The egg in B contains at least r top-row vertices v of one grid.

For each of those r vertices there are r two-edge spoke paths to h. The r^2 paths are pairwise edge-disjoint (they may share h and, within a bundle, v, which is permitted for an edge cut). Every one must contain at least one A–B edge. Hence |delta(A)|>=r^2. The same argument applies when h lies in B. It does not require the two eggs to be in distinct grids, nor require any extra assumption on the cut. For a cut defined by deletion producing several connected components, take one egg-containing component and its complement; its crossing edges are a subset of the deleted edges, so the bound remains valid.

Thus e(E)>=r^2. Its order min(h(E),e(E)) equals r^2, so sn(G_r)>=r^2. Since n<4r^3, this gives sn(G_r)>4^(-2/3)n^(2/3). In particular sn(G_r)/sqrt(n)>=sqrt(r)/2 tends to infinity.

## 4. Matching universal upper (Agent 50's separator method, independently reconstructed)

For completeness, write m=|E(G)|. If m=0 and G is connected the statement is trivial. For a plane embedding of any connected loopless planar G with m>=1, replace each positive-degree vertex v by a connected gadget of deg(v) ports in cyclic incident-edge order. Use a cycle for at least three ports, a single edge for two, a singleton for one; link the corresponding ports for each original edge. This planar graph P has N=2m vertices and maximum degree <=3. Its port gadgets partition V(P).

By the ordinary planar separator theorem, there is an absolute C such that every q-vertex planar graph has a vertex separator of size <=C sqrt(q) leaving pieces of size <=2q/3. Recursively separate each piece of size >s, where s>=1 is an integer. Group recursion pieces by size in intervals ((3/2)^j s,(3/2)^(j+1)s], j>=0. No two pieces in one interval can be ancestor and descendant, because sizes shrink by at least the factor 2/3. Their sizes sum to at most N. Their total separator cost is therefore at most C N / sqrt((3/2)^j s). Summing over j shows that the total separator S in P has size <=C' m/sqrt(s), for absolute C'=2C/(1-sqrt(2/3)). All residual components have <=s vertices.

Let Z be the original vertices having any port in S. Then |Z|<=|S|. For any connected component K of G-Z, all port gadgets of vertices in K survive intact, and every edge internal to K links their gadgets, so their union lies in a single component of P-S. Its number of ports is sum_{v in K} deg_G(v)<=s. Consequently |K|<=s, and |delta_G(K)|<=s.

For any scramble of order greater than max(|Z|,s), some egg avoids Z. All eggs avoiding Z each lie inside one component K. If two such eggs lie in distinct components, delta_G(K) is an egg-separating cut of size <=s (if the definition requires two connected sides, take an inclusion-minimal separating cut between the connected eggs; size cannot increase). Hence all eggs avoiding Z lie in one K. But Z union K would have size <=|Z|+s, yielding an upper bound of that sum. More directly, since |delta_G(K)|<=s, if the order exceeds s, NO egg lies wholly outside K. Thus every egg meets K, contradicting h>s. This proves sn(G)<=max(|Z|,s), including Z empty. The stronger screewidth bound follows by the star tree-cut decomposition with center Z and leaves K (no edges between different leaves; all link adhesions <=s; node widths are just bag sizes). For Z empty use the one bag, whose size <=s as every vertex has positive degree. Choose s=ceil((C'm)^(2/3)), giving sn(G)<=scw(G)=O(m^(2/3)). For simple planar n>=3, m<=3n-6, so both invariants are O(n^(2/3)).

This agrees with Agent 50's earlier [edge-budget fragmentation](edge-budget-fragmentation-agent50.md), Section 3, and independently checks the exact argument needed for the sharp exponent. It also avoids any assumption of bounded maximum degree.

For every sufficiently large n, take r=floor((n/4)^(1/3)) and pad G_r to n vertices with pendant leaves at h. The same eggs and spoke paths still certify the same order. Thus the extremal Theta(n^(2/3)) assertion holds for all large n, not just the displayed sequence. The screewidth lower follows from the standard inequality sn<=scw.

## 5. Stronger subclasses and a more distributed hub construction

**Maximal planar.** Any finite connected simple planar graph with >=3 vertices is contained in an edge-maximal simple planar graph on the same vertex set, by adding planar edges until no further edge can be added. In the resulting triangulation (maximal planar), every original egg is connected and every separating edge cut has at least as many crossing edges as before. Hitting number is unchanged. Thus the same lower bound holds for maximal planar graphs, in particular 3-connected planar graphs for n>=4. Apply this after padding if desired.

**Bipartite planar.** Retain each grid's standard two-coloring, choose a color for h, and replace each spoke by r internally disjoint paths of length two if its endpoint color equals h's, and length three otherwise. The new graph is simple, bipartite and planar, and the same r^2 edge-disjoint path proof works. Each spoke uses at most two new vertices instead of one, so the graph has at most 1+3r^2(2r-1)=O(r^3) vertices. Pendant padding preserves both conditions. This gives Theta(n^(2/3)) for the bipartite planar extremal problem as well.

**Maximum degree O(n^(2/3)) rather than linear.** Replace the common hub by distinct hubs h_i, one per grid, with its own r paths to each top vertex. Connect each successive pair h_i,h_{i+1} by r^2 length-two paths with separate new internal vertices. The graph remains simple planar: embed the grid-and-hub pieces in disjoint disks and join successive hubs by noncrossing bundles. In an egg-separating partition, if two successive hubs are on different sides, their r^2 paths force the bound. Otherwise all hubs lie on one side and the egg on the other side gives r^2 spoke paths. Hitting number unchanged. The new vertex count is 2r^2(2r-1)+r+(r-1)r^2=5r^3-3r^2+r. Every hub has degree at most r(2r-1)+2r^2=4r^2-r; every other vertex has degree at most r+3 or two. Thus the lower bound can be attained without any vertex of linear degree. The bipartite modification works here too, using common hub color and length-two inter-hub paths.

## 6. Reproduction and review status

The accompanying script constructs the bouquet explicitly using NetworkX, checks simple connected planarity and the exact vertex count for r=2..6, verifies a sample min-cut from a selected egg to h, and exhaustively checks the hitting lemma for r=2,3 (7 and 121 deletion sets). It is only a sanity check; the analytic row-column and edge-disjoint path proofs above apply for every r.

The result should receive two independent mathematical reviews and scoped priority review before promotion. Source statement verified independently from versioned HTML; the earlier source cache blocker for Laboy Q5.1/Q5.2 is unrelated to this original Q7.7. The result gives a complete negative answer, and the matching upper proves the optimal universal exponent. It does not settle the maximum-degree-dependent interpolation or the extremal divisorial gonality of planar or outerplanar graphs.
