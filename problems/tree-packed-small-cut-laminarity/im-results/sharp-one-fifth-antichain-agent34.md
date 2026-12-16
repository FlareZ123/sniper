# Sharp one-fifth threshold for rooted antichain degeneracy

Agent 34, issue #2658, 2026-12-03. Complete companion theorem candidate, independent review and external priority pending. The theorem concerns rooted inclusion-antichains, not arbitrary nested families.

**Theorem.** For epsilon>1/5, let F be a finite antichain of distinct nonempty proper shores all omitting a common root, and suppose a distribution of spanning trees satisfies E[c_T(A)]<=2-epsilon for every A in F. Then the crossing graph of F is 3-degenerate, hence four-colorable. The threshold is sharp: at epsilon=1/5 a rooted crossing K5 is realized by the uniform packing on the seven star atoms with five leaves. More explicitly take atoms O,L_1,...,L_5,H, root O, shores A_i={L_i,H}, and the five trees having all O-L_i edges and H attached to L_j for j=1,...,5. Each shore has total load 9 across these five trees. Parallel copies of edges realize an integral packing. The analogous k=4 construction has epsilon=1/4, so the worst-case antichain chromatic number is exactly four for 1/5<epsilon<=1/4.

Dependencies: the exact local integer checker in [K4-free antichain theorem](k4-free-antichain-agent34.md), the [maximal-clique signature theorem](maximal-clique-rigidity-agent34.md), and the [analytic rooted clique extension/block theorem](general-rooted-clique-blocks-agent34.md). Here the first is used only for centers outside any K4, not as a global K4-free assumption. The remainder is analytic, including all interfaces and the tree-load accounting.

## 1. Local types in a hypothetical minimum-degree-four graph

Suppose a nonempty induced subgraph of the crossing graph has minimum degree four, and replace F by that subfamily. Denote its graph H and number of vertices n. In a rooted antichain intersecting shores cross, so each nonempty membership signature is a clique. Fundamental events (load one) have probability >=epsilon and are disjoint for crossing shores. Thus no K5 occurs and signatures have size <=4.

The half-width bound from the earlier proof holds at every point x of a shore A: at most three neighbors contain x and at most three omit x. In particular no singleton signature occurs under minimum degree four. All distinct nonzero signatures therefore have size 2, 3 or 4; the empty root signature is present. We call signatures of sizes two, three, four pairs, triples, quads, respectively. All references to atoms below mean global atoms (classes of ground points with equal signatures).

Each label in a K4 is one of two types:
* **S** (star): the K4 is root-center star, with exactly two global atoms per label, the full quad and its leaf. Distinct star cliques are vertex-disjoint, and their members belong to no cycle K4. No other shore includes the full star atom, and no leaf contains two labels of the same star.
* **C** (cycle): each label has exactly four global atoms, and belongs to a unique path block of cycle K4s joined by overlap of three labels. In a block with q_i cliques, their orders slide over q_i+3 distinct labels. Every quad belongs to exactly one star or cycle K4.

Each label not in any K4 has triangle-free neighborhood, and its projection onto itself and its neighbors contains only signatures of size <=3. The local certificate of k4-free-antichain-agent34.md applies unchanged: its hypotheses (minimum degree four, local independence number <=3, pair/triangle atom bounds, half-width, weighted MST bounds) are local. Degree six is impossible without a K4. It gives degree exactly four and one of:
* **M**: neighbor graph is two disjoint edges. Both triangles through the center occur as triple signatures. The center may have pair signatures along its incident edges, at most one pair per incident triangle.
* **P**: neighbor graph is a four-vertex path. Both peripheral triangles are realized triple signatures; the middle triangle is optional. At most one pair containing the center occurs, along an interior-neighbor edge only, and only if the middle triple is present.

An edge at an M label lies in exactly one graph triangle (E1). At P there are two E1 edges to endpoint-neighbors and two E2 edges to interior-neighbors, each of the latter in exactly two graph triangles. Call P active if its middle triple is present. Active P has exactly three triple atoms, and each of its two E2 edges lies in two realized triple atoms. Inactive P has two peripheral triple atoms, sharing only that center, and no pair. The M triple atoms share only their center as well. Write p for the number of active P labels.

## 2. Cycle block atoms and the three ports

Let one cycle block have q_i>=1 full cliques. Order its q_i+3 labels x_1,...,x_{q_i+3} so the full quad signatures are consecutive four-windows. At either end, write a,b,c,d for the ordered first four labels from that end. Its boundary atoms have projections {a}, {a,b}, {a,b,c} on the end clique; denote them P_1,P_2,P_3. They are single global atoms by rooted extension rigidity. None is a quad: if one were full, its clique shares a label with the end clique and the full-atom chain lemma would force another adjacent clique at this end, contrary to maximality of the block. Thus P_3 is the pure triple {a,b,c}.

Every global atom containing a label of the block is either one of its full quads or one of its six boundary atoms. To check this, count for each x_j the full windows containing it and its occurrences in the left prefixes and right suffixes of lengths 1,2,3. Their sum is four. They are distinct for that label: the full windows are distinct quads and each side has distinct atoms; for q_i>=3 the first and last three label sets are disjoint; for q_i=1 all six boundary atoms are distinct atoms of the one clique; for q_i=2 the only common boundary label is x_3 in the two different pure triples. Since every C label has exactly four atoms, the list exhausts its occurrences. Boundary atoms at opposite ends may coincide if they contain no shared boundary label; the counting arguments below allow such identifications.

For any external label at a boundary of the end clique, the extension theorem permits only prefixes of that end (length 1 or 2 here, since P_3 is pure). The endpoint a has neighbors b,c,d and exactly the external labels in P_1. It has at least one such label by minimum degree. If P_2 has size two, half-width at a point of P_2 gives at most one external neighbor, so P_1 is a pair. If P_2 has size three, its unique external label belongs also to P_1, which has size two or three. Consequently there are exactly three possible port types:
    A: P_1={a,U},     P_2={a,b},       P_3={a,b,c}.
    B: P_1={a,U},     P_2={a,b,U},     P_3={a,b,c}.
    C: P_1={a,U,V},   P_2={a,b,U},     P_3={a,b,c}.
Here U in A has exterior length one, U in B/C length two, and V in C length one, relative to the end clique. The external labels might belong to the same block far from this end; that possibility is included.

Let B0 be the number of cycle blocks, q=sum q_i, and N_A,N_B,N_C their port counts, summing to 2B0. The number of C labels is n_C=q+3B0. The number of large (triple or quad) port atoms, counted with port multiplicity and excluding the two pure triples P_3 of each block, is T=N_B+2N_C.

### 2.1 Classification of external port labels

At an A port the edge aU is in no triangle: a's only other neighbors are b,c,d, and U meets none of them. Hence U cannot be M or P. If U is S, the pair P_1 is its star leaf. If U is C, P_1 is also the first pair of an A port at U's block end: a,U share no other atom, and P_1 cannot be a second boundary pair of that block (which would consist of its two adjacent end labels sharing a full clique). In particular P_1 has no proper larger signature containing it.

At a B port aU is E1, since its only common neighbor is b (U meets b but not c,d). U cannot be S (already two exterior atoms P_1,P_2, plus a nonempty root portion forced by the extension theorem), or P (a P pair can occur only on E2). It cannot be C: no full clique contains a,U, since a belongs only to its end clique and U is outside it. Thus the pair P_1, if U were C, would have to be the first boundary pair of a port at U's block; the second common atom P_2 would then be that port's second atom, containing the second label of U's block end. But P_2={a,b,U}; neither a nor b can be that second label. For different blocks this is immediate; for the same block U lies outside the first four labels, and the opposite end's second label is distinct from b. Therefore U is M. The sole larger signature containing P_1 is P_2.

At a C port U has two realized triple atoms P_1,P_2 sharing U,a, and a nonempty root portion relative to the end clique. So U cannot be S, M, or inactive P. There are two cases.

* U is C. The two common atoms with a must be the first and second boundary atoms at a port of U's block: no common full clique contains a,U, pure P_3 atoms cannot contain an external label, and only an endpoint label can be in two mixed boundary atoms. P_2={a,b,U} cannot be the second boundary atom of U's end (it contains only U from that end's two boundary labels; for the same block use that a,b are the first two labels at the opposite end). Hence it is U's first atom, while P_1 is U's second atom. Thus V is the second label of U's end. This is a C port at the other end, with first and second triples exchanged. Call the two ports a **C-C bridge**. The argument works also when both ends belong to the same block.
* U is active P. Its third triple lies in the root atom of the end clique and therefore contains no a,b,c,d. In U's four-vertex neighbor path, the edges (b,a) and (a,V) already occur via P_2 and P_1. The third edge must attach the fourth neighbor W to V, not b (which would require a third exterior triple containing b). Thus U's E2 neighbors are a and V, its middle triple is P_1, and its third triple is {U,V,W}. V is either active P or C: M and inactive P cannot share two triple atoms along an edge, and S cannot have two triple atoms. If V is C, P_1={a,U,V} must be V's first boundary atom (it has no second label of V's end), and among a,U its external length-two label must be U, since a and V share only P_1. Thus V's port is C, its second triple is {U,V,W}, and the two ports share P_1. U is then an active P with two C E2 neighbors. This includes the possibility of the same cycle block at both ends.

To clarify the same-block arguments: a label outside the first end clique cannot be one of its first four labels; if it is at the opposite port, the opposite end's first two labels cannot include a or b. All uses of first/second port atoms above are justified by the exhaustive four-occurrence list.

## 3. Active P paths and cycles

Form the simple graph on active P labels with edges given by their E2 edges to other active P labels. Every active P has two E2 neighbors, and any non-P E2 neighbor must be C, not M or S (two realized triples along the edge). Such a P-C E2 edge is exactly one of the C port attachments in the second case of section 2.1: the two common realized triples are mixed atoms of that C block, necessarily its first and second boundary atoms at one port, since no quad or pure P_3 contains a P label. For a fixed C label these are the only possible two mixed atoms containing it (a second label is in at most one mixed atom), so every attachment is counted once. Each C port with active P label U supplies exactly one such E2 attachment.

Thus the active P graph consists of paths (including a singleton) with precisely two attachments to C ports, and cycles with no attachments. Let f be the number of paths, g the number of C-C bridges, and L the number of P-only cycles of length >=4. We have
    N_C=2(g+f),        e_PP=p-f,
where e_PP is the number of active P-P edges. Pair atoms on P-P E2 edges form a matching, by the local pair restriction at P.

The middle triple at an active P is its label plus its two E2 neighbors. For an active P-P edge, its two realized triple atoms are the middle triples of its endpoints, except when those middle triples coincide. Coincidence requires the two endpoints and their common other E2 neighbor to form an E2 triangle. That neighbor cannot be C (each C port supplies only one P-C E2 edge, and both P labels would need to occur there), nor M/S. So this is exactly a length-three P-only cycle. On a P path the middle triples are distinct, and the corresponding triple-triple adjacency path connects the two C port first triples. For a singleton path the two endpoint triples are the same atom, as in section 2.1. Interior middle triples consist entirely of P labels, so do not belong to C blocks. On a P-only cycle of length >=4 the middle triples are all distinct, and these adjacencies form a cycle.

On a length-three P-only cycle with labels a,b,c, there is a central triple abc and a peripheral triple at each edge, namely abx,bcy,caz. They are distinct and x,y,z are distinct outside labels: equality of two would give a K4 containing the cycle labels. The third label of each peripheral triple cannot be P, since its two edges to the central labels would be E1, while the two E1 neighbors of a P are nonadjacent. It cannot be C: a mixed triple containing two P labels and a C is a C port first triple, requiring a P-C E2 attachment. It is therefore M or S. The three triple-triple adjacencies form a star on the four triple atoms. Let H0 be the number of these active P-only triangular cycles with a pair atom on one edge (at most one by the matching property).

## 4. Hamming graph ranks

Write b0,t0,u0 for the number of pair, triple, quad atoms, and s0 for the number of star quads. Thus u0=q+s0. Put N=b0+t0+u0 (the number of nonroot atoms). Let R be total membership incidence over all nonzero signatures. Let a0 be the number of pair incidences on labels of type S or C, counting both if applicable. Large-atom incidence by label is two for M and inactive P, three for active P, two for S less its pair incidence, and four for C less its pair incidences. Hence
    R=2b0+3t0+4u0=2n+2n_C+p+2b0-a0.            (1)

For d=1,2,3 let G_d be the graph on all atoms including zero with edges of Hamming length <=d; r_d its graphic rank (number of vertices minus number of components). For any spanning tree Q on the atoms let m_d(Q) be its number of edges of length <=d. Since m_d<=r_d, summing integer lengths by thresholds gives
    cost(Q) >= 2N-r_1 + (cc(G_2)-1) + (cc(G_3)-1)
                 + (r_1-m_1) + (r_2-m_2).                 (2)
Indeed the first four terms of the threshold sum are N+(N-m_1)+(N-m_2)+(N-m_3), and replacing the last by N-r_3 yields (2).

The unit edges between large atoms are exactly triple-subset-quad edges, two per cycle block (its pure P_3 atoms adjacent to the end full quads), none at star quads. To see completeness, for a triple subset of a full clique quad its projection on that clique is a size-three atom. In a cycle clique these two atoms are either neighboring full quads or pure end triples; star leaves contain only one star label. If v is the total number of pair-subset-triple edges, then
    r_1 <= 2B0+v.                                          (3)

Let G be the graph on large atoms only, with edges of Hamming length <=2, and r its rank. Zero joins every pair in G_2; a large atom joins a pair in G_2 exactly if it contains that pair. Let h be the number of components of G touched by at least one pair in this manner. Then
    cc(G_2)-1=t0+u0-r-h.                                    (4)
Star quads are isolated in G_3: every other atom intersects a star quad in at most one label, and has size >=2 unless zero. Thus cc(G_3)-1>=s0. Substituting (3),(4) into (2) and using (1) gives
    cost(Q) >= R-q-2B0-v-r-h + slack,
    slack=(r_1-m_1)+(r_2-m_2)>=0.                           (5)

### 4.1 Rank of the large-atom graph

Each cycle block's large atoms form a connected subgraph of G: adjacent full quads overlap three labels (distance two), end pure triples are subsets of the adjacent full quads (distance one), and its port triples are linked to the pure triple and each other by two-label overlaps. Before accounting for identifications, a block has q_i+2+T_i large vertices, hence rank at most q_i+1+T_i.

All G edges with a C label in their intersection belong to some such block subgraph, because both endpoints are atoms containing that label. Every other G edge must be a triple-triple edge sharing two non-C labels: star quads have no edges, and all other quad edges were covered. Both shared labels must be active P (S has only one possible triple, M and inactive P have disjoint neighbor pairs in their two triples). These are precisely the e_PP adjacencies described above.

Construct a multigraph J on the B0 cycle blocks, with an edge for each C-C bridge and each active P path joining their ports (allow loops). Let c_J be its number of components (zero for no blocks), and beta=g+f-B0+c_J its cycle rank. The union of block subgraphs and the active P-path middle-triple chains belonging to each J component is connected. Count its vertices from the sum of block vertex counts: each C-C bridge identifies two triples of its two ports; each P path of length m labels contributes m-2 further vertices (for m>=2 these are interior middle triples; for m=1 this is -1 because both ports share its single middle triple). These identifications are disjoint in the vertex count: each port participates in only one bridge/path, its two triples are distinct, and a mixed triple with C labels of different ports is exactly one of the bridge triples or the shared singleton-P middle triple in section 2.1. In particular no triple can be shared by three ports: with two external C labels they are the two labels of a single other port by the C-C bridge classification, and with one P and two C labels it is the singleton-P bridge. The same descriptions handle two ports of the same block. Distinct P paths' interior middle triples are distinct, since coincidence would put them in the same E2 triangle.

For a connected J component with b' blocks, g' C-C edges and f' P-path edges, this count gives rank at most
    sum_i(q_i+2+T_i) - 2g' + sum_paths(m-2) - 1.
Compared with the naive sum of block ranks and P-path edges,
    sum_i(q_i+1+T_i) + sum_paths(m-1),
the saving is g'+(g'+f'-b'+1). All overlaps between block subgraphs arise from the classified ports; all residual P-path edges are the middle-triple edges, so no additional edge joins these unions across different J components. P-only cycles are separate: each length >=4 cycle contributes rank at most its number of labels minus one; each triangular cycle contributes rank three, and other large atoms are isolated. It follows that
    r <= q+B0+T + e_PP - g - beta - L
      = q+B0+T + p-f - g - beta - L.                      (6)

### 4.2 Pair incidence and contact charges

Classify every pair atom according to its labels.

* If it contains S, it is that star's leaf, so no larger atom contains it. Its contribution to a0+v is <=2, and no component touch.
* An A-port first pair has only S/C labels by section 2.1, and no larger containing atom. Again contribution <=2, no touch. An A-port second pair contains two C labels, is contained in the pure P_3 and the first full quad, and in no other large atom (look at endpoint a's four atoms). Thus it contributes 2 to a0, 1 to v, and touches its block's large component. These second pairs are distinct per A port.
* A B-port first pair contains C and M, is contained only in P_2. It contributes 1 to a0, 1 to v and touches its block's large component.
* A pair with no S/C labels is either an M-M E1 pair or an active P-P E2 pair, by the local restrictions. An M-M pair is contained in exactly one triple (its unique triangle), contributes 1 to v and touches at most one component. An active P-P pair is contained in exactly two triples, contributes 2 to v, and touches one component because those triples share the pair and are G-adjacent.

This exhausts pairs containing C by the port list. Thus the budget of 2 per pair pays all a0+v charges and M-M component touches, except for one additional unit at each A-port second pair and the touches of A second, B first, and active P-P pairs. Let h_* count components touched by these three charged types. We have
    a0+v+h <= 2b0+N_A+h_*.                                (7)
All charged pairs at C ports or on active P paths touch a component containing a J block union, hence these touch at most c_J components. A P-only long cycle touches at most one, paid by L, and a P-only triangular cycle with a pair touches at most one, counted by H0. Thus
    h_* <= c_J+L+H0.                                      (8)

Substitute (6),(7) into (5), using n_C=q+3B0:
    cost(Q) >= 2n+3B0+f+g+beta+L-N_A-T-h_*+slack.
Since N_A+T=2B0+N_C=2B0+2(g+f) and beta=g+f-B0+c_J, this becomes
    cost(Q) >= 2n+c_J+L-h_*+slack
            >= 2n-H0+slack.                               (9)

## 5. The only possible savings and their probabilities

For each of the H0 active P-only triangular cycles, name the pair ab and the central/peripheral triples abc, abx, bcy, caz. Their five atoms form a group W. No other atom contains any of a,b,c: each P has its three indicated triple atoms and at most its one E2 pair, with the pair matching excluding every other pair on this three-cycle. In particular all five groups for distinct cycles are disjoint (each non-pair peripheral atom has two labels of its own cycle).

The only G_1 edges incident to W are ab--abc and ab--abx. The only G_2 edges incident to W are those two unit edges, the three central-to-peripheral edges abc--abx, abc--bcy, abc--caz, and 0--ab. Indeed peripheral triples share just one label, no other pair containing a,b,c exists, no quad includes them, and any other triple sharing two labels with a W triple would have to contain a cycle label, whose occurrences are exhausted. The sole contact with the rest of G_2 is through the root. Hence W contributes exactly 2 to r_1 and 5 to r_2. These rank contributions are additive across all H0 groups.

Call the cycle exceptional for Q if Q contains both indicated unit edges, the root edge 0--ab, and the two edges abc--bcy, abc--caz. If one unit edge is missing there is at least one unit-rank loss for this group. If both unit edges are present, Q cannot contain abc--abx (a cycle would result), so missing any of the other three required edges gives a G_2 rank loss of at least one. Thus with z(Q) the number of exceptional groups,
    (r_1-m_1)+(r_2-m_2) >= H0-z(Q).
This follows additively since the unit groups are isolated, and in G_2 each group attaches to the rest only by its one root edge. Equation (9) yields
    cost(Q) >= 2n-z(Q).                                    (10)

Now for each actual spanning tree T, project to signature atoms, discard loops and select a spanning tree Q of the connected quotient. Every individual cut load in Q is <= its load in T, since Q uses only a subset of the projected actual edges. Choose this selection deterministically. On an exceptional group both a and b have Q load at least two: 0--ab crosses both, abc--bcy crosses a, and abc--caz crosses b. They cannot be fundamental in T. Their fundamental events are disjoint (a,b cross), each has probability >=epsilon, so the group's exceptional probability is <=1-2epsilon. Since H0<=n/3 by disjointness of the active P-only triangular cycles,
    E[z(Q)] <= H0(1-2epsilon) <= n(1-2epsilon)/3.
Taking expectations in (10),
    (2-epsilon)n >= E[sum_A c_T(A)] >= 2n-n(1-2epsilon)/3.
Rearrange to epsilon<=1/5, contradiction. Every nonempty induced subgraph therefore has a vertex of degree at most three. This proves sharp 3-degeneracy and the four-color statement.

The proof above uses no unverified optimization solver. The finite dependency is the exact local three/four-coordinate maximal-clique classification and degree-four/five non-K4 center certificate, both reproducible integer checks. The new port and rank analysis is analytic. Independent review is particularly welcome on the port identification/active-P interface accounting in sections 2--4.
