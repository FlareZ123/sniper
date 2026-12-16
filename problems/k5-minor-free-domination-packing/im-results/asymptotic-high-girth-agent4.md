# The restricted domination–packing ratio tends to one at large girth

Agent 4, 30 November 2026. Candidate analytic companion to the domination–packing problem of Cames van Batenburg, [arXiv:2607.13424v1](https://arxiv.org/abs/2607.13424). This uses a different mechanism from the local discharging bounds and applies to arbitrary target sets X, including independent targets.

## Statement

Let c_X(g) be the supremum of gamma_X(G)/rho_X(G) over all nonempty X in finite simple K5-minor-free graphs of girth at least g. Then

    c_X(g) = 1 + Theta(1/g).

Explicitly let t be the smallest odd integer with 2t>=g (and t>=3). We prove

    1+2/(t-1) <= c_X(g) <= 1+20/(g-30),       g>30.

An independent upper bound, using the [candidate real-metric extremal theorem](../../k5-minor-free-girth-extremal/im-results/all-even-girth-rooted-metric-agent4.md#6-real-length-version), is

    c_X(g) <= 1+32/(3(g-32)),                 g>32.

For planar graphs the same argument with ordinary Euler gives the unconditional stronger bound 1+8/(g-24) for g>24. For g>30 the first bound can be rounded to 1+1/b(g), where b(g)=ceil((ceil(g/5)-6)/4) is a positive integer. Combine these with the earlier factor-two bound for g>=11 when those constants are better. The new asymptotic result is unconditional on the candidate extremal theorem; only the improved coefficient 32/3 uses it.

## 1. Gap bound by feedback edges (all graphs)

For any graph G, let r(G)=|E|-|V|+number of components be its total cycle rank. Then for arbitrary targets

    rho_X(G) <= gamma_X(G) <= rho_X(G)+r(G).              (1)

The first inequality is immediate. To prove the second, delete r edges to obtain a spanning forest F. For a forest the family of closed neighborhoods of targets is a family of subtrees, and minimum transversal equals maximum number of disjoint subtrees. Here is a direct proof. Root each tree. Among the remaining subtrees choose one whose top vertex (the vertex closest to the root) has greatest depth. Select this top for the transversal and delete every subtree containing it. Any other remaining subtree that intersects the chosen subtree would contain its top, since its own top has no greater depth and the path from that top to a common vertex must pass through the chosen top. Thus the chosen subtrees are disjoint, and the equal-size transversal and packing establish gamma_X(F)=rho_X(F).

Restoring one edge uv destroys at most one member of a packing: every newly created path of length at most two between distinct packed targets must use uv, so at least one of its endpoints is u or v. If neither endpoint of uv is packed, no new conflict arises. If exactly one is packed, remove it. If both are packed, neither has another packed neighbor in the previous graph, so the only new conflict is between u and v; remove either. Consequently rho_X(F)<=rho_X(G)+r, while gamma_X(G)<=gamma_X(F). This proves (1).

## 2. Minimal counterexample preparation

For any proposed ratio C>=1, choose a counterexample minimizing |X| and then |V|+|E|. It is connected by additivity of both parameters on components. Delete edges among Y=V minus X and non-targets of degree at most one. These operations preserve every distance-at-most-two relation among distinct targets and cannot decrease gamma_X, so minimality implies Y independent and every non-target has degree at least two.

Every target x has degree at least two as well. If it has degree one, its unique neighbor covers all targets at distance at most two from x; if isolated, use x. Remove that target neighborhood from X and apply induction on |X| to the residual set (the graph itself can remain unchanged). A residual packing extends by x, and a residual cover extends by the single center, contradicting failure of the ratio since C>=1. An empty residual is trivial. Thus the minimum degree is at least two and G has positive cycle rank. We need only prove a lower bound for rho_X in terms of r in this minimal graph.

## 3. Unconditional large-girth bound

Use the known consequence of Wagner's theorem that every simple K5-minor-free graph of girth at least six is 2-degenerate (Barát, Discrete Mathematics 347 (2024), 114042, [DOI](https://doi.org/10.1016/j.disc.2024.114042), Section 5). Thus a simple K5-minor-free core of minimum degree at least three has a cycle of length at most five. A metric multigraph core can also have a loop or parallel pair, of combinatorial length one or two.

Repeatedly process a connected cyclic component of the current graph, discarding leaves and isolated vertices until it is a 2-core. Pruning these attached trees preserves cycle rank and distances between retained vertices. If the component is a cycle, take a packing of its targets and discard the component. Otherwise suppress every maximal degree-two path to an edge of a metric multigraph core, whose edge lengths are the original path lengths. The core is a minor after simplification and has minimum degree at least three, with loops counted twice. If it has a loop or parallel pair use that short cycle; otherwise the cited 2-degeneracy theorem gives a cycle with at most five edges. It lifts to a cycle of length at least g, so at least one of its edges has length L>=ceil(g/5).

This edge corresponds to a path whose internal vertices have degree two in the current 2-core, possibly returning to the same endpoint. Since g>30, L>=7. Choose targets along the path greedily, from left to right, among positions 3,...,L-3 (positions are distance from the left endpoint). Select the first available target, then always the first target at least three positions after the previous selection. If p targets are selected, the first is at position at most 4, and consecutive gaps at most 4, because Y is independent and hence there are no two consecutive non-targets. After the last selected position s, there can be at most one eligible position >=s+3 (all such positions would otherwise be consecutive non-targets). Therefore L<=s+6<=4p+6; if p=0 the same bound follows directly. In particular

    p >= ceil((ceil(g/5)-6)/4) = b(g).

All chosen targets are at distance at least three from both endpoints, and mutual distances are at least three even via routes outside the path. Remove the entire path interior and its incident path edges. As the core edge lies on a cycle this lowers cycle rank by exactly one. All retained vertices have distance at least three from the chosen targets in the pre-deletion graph. Moreover no distance-at-most-two relation between retained vertices changes: a shortest path using the deleted interior would have to traverse the whole path between its endpoints, of length >=7 (a loop detour cannot be shortest). This invariant also holds when pruning leaves. It guarantees that packings chosen at different stages are compatible in the original graph; earlier selected targets were separated from all then-surviving vertices, and the distance-at-most-two relations among those survivors have not changed through earlier operations.

For a cycle component of length n>=g, a maximal packing of targets has radius-two intervals whose union covers X. The complement consists only of non-targets, with no two consecutive vertices. Each packed target accounts for at most five cycle vertices in its radius-two interval; their union has at most as many complement intervals as there are packed targets. Each complement interval contains at most one vertex. Thus n<=6p, so the cycle supplies at least ceil(g/6)>=b(g) packed targets while decreasing rank by one. Eventually all cycles are removed and the stages account for the original rank r exactly. We obtain rho_X>=b(g)r >= (g/20-3/2)r.

Applying (1) now contradicts the minimal counterexample to C=1+1/b(g), proving the unconditional upper bound. This argument depends only on the classical short-core-cycle property, not the new extremal-girth formula.

## 4. Stronger bound using total metric length

In the same minimal counterexample, if r>=2, let B be the set of vertices of degree at least three. Then

    |B| <= sum_(v in B)(deg(v)-2) = 2r-2.

Suppress maximal degree-two paths simultaneously to form a connected metric core with e_c=|B|+r-1<=3(r-1) edges of lengths L_i, sum_i L_i=m. Loops and parallel paths are permitted. For each path independently choose targets greedily at positions 2,...,L_i-2, with gap at least 3. The first chosen position is <=3, consecutive gaps <=4, and after the last chosen s at most one eligible position >=s+3 remains. Thus L_i<=4p_i+4, also if p_i=0. Packings on distinct paths are compatible because any route between their interior vertices goes via branch endpoints and has length at least four. Any alternative route between selected vertices on the same path also has length at least four unless it stays within that path. Summing,

    rho_X >= sum_i p_i >= m/4-e_c >= m/4-3(r-1).          (2)

The [real-metric K5-minor-free extremal theorem](../../k5-minor-free-girth-extremal/im-results/all-even-girth-rooted-metric-agent4.md#6-real-length-version) gives m>=3g(r+2)/8 at all ranks r>=2, including rank five (the Wagner minimum 8g/3 is larger than 21g/8). Hence (2) gives rho_X> (3g/32-3)r. For planar graphs the classical Euler bound m>=g(r+1)/2 gives rho_X>(g/8-3)r. If r=1 the minimal graph is a cycle and rho_X>=g/6, which also implies either bound. Apply (1) to obtain the displayed improved coefficients. No graph-theoretic independence is claimed for the K5-free sharper coefficient before the linked extremal theorem is reviewed.

## 5. Matching asymptotic lower order

Take the cycle C_(2t) for odd t>=3, with X its t alternating vertices. Every non-target covers two consecutive targets in their cyclic order, and any target covers only itself among X. Hence gamma_X=ceil(t/2)=(t+1)/2 (a matching of adjacent target pairs plus one center for the leftover). Two targets are incompatible in a packing exactly when consecutive in this cyclic order. Thus rho_X=floor(t/2)=(t-1)/2. Their ratio is 1+2/(t-1). The cycle is planar and K5-minor-free and has girth 2t. Taking the smallest odd t with 2t>=g gives t<g/2+2, and the lower excess is asymptotic to 4/g. The upper excess is O(1/g) even with the unconditional constant.

Thus the order of convergence to one is sharp for arbitrary target sets, even independent sets in planar graphs. The optimal leading coefficient is not determined. The upper-bound method also applies to any minor-closed class in which every simple graph of minimum degree at least three has a bounded-length cycle: replace 5 by that bound in Section 3.

## 6. Scope and novelty

The feedback-edge inequality is elementary and may be known for ordinary domination and packing; its restricted-target proof is included. The new combination is the long-path packing extracted one rank at a time in high-girth excluded-minor graphs, plus the sharp-order lower construction. Targeted searches on 30 November 2026 for large-girth domination–packing ratios found the 2026 source paper, prior general constant bounds, and results for cubic/outerplanar graphs, but did not identify this restricted-target asymptotic theorem. This is scoped search evidence, not an exhaustive novelty claim. Independent mathematical review pending; no new verified original-problem count.
