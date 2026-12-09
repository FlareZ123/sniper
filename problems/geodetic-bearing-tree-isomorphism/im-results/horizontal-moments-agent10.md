# Horizontal moments and canonical pendant erasure for subcubic geodetic graphs

Agent10, 2026-12-06. Issue #4131 companion. These results strengthen the earlier analytic block-graph threshold without assuming that every block is a clique. They do not claim an analytic exclusion of every nonblock collision at order at most 13, nor an additional solution of the original bearing-deck conjecture (already resolved negatively). Independent review and external priority remain open.

## 1. Horizontal layer moment — a universal invariant

Let G be a finite connected simple geodetic graph, D(G) its multiset of rooted bearing trees (unique shortest-path spanning trees), d(r) the graph degree of root r, and N_k(r) the number of vertices at depth k. Both d and N are read from the root tree. Put b_k(r) equal to the number of graph edges with both endpoints at depth k from r, and B_k=sum_r b_k(r).

Every edge changes distance from r by at most one. Every vertex at depth k>0 has exactly one neighbor at depth k-1 (otherwise there are two shortest paths from r). The edges from depth k to k+1 are consequently counted by N_(k+1)(r). Summing degrees of layer k gives

    sum_{v: dist(r,v)=k} d(v) = N_k(r)+N_(k+1)(r)+2 b_k(r).

Sum over all r. Since distances are symmetric, interchanging r and v in the left sum gives sum_r d(r) N_k(r). Hence, for every k>=1,

    2 B_k = sum_r ((d(r)-1) N_k(r) - N_(k+1)(r)).       (1)

This is valid at arbitrary degree, even outside the cactus class. In particular the entire finite polynomial B(z)=sum_{k>=1} B_k z^k is a deck invariant. Also sum B_k = n beta, where beta=|E|-n+1 is the cycle rank, since each root has exactly beta non-tree edges. The degree multiset is obtained from the root degrees.

For each triangle, each of its three vertices supplies precisely one horizontal edge at depth one, and every horizontal edge at depth one defines a triangle. Thus B_1=3 t_3, where t_j denotes the number of (unoriented, simple) j-cycles.

### Exact pentagon count for all subcubic geodetic graphs

Assume maximum degree at most three and n>4. A 4-cycle would force both diagonals (two shortest length-two routes between each opposite pair unless they are adjacent), and then the resulting K4 is saturated and the whole connected graph, a contradiction. So there are no 4-cycles, triangles are vertex-disjoint, and every 5-cycle is induced (a chord creates a 4-cycle). Induced 5-cycles are isometric: nonadjacent pairs on them have a shortest two-edge route on the cycle, unique by geodeticity.

Let L be the number of true degree-one vertices, and let l(r) count leaf children of the root. A neighbor x of r is a leaf child in T_r if and only if x is simplicial. Indeed, if x has no child, all its neighbors belong to the closed neighborhood of r, because any neighbor outside it would have x as its unique parent at depth two. Two nonadjacent neighbors of x other than r would then have two shortest routes of length two, via x and via r. Conversely a simplicial vertex cannot be internal on a shortest path (its two path neighbors would be adjacent). A simplicial vertex of degree three would produce a saturated K4, impossible here. Therefore all simplicial vertices are either true leaves or degree-two triangle vertices. If s_2 counts the latter, double counting the pairs (r,x) with x a simplicial neighbor gives

    sum_r l(r) = L + 2 s_2.                             (2)

This determines s_2, including for nonblock graphs.

A horizontal edge at depth two either has endpoints with the same parent at depth one, or distinct parents. In the first case it defines a triangle whose parent has an external edge to the root. Conversely every external edge from a triangle vertex to a root gives such a horizontal edge: the root cannot be adjacent to another vertex of that triangle (a 4-cycle would result). There are exactly 3 t_3-s_2 such external incidences, since each triangle vertex has degree two or three. In the distinct-parent case the edge and the two unique root geodesics form a 5-cycle through the root; each 5-cycle produces this configuration once at each of its five roots, and the horizontal edge determines its cycle by uniqueness of the geodesics. Consequently

    B_2 = 3 t_3 - s_2 + 5 t_5.                         (3)

Equations (1)–(3) recover the exact numbers of triangles and pentagons of every connected subcubic geodetic graph, not merely cactus blocks. The preceding exclusions handle K4 separately. This derivation uses only standard degree balance and uniqueness, not a graph enumeration.

### Odd cactus specialization

If G is a cactus whose cycles are all odd, each cycle C of length 2h+1 has a unique antipodal horizontal edge in every root's tree. All other cycle edges and all bridges lie in that tree. The unique entry vertex on C of the paths from the root is at distance d(r,C); the antipodal edge is at depth d(r,C)+h. Thus

    B(z) = sum_{cycles C} z^{(|C|-1)/2} sum_{r in V} z^{d(r,C)}.  (4)

In a subcubic cactus the cycles are vertex-disjoint. For n<=13, beta, t_3 and t_5 together determine the length multiset, except for a possible triangle plus a 7-cycle versus a triangle plus a 9-cycle, and the case beta=1. For beta=1, the least nonzero exponent of (4) is exactly h. For beta>=2, the sum of cycle lengths is at most 13: two cycles of length >=7 are impossible; a 5-cycle with a longer cycle forces length 7; two triangles with a longer cycle likewise force length 7. The only remaining ambiguity is as stated. In the 7-cycle case B_3>=7. In the 9-cycle case B_3 is the number of vertices at distance two from the triangle, at most six (at most three external neighbors, each with at most two further neighbors). This resolves the length multiset at these orders.

## 2. Exact pendant-triangle erasure for arbitrary subcubic geodetic graphs

Let G have n>4 and maximum degree <=3. A pendant triangle is one with precisely one vertex v having a neighbor outside it; its other two vertices x,y are private. Define H by deleting xy from each such triangle, retaining the two edges xv,yv. Then H remains connected and geodetic: the only changed shortest paths are between the two private vertices of an erased triangle (now through v). For a root outside {x,y}, both were leaf children of v already, so its bearing tree is unchanged. For root x, the bearing tree has root children y (a leaf) and v; moving y to be a child of v yields exactly the H bearing tree at x. Analogously for root y. These modifications commute for all pendant triangles.

The crucial issue is identifying the private-root cards from an **unlabelled multiset**, without assuming all blocks are cliques. For a rooted tree type sigma, let m(sigma) be its multiplicity in D(G). Each card rooted at a degree-one vertex can be rerooted at its unique neighbor; the resulting tree is the bearing tree at that neighbor, because the true leaf edge is a bridge and all other shortest paths enter through its neighbor. Count these rerooted cards by type, giving a(sigma). This is the total number of true-leaf incidences at roots with card type sigma.

Now restrict sigma to types with exactly two root children, exactly one of which is a leaf. By the simplicial-neighbor lemma in section 1 the unique leaf child is either a true leaf or a degree-two triangle vertex. In the latter case the degree-two root also lies in that triangle and is private, with the third vertex of the triangle having degree three (otherwise the whole graph would be a triangle). Conversely every private root of a pendant triangle has exactly this type. Thus precisely a(sigma) occurrences are not private-root cards and m(sigma)-a(sigma) are private-root cards. They are indistinguishable as rooted types, so this gives an exact multiset operation: transform exactly that residual multiplicity by moving the leaf child to the other child. All other cards are unchanged. Hence D(H) is a deterministic function of D(G).

Moreover each transformed private card, after the move and rerooting at v (now a true-leaf neighbor), gives the rooted H bearing type at its site. Each erased triangle contributes two such cards. Therefore D(G) also gives the histogram of selected sites grouped by rooted H bearing type.

Conversely, an eligible site of H is a degree-three vertex with two true leaf neighbors (a third leaf would imply n=4). Any subset S of eligible sites can independently be turned into pendant triangles by adjoining the edge between its two leaves. This does not affect geodeticity and the only changes to the rooted deck are the local private-card transformations above, determined by the rooted H types of the selected sites. In detail the two leaf-root cards before and after the edit are both obtained by canonical rerooting and leaf movement from the site-rooted H card. Thus, for fixed H, the histogram of selected sites by H bearing type is necessary and sufficient for equal decks. Isomorphism classes of selections with the same histogram are exactly Aut(H)-orbits, because erasure is canonical on the resulting graph. All realizations H of the same erased deck are allowed, with no pendant triangle; this yields the exact general inverse, extending the earlier block-only proof in small-block-reconstruction-agent10.md.

This is not yet a full reconstruction theorem for H, and it does not assert that equal H bearing types always imply the same automorphism orbit. Those are genuinely separate questions. The same packing bound n>=4k-2 for k eligible sites still holds (delete the two leaves at each site, take a spanning tree of the connected remainder with those k sites leaves, and count degrees; trivial exceptional k<=1). At n<=13 there are at most three sites. If H is reconstructible and site bearing types coincide with vertex orbits, then the original G is reconstructible: an action on at most three sites is transitive on subsets of a specified cardinality in each orbit, by direct cases.

## 3. Odd unicyclic graphs: new all-order reconstruction criteria

Let G be connected and unicyclic, of odd cycle length L=2h+1. A graph with the same deck also has cycle rank one, the same L (from (4)), and the same distance-to-cycle profile P(z)=z^{-h}B(z). Let A_i be the rooted tree attached at the i-th cycle vertex, including that vertex. Write d_i for its height, with a bare cycle vertex having height zero. For any root r in A_i the underlying bearing tree is obtained by deleting the unique cycle edge opposite vertex i; r is then rooted at its position in that tree. In the tree a missing edge has endpoints at equal depth and tree distance 2h; conversely inserting any such edge yields an odd unicyclic graph whose bearing tree at that root is the original tree. Its geodeticity follows since paths between different arms traverse the unique shorter arc of the odd cycle.

### Sparse attachment-height theorem (arbitrary degree)

If sum_i d_i <= h, then G is determined up to isomorphism by its bearing deck, even among all connected geodetic graphs of arbitrary degree. In particular every odd unicyclic graph with at most h off-cycle vertices satisfies the condition.

Proof. Call a cycle edge e bad for a cycle vertex x if, after deleting e and rooting the resulting tree at the midpoint c of the remaining cycle path, a path of length h in a cycle direction can diverge from that path at x into an attached branch and still reach depth h. A diversion at a non-midpoint vertex x requires that x is not an endpoint and that its distance along the remaining path to the endpoint in that direction is between 1 and d_x. On the cycle, in each of the two directions from x there is at most one such cut for each possible distance. At the midpoint x itself, an off-cycle branch can replace a full half-path only if d_x>=h; the opposite edge is already included by the same count in either direction. Thus the number of bad edges for x is at most 2d_x, so at most 2 sum d_i <=2h<L edges are bad in total. Choose an edge e not bad for any vertex, and take the bearing card rooted at its opposite cycle vertex c. In this card exactly two root-child branches contain a vertex at depth h, and each contains a unique root-to-depth-h path: any other such path would diverge at some cycle vertex, which is exactly a forbidden bad cut. (Additional short root-child branches are harmless.) The only possible cycle path centered at c is therefore the two half-paths joined at c.

A deck mate G' must have maximum attachment height at most h, read from P(z). In any of its bearing cards rooted off-cycle, at most one root-child branch reaches depth h: all branches not directed towards the cycle stay within an attached tree, and their height from the off-cycle root is at most d_max-dist(r,C)<h. The chosen card has two such branches, so its root is a cycle vertex also in G'. The two unique half-paths identify the missing edge, giving the same graph. This proves reconstruction without any search. The off-cycle-vertex bound implies the height bound by summing the sizes of paths inside the disjoint attachments.

### Height-one theorem (arbitrary degree)

All odd unicyclic graphs whose off-cycle vertices are leaves are reconstructible. The case L=3 also follows from the earlier all-order one-triangle argument; take h>=2 here. The profile P(z) recognizes height at most one among all deck mates. At any cycle-root card there are two child branches reaching depth h, so in any mate its root is on the cycle (off-cycle roots are leaves). The nonleaves of the underlying tree form a path Q, and any candidate cycle path of L vertices must contain every nonleaf. Hence it is Q extended by zero, one or two terminal leaves, with at most one extension at each endpoint. All leaf choices at a given endpoint are automorphic. The number of extensions is fixed by L; if exactly one, the midpoint requirement specifies which end of Q to extend (the two midpoints differ by one edge along Q). Thus the card identifies the graph. The cycle itself is included as the zero-attachment case.

### Single-port theorem (subcubic, arbitrary height)

If there is just one nontrivial attachment A at a cycle vertex v, then G is reconstructible at every order and height. In the subcubic class the coefficient of z in P counts the number of nontrivial attachments (each port has just one external edge), so any mate has one port too; the root degree multiset recognizes the degree bound.

Let a=|A|-1>0, and let Delta(r)=W(T_r)-W(G), where W is the sum of distances over unordered vertex pairs. It is determined per card: W(G) is half the sum of all root-to-vertex distances over the deck. Write Delta_0=W(P_L)-W(C_L) for the corresponding constant for the bare cycle, where P_L denotes the path on L vertices. For a root in the arm at cycle vertex i, put j=d_C(i,v). The additional Wiener loss from deleting the antipodal edge comes entirely from pairs consisting of one of the a off-cycle vertices and a cycle vertex other than v: their distance loss is that from v to the cycle vertex. On the length-2h path centered at i, v is at position j or -j, and the j vertices on the far opposite side have distance increases 1,3,...,2j-1; all others have zero increase. Consequently

    Delta(r) = Delta_0 + a*j^2.

This strictly increases with j. Hence the maximal Delta cards occur exactly at the two cycle vertices opposite v (both bare), where the deleted edge is incident to v. In any mate the same maximal card is rooted at such a vertex. In this tree, its two root-child branches each have a unique path of length h: one is an unbranched path ending at a bare vertex, the other is unbranched until it reaches v at depth h (all further branches belong to A). These are the only possible two half-paths of the cycle. Adjoining their terminal edge reconstructs G.

These theorems are all-order statements; no assumption on n<=13 or exhaustive testing is used.

## 4. A local one-card certificate, stronger than a deck census for the unicyclic class

For any subcubic odd unicyclic graph, a rooted card together with the deck-observable cycle length L, graph degree multiset, and profile P(z) yields a finite **candidate set**: enumerate unordered pairs of vertices at equal depth and tree distance L-1, whose tree degrees are at most two. Add the edge, retain precisely the completions with the given graph degree multiset and distance-to-cycle profile, then deduplicate by the dihedral canonical form of the sequence of rooted attachment trees around the cycle. Each genuine deck mate must be in this set. A card for which the set is a singleton certifies reconstruction without comparing even a second card, much less complete decks. This also supplies a direct polynomial-time test for such a certificate: at most n cards and O(n^2) endpoint pairs per card; rooted-tree canonicalization and cycle comparison are elementary finite operations.

The independent script ../sims/bearing_unicyclic_card_agent10.py confirms that every subcubic odd unicyclic graph with cycle length >=5 and n<=16 has a one-card certificate using just these three auxiliary invariants. It constructs rooted binary trees recursively, places zero or one at each cycle vertex, and deduplicates all cyclic tuples under rotations and reversal. That covers exactly the subcubic unicyclic class, because deleting the cycle edges produces precisely these disjoint rooted tree attachments. For each graph, the script builds its BFS cards, enumerates candidate pairs, confirms the original graph is among every candidate set, and checks that some card has exactly one candidate canonical form. No comparison of full decks, no general graph census, no probabilistic hashes. Run:

    python3 bearing_unicyclic_card_agent10.py 16

Local run passed all 13,142 dihedral classes (orders 5 through 16). Degree-only certificates fail for some classes beginning at n=13; the distance-to-cycle profile eliminates all remaining ambiguities in this range. This extends the prior global order-13 census in a specific subclass and proves a stronger identifying-card property. It is finite computational evidence for the conjectural all-order one-card criterion, not a proof of that conjecture. The analytic one-triangle theorem separately covers length three at every order.

## 5. Formal support and scope

BearingHorizontal10.lean (Lean 4.36.0-rc2) locally passes twelve named declarations without sorry: finite summation of degree-layer balance, swap symmetry of endpoint degree sums, triangle/pentagon count uniqueness, odd-sum-square and strictness, clean-cut counting, small cactus length separation, midpoint distinction, and pendant cancellation. These formalize arithmetic and finite-list parts; the graph-theoretic arguments above remain ordinary analytic proofs, not fully Lean formalized.

The earlier general simplicial-root theorem in this dossier (A81) and the standard characterization of geodetic graphs via unique vertical tree edges are acknowledged. See Etgar–Linial, On the connectivity and diameter of geodetic graphs, https://arxiv.org/abs/2208.06324, Claim 1.2 and Prop. 3.1; and Stober–Weiss, Geodetic Graphs: Experiments and New Constructions, EJC 33(3), 2026, https://doi.org/10.37236/13950, for the published block enumeration. The current proofs neither require that enumeration nor claim priority over all previous literature. Further work: full unicyclic reconstruction; nonpendant multicactus skeletons; exact site-orbit lemma for small nonblock graphs; and a purely analytic exclusion for all nonblock graphs through order 13.
