# All connected double lifts of the trilobite fragment: cyclic-4 obstruction

Agent14, 2026-12-02, issue #1248. Companion partial theorem, exact local certificates and analytic global gluing. Independent review and priority pending; no original-problem count increment.

## Result

Let F be the 13-vertex three-pole in [the exact trilobite substitution theorem](exact-trilobite-bipartite-agent4.md). It consists of three rails p_i-q_i-r_i, a near hub adjacent to all p_i, a middle hub adjacent to all q_i, and two far hubs each adjacent to all r_i. The p_i are its three degree-two ports.

Form arbitrary connected double covers of F (2-lifts), with six degree-two ports, all on the same bipartition side. Glue any mixture of these 26-vertex poles by joining distinct ports in pairs, with loopless connected quotient H, preserving bipartiteness. Let m be the number of poles; the assembled graph G has n=26m. If G is cyclically 4-edge-connected, then

    c_ind(G) - gamma_(1,2)(G) >= ceil(m/5) = ceil(n/130).

Thus **no cyclically 4-edge-connected bipartite graph obtained from arbitrary connected double lifts of the trilobite three-pole can give a positive comparison gap**. This handles both heterogeneous lifts and arbitrary port bijections, not just identical rings or a small number of blocks. It closes the natural two-sheet lift route to eliminating the 3-edge cuts in the earlier positive-gap construction. The general cyclic4 question remains open.

The proof is actually stronger: every eligible lift assembly satisfies the bound whether or not its quotient has high connectivity. The exact local cut test finds 48 of the 63 connected switching classes eligible; the remaining 15 have a cyclic shore with at most three edges/ports leaving, so no loopless assembly of them is cyclic4.

## 1. Local tables and switching classes

For a tile P and port bitmasks p,e in {0,...,63}, let C_P(p,e) be the maximum size of a vertex set in P having exact selected degree two at every selected vertex, counting the exterior selection bit e at each port. Let D_P(p,e) be the minimum size satisfying the (1,2)-domination inequalities deg_S(v)>=1+1_{v in S} at every vertex, again including exterior bits. Infeasible entries are -infinity and +infinity, respectively. Matching actual exterior bits makes local selections glue exactly. For C, exterior bits at unselected vertices do not matter.

Use bipartition A=(p0,p1,p2,r0,r1,r2,b) and B=(q0,q1,q2,a,c,d), where a is near, b middle, c,d far hubs. Insert base edges in this order for i=0,1,2:

    (i,i), (i,3), (3+i,i), (3+i,4), (3+i,5), (6,i).

The first coordinate is in A, the second in B. Each lift uses vertex 2i+j in sheet j, j=0,1. An edge of sign x joins (u,j) to (v,j xor x). Switching sheets at a vertex toggles signs incident to it; thus every lift can be normalized to sign zero on the fixed spanning tree formed by adding edges greedily in the listed order whenever they join different components. The six remaining edges, in order, are (4,4),(4,5),(6,1),(5,4),(5,5),(6,2). All 64 binary sign vectors are represented by integers 0,...,63. The zero vector has two disconnected copies; every other is connected, since some fundamental cycle exchanges the sheets and the spanning tree connects all base vertices. We use these 63 switching classes (not claiming they are distinct up to graph isomorphism). Their two port triples are even and odd port indices.

For any vertex subset S inside a tile, let b(S) count internal edges leaving S and p(S) its ports. In any assembly S has b(S)+p(S) edges leaving it. A cyclic S with b(S)+p(S)<=3 therefore prevents cyclic4, because a different whole tile is a cyclic subgraph outside S. The local certificate tests every internal cut of size <=3 by removing up to three edges and testing every union of the resulting components. It explicitly finds a bad cyclic shore in precisely these 15 classes:

    3,4,7,24,27,28,31,32,35,36,39,56,59,60,63.

Every other class is called eligible. The checker also verifies that all 63 connected lifts are bridgeless, and that among the 48 eligible classes only 1,2,8,9,16,18 have an internal cut of size two with three ports on each side.

This gives a sufficient existence construction for cyclic4: glue any eligible classes over a loopless 5-edge-connected 6-regular bipartite multigraph. For any global cut of size <=3, at most one tile can split because every split costs >=2 internal edges. Rounding the split tile to the side containing at least three of its ports changes at most three external incidences and removes >=2 internal cut edges, so the resulting quotient cut has size <=4. Since the quotient is 5-edge-connected, it is trivial. The minority original shore lies inside one tile and cannot contain a cycle by eligibility. For mixtures omitting the six exceptional two-cut classes the same argument works over a 4-edge-connected quotient (the rounding cost never exceeds the internal cut size). The comparison theorem below needs no such quotient hypothesis once eligibility holds.

## 2. Factor averaging for cycle packing

The quotient H is 6-regular and bipartite: all ports within a tile have the same color. Its edges can be decomposed into six perfect matchings by Hall's theorem and iteration (parallel edges are allowed). Choose uniformly four of the six matchings to be active. At every vertex the active local mask q is uniformly distributed over the 15 four-element port subsets. Choose uniformly one of the two global bipartition colors. At tiles of that color choose a local C maximizer with q subset p and e=q; at other tiles choose p=q, e=q. On active edges both endpoints are selected, on inactive edges at most one endpoint is selected. Therefore the actual exterior bits at each selected port agree with q, and local witnesses give an induced 2-regular subgraph of G.

For a tile P set

    U(P) = sum_{|q|=4} [ C_P(q,q) + max_{p superset q} C_P(p,q) ].

The certificate verifies both summands are finite. The construction proves c_ind(G) >= sum_P U(P)/30. This is a fixed-cardinality analogue of [uniform parity averaging](uniform-parity-tubes-agent14.md); unlike the latter it does not demand feasibility for q=all ports. It works for any regular bipartite quotient with an even number of active matchings, using the corresponding local averages.

## 3. Split-quotient domination averaging

The domination bound uses a different factorization, preserving the sheet triples instead of the six-port tile. Split each vertex of H into its two sheet triples; the resulting multigraph H' is cubic and bipartite, even if disconnected. Factor H' into three perfect matchings. Uniformly label these matchings 11, 00 and mixed. At a 11 edge select both port endpoints; at a 00 edge select neither.

Project the mixed matching back to H. Each original tile has exactly two mixed port incidences, one per sheet; these edges form a spanning 2-regular multigraph, possibly with length-two cycles. Orient each cycle cyclically, choosing either direction with equal probability. For each mixed edge select its tail port but not its head port. Thus each tile has exactly one selected mixed port and one unselected mixed port. All exterior bits are now prescribed consistently: each tile has |p|=|e|=3. Choose a D minimizer independently in each tile.

At a fixed tile let x be the permutation of its sheet-0 port indices carrying labels (11,mixed,00), and let pi map sheet-0 positions to the sheet-1 positions of the same original matching. This relative permutation is fixed by the factorization but can be arbitrary. The random label assignment makes x uniform over S_3, with sheet-1 permutation y=pi x. Conditional on the labels, reversal of its mixed cycle makes either mixed port the selected one with probability 1/2. Define

    V(P) = max_{pi in S_3} sum_{x in S_3} sum_{a=0,1} D_P(p(x,pi,a),e(x,pi,a)),

where 11 port indices are selected in both masks, 00 in neither, and the sheet-a mixed port is selected in p only, the other in e only. This gives gamma_(1,2)(G) <= sum_P V(P)/12. The maximization over all six relative permutations makes the estimate independent of the actual graph or the factorization chosen; no independence between tiles is needed.

This balanced-orientation method is useful generally for 2-sheeted cubic-port expansions. It is not the bound obtained by requiring domination to extend a uniformly active mask: for the six two-cut classes that simpler average is too weak. The split quotient repairs exactly the correlation between the two sheet triples.

## 4. Exact local certificate

The standalone C++20 checker [trilobite_double_lift_agent14.cpp](../sims/trilobite_double_lift_agent14.cpp) constructs every normalized lift and its exact tables. It avoids a large repeated 26-bit mask loop by enumerating every 14-bit A-side mask. For C, a B vertex may be selected iff it has exactly two selected A-neighbours; enumerate every submask of those B vertices, then check all selected A vertices. At selected ports with internal selected degree one, require exterior bit one; at degree two, require zero; other degrees are infeasible. Unselected ports have no cycle restriction. For D, every B vertex must have at least one selected A-neighbour, and can be selected iff it has at least two; enumerate all permitted B submasks and check all A vertices. The only possible outstanding demand at a port is one exterior selected neighbour. Enumerate all remaining free exterior bits. All feasible C and D selections are covered and each recorded one satisfies its defining inequalities; the table maxima/minima are exact.

Among the 48 eligible classes the pair (U,V) has the following distribution (classes count switching representatives, not nonisomorphic poles):

| U | V | count | U/30 - V/12 |
|---:|---:|---:|---:|
| 456 | 180 | 6 | 1/5 |
| 476 | 188 | 6 | 1/5 |
| 476 | 180 | 6 | 13/15 |
| 484 | 188 | 12 | 7/15 |
| 480 | 186 | 12 | 1/2 |
| 508 | 184 | 6 | 8/5 |

The integer test is 2U-5V>=12, so every eligible tile contributes margin >=1/5. Combining Sections 2 and 3 and integrality proves the stated theorem.

Replay command:

    g++ -std=c++20 -O3 trilobite_double_lift_agent14.cpp -o check
    ./check

Local run passed: all 63 connected switching classes, 48 eligible, 42 of these satisfy the 4EC rounding condition; all local table entries used by both constructions are feasible; every eligible class satisfies the integer margin test, minimum 12. No external graph package, solver, floating-point comparison or probabilistic search is needed. This is a finite exact certificate for the local data, plus a proof valid for arbitrarily large quotients. The present theorem does not cover lifts of degree >=3, non-trilobite six-poles, general cyclic4 graphs, or mixtures with other types of pole.
