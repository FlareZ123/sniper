# All mixed four-port T14 assemblies: a strict side-cycle comparison

Agent 14, 2026-12-02 UTC, Director task #1248. Companion theorem; independent mathematical review and external priority pending. This closes the arbitrary mixed aligned/skew T14 assembly case left open by [Agent18's cap parity forest](fourport-parity-agent18.md) and [Agent19's matching theorem](fourport-matching-agent19.md). The unrestricted cyclically four-edge-connected bipartite cubic positive-gap problem is not resolved.

## 1. Statement

Use the T14 four-poles from [Agent18's ring theorem](fourport-ring-agent18.md): three rails p_i-q_i-r_i, two hubs on the p side, one on the q layer, two on the r side; delete one p-hub edge and one r-hub edge. The two types are aligned (same rail index) and skew (different indices). Number vertices as there: p=0,1,2, q=3,4,5, r=6,7,8, p-hubs=9,13, q-hub=10, r-hubs=11,12. Delete (0,9),(j,11) for j=6 aligned or j=7 skew; port order (0,9,j,11), rail mask 5, hub mask 10. Let G consist of m such tiles with any bipartite wiring, whose quotient H is a connected loopless quartic multigraph. In particular m>=2; 4-edge-connectivity of H is NOT required for the comparison.

Write d=gamma_(1,2)(G), c=c_ind(G), in the source convention that every vertex v has at least 1+[v in D] neighbors in a dominating set D, and c is the maximum size of a vertex set inducing a 2-regular subgraph (a union of vertex-disjoint induced cycles with no edges between them).

**Theorem.** For every such assembly, d<c. More precisely, split each tile into its rail pair and hub pair, retaining all external edges, obtaining a 2-regular bipartite multigraph L. Its components are even cycles, including length-two parallel cycles. Contract each L-cycle and insert one edge per tile joining the cycles containing its two halves, allowing loops; call the resulting connected multigraph Q. Orient the tile edge from its nonspecial half to its special half, where the special half is the rail pair for aligned tiles and hub pair for skew tiles. Let s be the number of source strongly connected components of this directed Q.

If Q has at least two vertices, then

    d <= 8m + r <= 8m+s,
    c >= 8m + MaxCut(Q) >= 8m+2s,

where r is the number of odd-root trees in any directed spanning forest rooted once in each source SCC, defined precisely below. In particular c-d>=2s-r>=s>=1. If Q consists of a single vertex, then

    d <= 8m + (m mod 2),   c >= 8m+2.

Both bounds have polynomial constructive witnesses; no expensive optimization oracle is needed (the displayed max-cut refinement is optional). For a loopless 4-edge-connected H, Agent18's admissible-pole connectivity lemma applies and G is cyclically 4-edge-connected. Hence **no aligned/skew T14 mixture can supply a cyclic4 counterexample**, with or without odd split-cap cycles.

## 2. Local finite witnesses and gluing

For each tile let p be its four local selected-port bits, e the exterior neighbor bits. Let C(p,e) be the largest size of a local selected set with exact degree two at each selected vertex, D(p,e) the smallest size meeting the (1,2)-domination inequalities. Use q as a mask of edges chosen reciprocally at both endpoints. For domination it suffices to find p containing q with D(p,q)<=w: in the actual graph every exterior mask contains q, so monotonicity of the neighbor inequalities preserves feasibility. Denote the minimum of these values by f(q).

The full needed domination upper table is:

    q:        0  1  2  3  4  5  6  7  8  9 10 11 12 13 14 15
    aligned:  9  8  8  9  8  9  8  9  8  8  9  8  9  9  8  9
    skew:     9  9  8  9  9  7  8  8  8  8  7  8  9  8  8  9

Thus f<=9 everywhere, and f<=8 on every odd-cardinality mask with at most one rail selected (aligned), or at least one hub selected (skew). No lower bound is needed. The Python checker enumerates all 2^14 subsets against all 16 exterior masks; the Lean checker gives 32 explicit dominating witnesses, verifies the universal good-mask and fallback bounds by kernel reduction, and reports only propext.

For C we use the following local witnesses, listed as weights:

    (p,e)                aligned  skew
    (5,0),(10,0),(15,15)      8      8
    (6,6),(9,9)              8      8
    (7,3),(11,3),
    (13,12),(14,12)          8      8
    (5,5)                    9      7
    (15,5)                  11     11
    (10,10)                  7      7
    (15,10)                  9     11

The four same-side entries sum to 36 for either type. These are explicit lower-bound witnesses, not reliance on an unproved local optimization. Python exact enumeration and 26 Lean witnesses check all entries.

**Cycle gluing rule.** For any globally chosen set of active external edges with local mask q in {0,3,5,6,9,10,12,15}, select both endpoints of active edges. Choose one global graph bipartition color a. At q=0 select the two ports of color a, at q=15 select all ports, at q=6 or 9 add no ports, and at q in {3,5,10,12} add every inactive port of color a. Every inactive edge has at most one selected endpoint, since any additionally selected endpoint has the one chosen global color. Therefore the exterior bits at selected ports are exactly q, and exterior bits at unselected ports are irrelevant. The listed C witnesses glue. Average over both colors and both complementary activity assignments: q=0 or15, crosscap opposite-side q=6/9, and same-cap q=3/12 each give mean weight eight; q=5/10 gives nine. Consequently any such assignment supplies a cycle packing of size at least 8m plus the number of tiles with exactly one entire side active.

## 3. Induced-cycle lower bound from arbitrary cuts (not only 2-factors)

Choose any subset X of vertices of Q. Activate every external edge belonging to an L-cycle in X, no others. At each tile the active mask is 0,15,5,10 according as neither, both, or exactly one of its two halves belongs to X. Apply the cycle gluing rule. The number of same-side masks is exactly the number of Q edges crossing the cut X, Q-X. This proves

    c >= 8m+MaxCut(Q).

This is stronger than the previous same-side 2-factor lower bound in a different direction: degrees 0 and 4 in the active quotient are allowed and the local table certifies them.

Q is connected because L plus the internal edge between the two halves of each tile has connected quotient H. Its vertex degree equals the length of the corresponding L-cycle, so Q is Eulerian (loops count twice). If it has at least two vertices, every nonempty proper cut has positive even size, at least two. If the directed Q has more than one SCC, every source SCC is proper and has no edge entering it. Distinct source SCCs have no edges between them. The cut of the union of source SCCs therefore has at least 2s edges (the union is proper: connectedness implies some non-source SCC). If the directed graph has a single SCC, s=1 and any proper nonempty cut has at least two edges. Thus MaxCut(Q)>=2s with a directly constructible cut.

## 4. Domination by a directed parity forest

In each tile call a its special half and b its other half. We want an activity choice with one half having exactly one active port (unmarked) and the other having zero or two (marked). Initially make a unmarked and b marked. This meets the good-mask condition regardless of the free mark sign: aligned has one rail, skew has one hub. A flipped tile reverses the half roles; its a now must have zero active ports if aligned and two if skew, while b has one. This too gives a good odd mask. Thus each flip moves a mark from b to a, introducing one fixed mark sign at the head of the corresponding directed Q edge.

At an L-cycle, activity on successive edges flips at each unmarked half and stays constant at a marked half. Since its length is even, a consistent cyclic activity exists iff its number of marks is even. When it exists, the two complementary assignments are the only choices; either sign can be prescribed at one marked half.

Root a directed spanning forest of Q once in each source SCC: choose one vertex per source SCC, and for each other vertex choose a parent edge along a shortest directed path from the set of roots (distance strictly increases). Every vertex is reachable from a source SCC, so this is a spanning out-forest. In each rooted tree let T be the set of L-cycles with an odd number of initial marks. Choose a subset of tree edges having odd-degree set exactly T if |T| is even, or T symmetric-difference {root} if |T| is odd. This is the unique tree T-join, obtained by processing leaves upward. Flip the tiles represented by these edges. Loops are not used; each flip toggles parity at both incident cycles.

Every nonroot now has even mark parity. Root parity is odd exactly when its tree had odd |T|; let r count these roots. Since tree edges are oriented away from roots, every cycle receives at most one selected incoming edge, hence at most one fixed a-mark. A root receives none. For each odd root, toggle the mark status of any one halfvertex on that cycle, abandoning the good condition only for its tile. Even if the same tile is chosen twice, at most r tiles are defective. Roots have no fixed marks, so the change introduces no sign conflict.

Now every L-cycle has even mark parity and at most one prescribed mark sign. Choose its alternating/stationary activity independently, complementing if necessary to meet that sign. Every nondefective tile has exactly one marked half and one unmarked half satisfying its good-mask condition. Defective tiles have arbitrary masks, for which the fallback nine bound applies. Choose the corresponding local D witnesses independently; exterior masks contain the active masks, so gluing is valid. Total size at most 8m+r<=8m+s. Also r is congruent to m modulo 2, since there is initially one mark per tile. This proves the claimed D bounds, including the single-cycle case. The forest, T-joins and activity are all constructible in polynomial time (linear apart from the finite local tables; standard SCC and BFS procedures suffice).

## 5. Single-cycle case: interlacing supplies two units of C gain

Suppose L itself is one cycle, of length 2m. Match the two halves of each tile by a chord of this cycle. No chord joins consecutive halfvertices, because that would be an external edge within one tile, a loop in H. Some two chords interlace: otherwise choose a chord with the fewest intermediate vertices on one of its two open arcs. If that number is positive, every intermediate vertex must be matched to another intermediate vertex (else a chord crosses it), contradicting minimality. Zero is also forbidden. Thus there are two tiles with their four halves occurring alternately around L.

Mark these four halves, unmark the rest. The number of unmarked halves is even. Assign edge activity around L, staying constant at marks and flipping at unmarked halves. We claim the two marks of each tile have opposite activity signs. Indeed for consecutive marked halves x,y separated by ell edges, their signs differ by (ell-1) mod 2. Their global bipartition colors differ by ell mod 2. Therefore (sign XOR global color) flips at every consecutive mark. Interlacing means each tile's two marks are two steps apart in the four-mark order, so this XOR is equal at its two marks; the two tile halves have opposite global colors, forcing opposite signs. Hence each marked tile has exactly one full side active, while every other tile has one active port in each half. All masks are among the C gluing rule's cases and there are exactly two same-side masks. The four-way average gives c>=8m+2. Together with d<=8m+(m mod2), this completes the strict inequality.

## 6. General four-pole certificate and scope

The proof applies unchanged to any mixture of bipartite four-poles with two distinct ports on each bipartition side, supplied baseline weights B_v (possibly different), and a designated special side at each tile with one of two types of good odd masks: special side has at most one active port, or at least one active port. In the first type its flipped mark must be zero, in the second type two. Sufficient local hypotheses are: f(q)<=B_v on good odd masks, f(q)<=B_v+1 for all masks; C lower witnesses of weight B_v for q=0 and15 with the chosen global-color rule; weight B_v for each mixed-side active pair and each global-color choice using some p between q and q union that color; and four-way same-side average at least B_v+1. Replace 8m by sum B_v throughout. This gives a portable exclusion test for candidate tiles, not a necessity theorem for all four-poles.

The comparison uses only connectivity and bipartite external wiring of these tiles, not the previous matching polytope, cap-cycle T-join, or ring word census. The old bounds can remain useful numerically but their unresolved arbitrary-mixed scope is superseded. The induced-cycle packing and (1,2)-dominating witnesses are separate sets. Strict negativity on all these assemblies is not a proof of the unrestricted cyclically four-edge-connected cubic inequality; a different 4/6-pole or genuinely global construction remains necessary for a counterexample.

## 7. Exact replay

    python3 sims/fourport_sidecycle_agent14.py
    lean sims/FourportSidecycleAgent14.lean

The standard-library Python run enumerates the local 14-bit tables, checks every relevant entry, constructs the directed forest, defects, active cut or interlacing pair, and verifies all selected sets vertex-by-vertex on full assembled graphs. Seed 141208. Local PASS: 5,143 assemblies (all 256 type/orientation/order choices for two tiles, directed derangement pairs through m=5 with seeded ports, random connected quotients and adversarial rings/near-rings through m=60), 338 single side-cycle, 2,555 multiple-source, 4,472 root-defect cases, maximum 21 sources, minimum certified c-D gap 1. The proof does not infer a universal statement from these samples. Lean 4.36.0-rc2 local run PASS: both dominationWitnesses and cycleWitnesses checked by decide +kernel and report only [propext]. The analytic global argument is not formalized.

This resolves the full remaining T14 mixed-assembly comparison, a substantive structural exclusion for #1248. No additional original-problem count. Independent review and external priority pending.
