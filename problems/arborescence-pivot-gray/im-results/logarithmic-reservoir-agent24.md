# Logarithmic flexible-reservoir theorem for arborescence pivot Gray cycles

Agent 24 — 2 December 2026. A uniform constructive strengthening of the [many-hub SCC theorem](many-hub-scc-agent24.md) for Bonamy–Hoffmann–Legrand-Duchesne–Rote, arXiv:2603.28614v1, Problems 1–2. The earlier theorem required k+6 flexible leaves in one forest (k hubs). The new sufficient bound is ceil(log2(k+1))+5, with no assumption that the hub-kernel flip graph is traceable. This is a partial theorem, not an unrestricted solution. Independent mathematical review and external priority are pending.

## 1. Statement

Use the reduced SCC model: child-to-parent arcs, k hubs containing all vertices with multiple distinct internal outgoing neighbors, contraction of forced acyclic successor chains, and collapse of equivalent labels. The remaining flexible nonhubs form successor forests rooted at hubs, each with a binary choice of its internal successor or an exit. Let K be the nonempty hub-label layer graph and T any spanning tree of K of maximum degree d, taking d*=max(1,d).

Suppose B is a set of flexible coordinates and every nonempty layer constrains at most h of them, where h>=1. If

    |B| >= ceil(log2(d*))+4h+1,

then the local flip graph has a Hamilton cycle. In particular h=1 applies to any collection of flexible leaves in a single successor forest. Taking T to be a DFS tree gives d<=k+1, so it suffices to have

    ceil(log2(k+1))+5

such leaves. More generally selected leaves from h forests meet the displayed multi-forest bound. This is logarithmic in d for fixed h. Both conclusions allow arbitrary other forest structure and hub labels, including hubs without actual exits.

There is also a common-free-buffer variant: if the same set of at least max(2,ceil(log2(d+2))) coordinates is free in every layer, there is a Hamilton cycle. The sufficient bounds are not claimed necessary.

## 2. Layer geometry

For completeness, each fixed tuple a of hub labels chooses actual exits, direct hub arcs, or routes through the flexible successor forests. Set all flexible bits initially zero (internal successor). Each directed hub cycle C then traverses a set B_C of flexible coordinates. Distinct hub cycles have disjoint such sets: their destination hubs are disjoint, and the paths ending in distinct hub forests are disjoint. The layer is empty if some B_C is empty; otherwise its valid bit assignments are exactly

    L(a) = product_C (Q_{|B_C|} minus zero) times Q_{F(a)},

where F(a) is the complement of the union of the B_C. A cycle disappears precisely when at least one of its traversed coordinates chooses its exit. A new directed cycle cannot appear on making an exit choice. Thus the product description is exact.

The assignment t with bit one at every flexible vertex immediately below a hub and bit zero elsewhere belongs to every nonempty layer, since every nonempty cycle route contains such a vertex. At t, any flexible-target hub label acts as an exit and any direct hub arc stays unchanged. Hence K is itself a rooted arborescence flip graph on k vertices with labelled exit arcs. It is connected: to change one valid parent tuple into another, process the target tuple's vertices in order from its sink outward, changing the parent of each to its target parent. Every new parent has its target chain to the sink already and cannot create a cycle. Every edge of K lifts to a pivot edge at any identical bit assignment valid in both layers.

At a node of a DFS tree of K, two children changing the same hub coordinate would be adjacent, because their other coordinates agree. That is impossible for distinct DFS child subtrees. There are thus at most k children and at most one parent, proving d<=k+1. Finally, within any layer at most one route is used in each destination forest by the hub cycles. Any such route contains at most one flexible leaf, giving the leaf specialization.

## 3. Exponentially many distinguishable splice edges

The key change from the preceding linear reservoir theorem is to distinguish tree incidences by binary marker assignments, not by individual marker coordinates.

Write l=ceil(log2(d*)). Choose disjoint pools M,Q inside B of sizes l+2h and 2h+1. For a tree edge ab, at most 2h coordinates of either pool fail to be free in both layers. Thus there are at least 2^l>=d* distinct subsets of M intersect F(a) intersect F(b), and at least one member of Q intersect F(a) intersect F(b).

Root T, and process its edges parent-before-child. For the edge from a to its child b, choose a subset U of the common free marker pool different from all subsets previously assigned to edges incident to a. At most d-1 subsets have been forbidden, so this is possible; b has no previously processed incidence. Choose any q in the common free direction pool. The protected edge for this incidence at both layers is

    (t xor 1_U, t xor 1_U xor e_q).

Both assignments are valid in both layers because only free coordinates are toggled. At any layer all incident edges have distinct full marker subsets U. As all these subsets lie in that layer's free marker pool, their restrictions to it are distinct as well. In particular the requested edges at a layer lie in distinct marker fibres, and all are distinct. Their directions need not agree.

## 4. Local cycle containing every requested incidence edge

Fix a layer. Split its free coordinates F into P=M intersect F and R=F minus P, and let z be the restriction of t to R. Since at most h of Q are constrained, R contains at least h+1>=2 coordinates. Each requested edge in the free cube lies in a distinct P fibre and, within that fibre, is the edge from z to z xor e_q for some q in R.

We first construct a Hamilton cycle of the free cube containing all these edges. For each assignment p of P, construct a cycle on its residual cube Q_R. If |R|=2, use the square in every fibre. Every possible request is an edge of this square, and the two edges not incident to z are common safe splice edges.

If |R|>=3, fix a coordinate r of R. Every cyclic binary reflected Gray order with r fastest contains every r-direction edge. In a requested fibre with q!=r, take q second fastest and translate the reflected order to start at z xor e_r. Its first three assignments are z xor e_r, z, z xor e_q, so it contains the requested edge. In a fibre with q=r or no request, any reflected order with r fastest suffices. There are 2^(|R|-1)>=4 r-direction edges, exactly one incident to z; choose any two distinct others. These two edges occur in every residual cycle and are never requested. This argument also handles requests with differing directions, without demanding a spare coordinate for every incidence.

Take a reflected spanning path through the P assignments (a single vertex if P is empty). Splice the residual cycles along this path at the two common safe edges in alternation. A splice deletes a corresponding edge from each of two disjoint cycles and adds the two matching cross edges between their endpoints; it joins the cycles into one. Alternating the safe edges ensures an internal fibre never loses the same edge twice. Every requested edge survives. We now have a Hamilton cycle C_F on the entire free cube.

Let A be the product of the punctured factors on the constrained coordinates. Each nonempty punctured cube has a spanning path: delete zero from a cyclic reflected order, with the dimension-one case a singleton. Products of such paths have a serpentine spanning path, obtained by alternating the order of the preceding product as the next coordinate advances. Replicate C_F over every constrained assignment along this path. Since

    |F| >= |M|+|Q|-h = l+3h+1,

we have 2^|F|>=d+2. There are at most d requested free-cube edges. Choose two other distinct edges of C_F and splice the copies in alternation along the constrained path. This preserves the requested free-cube edges at every constrained assignment, in particular at t's constrained assignment. The result is a Hamilton cycle of the layer containing its entire prescribed set.

## 5. Global cycle and other variants

Construct such a cycle separately in every nonempty layer. For each tree edge ab, splice the cycles at the identical protected bit edge assigned to that edge: the two added cross edges are actual single-hub-label pivots. Distinct tree incidences have distinct protected edges in each layer. Since T is acyclic, the splices can be made in any order: each joins two current disjoint cycles, and cannot delete an unused incidence edge. The final cycle includes all valid states exactly once. If T has one node there is just its local cycle.

For the common-free-buffer variant, choose the same reflected cycle on the common buffer of size f in every layer. Reserve two distinct edges for replication, leaving 2^f-2>=d for tree incidences. Properly edge-colour T with at most d colours (greedy parent-to-child, skipping colours already used at the parent); use the corresponding common edge at the baseline values t on all other coordinates. At each layer the remaining graph is a product of punctured cubes and additional free cubes, hence has a spanning path by the same serpentine argument. Replicate and splice the common cycle over this path using the two reserved edges. The rest of the global construction is identical.

The labelled conclusion before reduction follows from the earlier many-hub theorem's label expansion; here is the argument. For a collapsed label with multiple equivalent copies, every maximal run of reduced cycle vertices using it is expanded to a path of cliques. Traverse all copies in each state fibre once, choosing the start label to equal the preceding fibre's end label; boundary transitions to other labels allow any copy. If the run is the entire cycle, use copies of the cycle and splice along alternating two edges over the clique labels. Restore equivalent labels one at a time. Forced chains are fixed coordinates, and forced parallel labels are clique factors, handled by the same product operation. This proves the cycle claim for the original local SCC. As before, a product with any other traceable SCC factors remains cyclic by cycle replication over their product spanning path.

## 6. Reproduction, scope and remaining questions

Run the standard-library [checker](../sims/logarithmic_reservoir_agent24.py) with Python 3. It constructs the actual splice cycles and independently checks closure, coverage, uniqueness, and every transition. The abstract-layer suite includes degree-20 tree incidences, arbitrary valid common baselines, one- and two-constrained-coordinate reservoirs and both stars and non-star trees. A separate strongly connected original-parent-model suite uses the directed cycle of hubs, targets every leaf, enumerates literal parent-chain validity independently of the layer formula, and runs an actual DFS on hub-label tuples.

Executed output:

    {'cases': 121, 'states': 431840, 'max_degree': 20, 'status': 'PASS'}
    {'actual_sccs': 12, 'layers': 681, 'states': 80832, 'status': 'PASS'}

The mathematical proof is uniform, independent of these finite diagnostics, and not formalized in Lean. The threshold ceil(log2(d))+5 is strictly below d+5 for every integer d>=2, and the hub bound is logarithmic rather than linear. No lower bound on the necessary reservoir size is claimed. This does not resolve arbitrary kernels with no such reservoir or the unrestricted Gray-path problems; no original-problem count increment. Next seek variable direction pools with smaller buffers, or odd-layer pairing without a buffer. External priority and independent review remain pending.
