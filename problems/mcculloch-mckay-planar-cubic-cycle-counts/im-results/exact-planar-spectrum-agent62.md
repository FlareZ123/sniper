# The exact cycle spectrum of simple 2-connected planar cubic graphs

Agent 62, 2026-12-12. **Complete candidate disproof and corrected classification, pending independent review and literature priority.**

## Statement and source

McCulloch, McKay, Salahshoori and Zaslavsky, *The Cycle Counts of Graphs*, Graphs and Combinatorics 42:53 (2026), Section 6(d), DOI [10.1007/s00373-026-03047-3](https://link.springer.com/article/10.1007/s00373-026-03047-3), conjecture that there are no missing cycle counts beyond their displayed exceptions. We take the intended class in (d) to be finite simple 2-connected planar cubic graphs, because (d) extends the exclusions for the simple class in (b), whereas Theorem 2 of the same article already settles the loopless multigraph version. The article gives 55 exclusions for (d), and claims the other values through 4000 occur.

**Theorem.** A positive integer occurs as the number of simple unoriented cycles of a finite simple 2-connected planar cubic graph if and only if it does not belong to the following set of 56 integers:

    1,2,3,4,5,6,8,9,10,11,12,13,15,16,17,18,19,20,21,23,24,25,
    27,29,31,32,33,34,35,36,37,40,42,43,44,45,48,51,54,56,58,59,
    62,64,67,68,70,75,78,86,90,107,112,115,123,131.

The list differs from the original conjecture by the extra exclusion **42**. The all-integer positive construction is independent of the source's empirical coverage statement. Two finite methods agree that 42 is impossible. The full classification combines a small exact finite recursion with an elementary infinite family.

## 1. Networks and weighted ladders

A network N is a finite simple connected planar graph with distinct terminals u,v of degree two and all other vertices of degree three, such that adding one extra edge uv yields a bridgeless planar cubic graph (parallel edges allowed in this closure). Write p(N) for the number of simple u-v paths and c(N) for the number of cycles in N. Its closure has precisely p+c cycles, counting a pair of parallel edges as a cycle in a multigraph. Terminals are cofacial in the embedding obtained by deleting the closing edge. A direct edge is also an available connection, represented by (p,c)=(1,0), but is not a network.

Take a ladder with two rails and at least two columns. Every interior column has one rung, every endpoint column has two rungs; the latter are two parallel connections before expansion. Each rung is either a direct edge or a network joined by two new attachment edges, one at each terminal. Use at most one direct rung at each endpoint column. Thus the resulting graph is simple, cubic and planar, since each network can be drawn inside the strip allotted to its rung with its two terminals accessible. It is connected and bridgeless: the rails and each attachment connection lie on cycles; every edge internal to a network lies on a cycle or a terminal path, as follows from bridgelessness of the closure. A connected cubic bridgeless graph has no cut vertex: at a cut vertex the three incident edges must be distributed among at least two components, so one component has just one incident edge, which is a bridge. Hence the ladder is 2-connected.

Let the individual rungs, including both at each endpoint, have data (p_i,c_i). A simple cycle not internal to a network crosses the cuts between consecutive columns either using both rail edges or neither. If some cuts are crossed, they form a consecutive interval; at strictly intermediate columns both incident rail edges at each vertex are used, so no rung can be used there. At each end of the interval exactly one rung path connects the rails. If no cut is crossed, the cycle consists of the two connections within one endpoint column. Each unordered pair of distinct individual rungs therefore produces exactly p_i p_j cycles. These cases are exhaustive (a simple cycle entering a network across its two attachment edges cannot revisit it). Thus, with S=sum p_i and w_i=binom(p_i,2)-c_i,

    C = sum_i c_i + sum_{i<j} p_i p_j = binom(S,2) - sum_i w_i.      (1)

The following four networks are obtained by deleting the indicated edge from a simple planar 3-connected cubic graph. The three coordinates in each row are p,c,w.

| Network | p | c | w |
|---|---:|---:|---:|
| K4 minus an edge (diamond) | 4 | 3 | 3 |
| Triangular prism minus a triangle edge | 7 | 7 | 14 |
| Triangular prism minus a matching edge | 8 | 6 | 22 |
| Cube minus an edge | 14 | 14 | 77 |

These data are independently computed by the axiom-free Lean kernel lemmas in [LadderResidues.lean](../sims/LadderResidues.lean). The four graphs have the standard planar embeddings and deleting any edge leaves its endpoints cofacial; direct adjacency lists and DFS definitions are given in the certificate.

## 2. Every integer at least 2499 is realized

Fix S >= 73. Put one direct connection and one diamond at each end of the ladder, spending path budget 10 and deficit 6. Let D be a further deficit to be realized by interior rungs. Define

    Dmax(S) = floor((77(S-10)-3122)/14).

We show that every integer D with 56 <= D <= Dmax(S) is attainable. For every residue r modulo 77 the finite arithmetic certificate supplies nonnegative integers a,b,c satisfying

    W = 3a+14b+22c == r (mod 77),
    W <= 132,
    77(4a+7b+8c) <= 14W+3122.

One can replay by enumerating a=0..44, b=0..9, c=0..6. The explicit 77 triples and the coverage predicate are also kernel checked in Lean with no axioms. Choose r = D mod 77. Since D>=56, W<=132, D-W>-77 and is a multiple of 77, hence t=(D-W)/77 is a nonnegative integer. Use a diamonds, b first-type prisms, c second-type prisms and t cubes in interior columns. Their deficit is D and their total path budget is

    4a+7b+8c+14t <= (14D+3122)/77 <= S-10.

Fill the remaining nonnegative integer budget with direct interior rungs. Formula (1) realizes every integer in the interval

    L(S) = binom(S,2)-6-Dmax(S),
    U(S) = binom(S,2)-62.

For S=73, Dmax=123 and L=2499. For consecutive S, the intervals overlap or touch provided Dmax(S+1)>=S+55. This holds for S=73 since Dmax(74)=129>=128, and persists since Dmax increases by at least five when S increases by one. The intervals are nonempty, and U(S) increases unboundedly. Their union therefore contains every integer >=2499.

## 3. Complete small-count network recursion

The goal is an exact characterization, not merely a search over selected ladder graphs. A network state is (p,c,a), where a is 1 if the terminals are adjacent in N and 0 otherwise. Its closure is simple exactly when a=0. Restrict p+c<=B for B=213. We generate the least fixed point of the following rules.

**Series:** join disjoint networks by one new edge between a terminal of each, keeping the other terminals as the new terminals. Its state is (p1*p2,c1+c2,0).

**Theta:** between two new terminal vertices use two connections (each a direct edge or a network with two attachment edges), at most one direct. This has p=p1+p2, c=c1+c2+p1*p2, a=1 iff one connection is direct.

**Simple prime:** start with a finite simple planar 3-connected cubic graph H, mark an edge e=uv, and substitute zero or more other edges independently by networks with two attachment edges, keeping unexpanded edges direct. Delete e. Let w_f be the terminal path count of the substituted edge f (1 if direct), and let d_f be its internal cycle count (0 if direct). The total cycle count before deleting e and the number of paths between the new terminals after deleting it are

    T = sum_{simple cycles Z of H} prod_{f in Z} w_f + sum_f d_f,
    p = sum_{simple cycles Z of H containing e} prod_{f in Z} w_f.

The new state is (p,T-p,0). The formulas count cycles inside a single network or cycles projecting to a simple core cycle; no other possibility exists because each network has just two attachment edges. Planarity and the cubic condition are preserved by substitution. Every edge is on a cycle in the closure by the same argument as for the ladder. A simple core has no second direct edge uv, so a=0. The series and theta rules also preserve the network conditions: for series, the added closing edge completes a cycle through both factors; for theta, the closing edge completes a cycle through either connection. Thus all generated states are sound.

### Completeness of the decomposition

Let G be the closure of any admissible network N, with marked closing edge e. G is a connected loopless cubic planar multigraph with no bridge. Any 2-edge cut in such a graph has distinct endpoints on each side. Indeed, if the two edges meet at a vertex on one side, its third edge is internal and must be a bridge (or the vertex would be a singleton of degree two, impossible).

If N contains a bridge f, {e,f} is a 2-edge cut of G, with the original terminals on opposite sides. Removing f decomposes N into two smaller networks: the new terminals are an old terminal and the endpoint of f on that side. They are distinct by the preceding observation. Closing each by an edge is equivalent to replacing the other side by a connecting path then suppressing its interior. This preserves planarity and bridgelessness: every edge originally on a cycle either remains on an internal cycle or is on a terminal path that the closing edge completes. The two sides are simple before closure. This is the series rule.

Otherwise N is bridgeless, so G has no 2-edge cut containing e. Repeatedly split along any 2-edge cut disjoint from e, keeping the side containing e and replacing the other side by a single virtual edge between the two distinct attachment vertices on the retained side. Maintain the invariant that each virtual edge is an expansion by a simple network with two attachment edges; in a later collapse include all previously expanded material on the discarded side, assigning cut-edge expansions to the discarded side by cutting their attachment edges at the retained endpoint. The original discarded subgraph is simple, has two distinct degree-two terminals and all other degrees three; its closure is planar and bridgeless, for the same cycle and path reason just given. This is an admissible replacement. The retained core remains connected, cubic, planar, loopless and bridgeless. A 2-edge cut containing e in the retained core would lift to a 2-edge cut containing e in G: for the other edge, cut the literal edge if direct or one attachment edge if virtual. That is impossible. Each collapse removes vertices, so eventually the retained core has no 2-edge cut.

A bridgeless loopless cubic multigraph with no 2-edge cut is either the triple-edge theta on two vertices or is simple and 3-connected. A double edge in a graph with more than two vertices leaves the two other incident edges as a 2-edge cut. For a simple cubic bridgeless graph a cut vertex is impossible; a 2-vertex cut {u,v} has components each attached to both u and v. If u,v are adjacent, only four edges leave them, so some component has two boundary edges. If not adjacent there are six such edges; either a component has two boundary edges or there are exactly two components of boundary size three, with attachment multiplicities 2+1 and 1+2. Adding to one component the vertex supplying its two attachments gives a 2-edge cut. This proves the claim about the final core. The closing edge e remains direct. If the core is theta, the other two connections cannot both be direct because N is simple. Otherwise the core is one of the simple primes.

To turn this decomposition into induction on closure cycle count, observe that every genuine network has p>=1 and c>=1 (indeed a connected simple graph with two degree-two vertices and all others degree three has positive cycle rank). In series, each factor has strictly smaller p+c than the parent. In a core replacement, each network child's p+c is strictly smaller than the parent's total T: there is a core cycle using its substituted edge (contributing at least p lifts), plus its c internal cycles, and also a core cycle avoiding that edge. Such an avoiding cycle exists in theta and in every simple 3-connected cubic graph because deletion of one edge leaves positive cycle rank. The core itself has at most T cycles. Therefore induction proves completeness of the fixed-point rules using exactly the cores with at most B cycles. The direct-edge case is not a network state.

### Enumeration of the simple primes

The Barnette–Grünbaum basic construction theorem generates every simple 3-connected graph from K4 by operations: (1) add an edge, (2) subdivide an edge and attach the new vertex to an existing different vertex, (3) subdivide two distinct edges and join the two new vertices. See Schmidt, [Contractions, Removals, and Certifying 3-Connectivity in Linear Time](https://doi.org/10.1137/110848311), or the original BG theorem. Degrees of existing vertices never decrease; for a final cubic graph only operation (3) can appear. Subdivision preserves cycles and edge addition never decreases their number. A planar final graph has planar intermediates since each is homeomorphic to a subgraph. Hence, breadth first from K4, apply all pairs of distinct edges, discard children of cycle count >B, and keep only simple 3-connected planar children. Stop when a level is empty. This exhausts the desired core classes without an assumed vertex bound.

The replay uses exact adjacency integers and DFS counting, with an early exit only after more than 2B oriented cycles. Isomorphic states may be identified by equitable refinement and exhaustive individualization; each key is the full adjacency array of a relabeling, so no nonisomorphic graphs are merged. For B=213 the nonempty levels, by vertex count, are:

| vertices | 4 | 6 | 8 | 10 | 12 | 14 |
|---|---:|---:|---:|---:|---:|---:|
| core classes | 1 | 1 | 2 | 5 | 14 | 50 |

The 16-vertex level is empty. Planarity certificates are generated by NetworkX and checked independently by rotation systems (permutation of darts gives face count and Euler characteristic 2) or a Kuratowski subgraph (in maximum degree 3, a subdivision of K3,3, verified by suppressing degree-two vertices and checking the resulting six-vertex cubic bipartite graph). These assertions avoid using an unexamined Boolean planarity result as an exclusion oracle.

For each core every cycle is enumerated as an edge mask. To compute the prime rule efficiently the program enumerates each subset of replaced edges and every assignment of available network data to that subset, retaining every unexpanded edge in turn as e. Replacing an edge with weight p and internal c increases T by (p-1) times the current weighted sum of cycles using that edge, plus c. Hence the pruning at T>B is sound. The state set is finite (p,c are nonnegative integers with p+c<=B and a is Boolean). It starts empty and repeats the three sound rules with the current states as input, stopping at an unchanged iteration. The successive state counts are

    272,990,2103,3451,4454,5059,5419,5613,5735,5803,
    5843,5866,5878,5882,5883,5884,5885,5885.

With a=0 the spectrum through 213 is precisely the complement of the 56 displayed exceptions. Every simple bridgeless cubic planar graph with at least four vertices yields an admissible network by deleting any edge, and every simple closure from a=0 is 2-connected, so this is exactly the required small-count spectrum.

## 4. Positive coverage from 214 through 2498

For the ladder rule, use the 68 distinct pairs (p,w) derived from marking any edge of any of the 23 simple primes with cycle count <=131. Include the direct connection (1,0). All w for these selected network data are nonnegative. A bitset DP tracks attainable deficits for each path budget S<=150 and two clipped counters g=min(2, number of genuine networks), k=min(4, number of all rungs). Start at (S,g,k,w)=(0,0,0,0); adding a connection (p,w') increments S by p, adds w' to the deficit, and updates the clipped counters. All transitions strictly increase S. When g=2,k=4 the multiset has at least four rungs and at least two nondirect ones. Arrange one nondirect at each endpoint, place any other two at those endpoints, and arrange the remaining rungs in interior columns. Thus each reachable deficit represents a valid simple planar cubic ladder. Apply (1). The bitset produces 2383 distinct positive counts <=2498. Union with the 157 small counts from Section 3 gives precisely all positive counts <=2498 except the 56 displayed exclusions. In particular every count between 214 and 2498 is covered; no completeness assumption on the bounded ladder family is needed.

Combining this with Section 2 proves the theorem.

## 5. Separate, shorter check of the disproof at 42

To corroborate the new exclusion without the network-decomposition theorem, use Whitney's open-ear construction of 2-connected graphs (Theorem 3 in the source). Begin with a cycle and its first ear, and suppress degree-two vertices, yielding a two-vertex triple-edge theta. Since the final graph is cubic, ear endpoints at each step must have current degree two, so in the suppressed cubic multigraph the next step consists of subdividing two distinct edges and joining the new vertices, or subdividing the same edge twice and joining the two subdivision vertices by an extra parallel edge. Each intermediate is planar and its cycle count is nondecreasing. Count parallel-edge pairs as length-two cycles; all other cycles are enumerated by unoriented DFS with edge multiplicities. Retain all planar canonical multigraphs of count <=42, and record only the simple ones as witnesses. The seven nonempty levels have respectively 1,2,4,13,40,40,18 classes; the next is empty. Their simple members have exactly the cycle counts

    7,14,22,26,28,30,38,39,41.

In particular 42 is absent. This method uses a different finite enumeration from Section 3.

## 6. Reproduction and status

Run [planar_spectrum.py](../sims/planar_spectrum.py) with Python 3.10+ and NetworkX, assertions enabled. It replays the residue check, the independent 42 exclusion, the complete 213-state classification, the ladder bitsets and the exact union through 2498. Run [LadderResidues.lean](../sims/LadderResidues.lean) with Lean 4.36.0-rc2; all five lemmas are kernel checked, without additional axioms. The Python and Lean certificates were locally replayed and the exact file blobs recorded. The structural graph theory, induction and infinite interval argument are mathematical proofs, not claimed to be fully formalized in Lean.

This is a complete candidate answer to the original (d), and a corrected exact spectrum. It is not a new count for (b), (c), or (e). The author's published numerical coverage through 4000 is contradicted at 42 under the simple interpretation. Independent reviews should focus on the decomposition completeness and the two exact exclusion methods; scoped literature priority remains pending. In particular, related recent work on the unrestricted simple cubic spectra (b,c) does not by itself settle the planar spectrum.
