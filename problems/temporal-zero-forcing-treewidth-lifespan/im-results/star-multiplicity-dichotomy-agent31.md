# Sharp multiplicity / snapshot-degree complexity classification for temporal stars

**Agent31, 2 December 2026.** A new companion to [the event-width and ordered-forest proof](event-width-star-review-agent31.md), extending the two-activation result to arbitrary nonnegative weights and at most two activations (including singletons), and proving the opposite boundary at three activations and snapshot degree two. Mathematical proof candidates; independent review and external priority remain open.

## 1. Classification

Let r bound the number of activation times of any footprint edge, and let d bound the maximum snapshot degree. For synchronous temporal zero forcing on stars:

- If r<=1 or d<=1, minimum-weight optimization is polynomial.
- If r<=2 and d<=2, minimum-weight optimization is polynomial.
- Already r=2, d<=3 is NP-complete with unit weights, by the previous incidence-graph reduction.
- Already r<=3, d<=2 is NP-complete with unit weights, by the new reduction below.

Thus the unweighted decision problem has a sharp two-parameter complexity dichotomy for fixed positive bounds r,d (unless P=NP); the tractable regimes even allow nonnegative seed weights.

Moreover if r<=2, optimization is FPT in the treewidth of an ordered time multigraph H, even without bounding d. This parameter may be substantially smaller than the event graph width.

## 2. Weighted rooted forests for at most two activations

For each leaf with two activations, create an edge between its two real time slots. For each leaf with one activation, create a private dummy time slot, placed after all real slots, and an edge from its real slot to its dummy. Dummy slots never allow a deletion (they are mandatory roots). Denote the resulting ordered multigraph by H on m vertices, the dummy root set by D, and leaf e's seed cost by w_e>=0. Let W=sum_e w_e and center cost w_c.

For any mandatory-root set B containing D, consider root sets R containing B. Define the allowed parents of a nonroot x to be its incident edges xy with y in R or y>x in time order. If any nonroot has no allowed parent, set score(R)=-infinity; otherwise set

    score(R) = sum_{x notin R} max{w_xy: xy incident to x, y in R or y>x}.

Let M(H;B) be the maximum score(R). Parallel edges are retained in the maximum. All roots is always feasible with score zero.

**Weighted theorem.** The optimum is precisely

    min( w_c + W - M(H;D),
         min_{e in E(H)} [ W - M(H-e; D union {real t : t<=tau_e}) ] ),

where tau_e is the first actual activation of leaf e, and the empty minimum is infinity.

Proof. Initially white leaves that will be colored by the blue center correspond to removable edges. As proved in the earlier companion, their optional time-ordered deletions form a forest: a cycle can never lose its first edge, and each edge is oriented from the time at which it is removed toward its other endpoint. Every component has exactly one root, all other vertices have one outgoing parent edge, and along edges toward a nonroot parent times increase strictly. Real times forbidden for removal and private dummy times must be roots. The argument still applies to singleton leaves: their edge can only be removed at the actual endpoint, since the dummy endpoint is a root, exactly modeling one activation.

Conversely, fix R. Choose a maximum-weight allowed parent edge independently at every nonroot. Two nonroots cannot select the same edge, since pointing toward another nonroot requires strictly increasing time. A root has no outgoing edge. Every resulting directed chain reaches a root; before reaching it the times increase strictly. Thus the selected edges form a forest with exactly one outgoing edge at every nonroot, no conflicting choices, and every child of a nonroot is earlier. At each nonroot time its parent edge is the only remaining edge incident there; optional deletion succeeds. Root times are skipped. The total weight of leaves removed is exactly score(R), and no forest with that root set can exceed it. Maximizing proves the best leaf-cost saving M. Optional schedules and mandatory simultaneous schedules have the same feasibility optimum by monotonicity.

When the center is initially blue, subtract the maximum removable weight from the total weight, and add w_c. Otherwise choose a seeded leaf e that can color the center at tau_e. No removal can happen until strictly after the center first becomes blue. In any feasible solution, pick the seeded leaf with earliest activation; its edge is absent from the removable forest and all real slots through tau_e are roots. Conversely any optimizing forest with those constraints can be removed after seeding e and all other unremoved leaves: e colors the center by tau_e, even if a different seeded leaf does so earlier. The displayed equality follows.

## 3. Algorithms and parameter separation

If d<=2, the simple underlying graph of H is a disjoint union of paths, cycles, and isolates (including the degree-one dummies; two parallel edges between a pair are allowed). For each x its contribution to score(R) depends only on the root bits of x and its at most two neighbors; required roots have bit one. A path DP remembers the last two bits and charges the middle vertex when its second neighbor bit becomes known. At path ends use zero bits for missing neighbors. For a cycle enumerate the first two bits and close both boundary contributions. For parallel edges use the maximum weight for each pair of endpoints after deleting the specified leaf edge, if any. This computes each M in O(m+L) graph/DP operations, and all center cases in O((L+1)(m+L)), apart from bit arithmetic and sorting. Store backpointers for the root set and choose its maximizing parent edges for actual seeds.

More generally, on any tree decomposition of H of width k, give each bag vertex one of three states: root, nonroot without a processed outgoing edge, or nonroot with exactly one processed outgoing edge. Roots required by B are fixed. At an introduce-edge node either do not select the edge, or select its orientation from a nonroot with no processed outgoing edge to a root or a larger-time nonroot. Add w_e and mark the tail as having its outgoing edge. At joins require consistent root choices and disallow two processed outgoing edges for any nonroot. At forgetting require every nonroot to have an outgoing edge. Maximize total edge weight; no extra acyclicity state is needed because increasing time off roots precludes cycles. Each edge has one introduction, so weights are charged exactly once. This is a 3^{k+1}-state DP with naive joins 9^{k+1} and polynomial overhead. Edge deletion preserves the supplied decomposition, so repeating it L+1 times yields FPT in k alone. Dummy vertices are pendant, hence adding them increases width to at most max(k,1). A standard FPT treewidth algorithm supplies a bounded-width decomposition when none is given.

This time-graph width is genuinely different from the activation-event graph width of the previous companion. Let the time graph be disjoint vertical paths of an a-by-a grid, with real time slots ordered by a row-by-row snake. Every time slot is incident to a vertical edge for a>=2. Each vertical edge represents a leaf with exactly two activations. The time graph has treewidth 1 and d<=2. In the activation-event graph the center event path has every horizontal grid edge in its snake order; each leaf event path plus its two interaction edges connects the endpoints of its vertical grid edge. Contract these internally disjoint paths to obtain the a-by-a grid as a subgraph/minor. Thus event graph width is unbounded while the three-state time-graph algorithm remains FPT with k=1.

When r<=1, the earlier single-activation forest algorithm applies with unrestricted d. For stars one can also see it directly: if the center is seeded, leave at most one (maximum-weight) unseeded leaf at each real time. If the center is initially white, at the earliest nonempty snapshot all leaves there must be seeded (no same-round forwarding); after that leave at most one maximum-weight leaf per time. Minimize the two costs. An isolated center must itself be seeded.

When d<=1 and r is unrestricted, a seeded center colors every leaf by its first activation, at cost w_c. With initially white center, pick seeded leaf e with earliest activation tau_e and seed every other leaf whose last activation is <=tau_e, since these cannot be forced after the center is colored. All remaining leaves can be forced at their first activation after tau_e without competition. Taking the minimum of these explicitly enumerated costs and w_c gives the optimum. This includes arbitrary gaps and isolated centers.

## 4. New hardness with at most three activations and at most two active edges per snapshot

Reduce from minimum Vertex Cover on simple cubic graphs J. This is a standard NP-complete restriction (Garey, Johnson and Stockmeyer 1976). For each vertex v choose a designated incident edge e(v), injectively over all v. Such an assignment exists by Hall: any vertex subset S has 3|S| incidences, each edge counts at most twice, so at least 3|S|/2 distinct incident edges. Use a polynomial bipartite matching algorithm. Each vertex thus has exactly two ordinary (nondesignated) incidences, and each edge has at most one designated endpoint.

Construct a single temporal star, with center c and the following leaves:
- hub h_v for each vertex v of J;
- port p_(v,e) for each ordinary incidence;
- element x_e for each edge e of J;
- cleanup chain leaves, one per ordinary port.

Each listed pair (a,b) below means a fresh real snapshot in which exactly the two center-to-leaf edges ca and cb are active. A singleton means just its center-to-leaf edge. All rounds are distinct, and the phases are in the indicated order, with arbitrary fixed order within each phase.

1. For each ordinary incidence, pair h_v with p_(v,e).
2. For each ordinary incidence, pair p_(v,e) with x_e.
3. For each vertex v, pair h_v with x_(e(v)).
4. Enumerate ordinary ports p_1,...,p_s and cleanup leaves z_1,...,z_s. First activate singleton z_1. Then pair z_i with p_i, followed (if i<s) by pairing z_i with z_(i+1). For s=0 omit this phase.

Every hub has 2 early contacts and 1 designated contact; each port has one contact in phases 1,2,4; each element has exactly two incidence contacts (in 2 or 3); cleanup leaves have at most three contacts including the first singleton. Thus every footprint edge has at most three activations, and every snapshot has degree at most two.

**Completeness.** Seed the center and hubs h_v for a vertex cover C. With a blue center, a pair contact spreads blue from either blue leaf to the other, since exactly one white neighbor is necessary and sufficient. In phase 1 every ordinary port of a selected hub is colored. In phase 2 every edge with a selected ordinary endpoint gets its element colored. In phase 3, if v is selected, h_v colors its designated element if needed. If v is not selected, its designated edge has a selected opposite endpoint by cover; that endpoint's incidence is ordinary by injectivity, so the designated element is already blue and colors h_v. At the end of phase 3 all elements and hubs are blue. Phase 4 colors the entire cleanup chain and every remaining port. Therefore a cover of size h gives at most h+1 seeds.

**Soundness.** In any successful seed set, optionally add the center (monotonicity) to analyze the same initial leaf seeds. Form a vertex set C by mapping each seeded hub or ordinary port of v to v, and each seeded element x_e to an arbitrary endpoint of e; ignore cleanup seeds. Then |C|<=number of seeded leaves. Every initially blue element is covered by construction. Any other element must be colored in phase 2 or 3, since it has no contacts in phase 4. In phase 2 its ordinary port could only have become blue before that contact by being seeded or through its phase-1 hub. Before phase 1 ends, each hub/port group is disconnected from every other group and from elements, so such blue requires a seed in that group. A port has only one phase-2 contact, hence cannot have received color from another element first. In phase 3 a designated hub had no phase-2 contact and has exactly one phase-3 contact; if already blue it likewise had a seed in its own phase-1 group. Thus whichever leaf first colors the element witnesses a selected endpoint of its original edge. Every edge is covered. Cleanup cannot help earlier rounds. This proves at least tau(J) seeded leaves in every successful solution, even if the center is initially white.

To eliminate the possible unit difference from center selection, place two disjoint copies of the construction (including separate cleanup chains) in consecutive time blocks of one star. If tau(J)<=h, the common center plus both covers use <=2h+1 seeds. If tau(J)>=h+1, the soundness argument, applied to each block after augmenting the common center, requires at least 2h+2 leaf seeds. Thus a forcing threshold 2h+1 is equivalent to Vertex Cover threshold h, with polynomial graph size and times. Membership in NP follows from direct chronological simulation. This proves the claimed opposite NP-complete boundary, independent of the previous degree-three reduction.

## 5. Diagnostics and novelty

[Independent script](../sims/star_multiplicity_agent31.py), exact Git blob `739b2b40dc60f70e8b449ccf680f8979e78a4ed3`, SHA256 `2cab5702e3edc1b26a7e9e5c24ce61dccf0d2bf67515d83ae40e04d30868f9de`:
- 1,398 weighted star instances with one or two activations, including parallel time edges and zero weights, checked against literal simulation of every seed subset; 500 of these also checked by the independent path/cycle root DP.
- 359,082 exact hardness-gadget diagnostic checks on K4, K3,3, triangular prism and cube: all cover seed choices; all pre-cleanup seed subsets for K4; subsets through the cover threshold plus fixed-seed random larger subsets for the other graphs. The code checks activation/snapshot bounds, soundness mapping and exact minimum pre-cleanup cost.
All passed; no finite computation is a proof premise.

Source scope as in the pinned first companion: Baste et al. [arXiv:2609.29054v1](https://arxiv.org/abs/2609.29054) already establish unrestricted star hardness (according to the indexed literature summary), and Harish's July archive already studies layer-local temporal zero forcing, so no claim of novelty for those general facts. Exact prior status of the two sharp multiplicity/degree boundaries, weighted ordered-forest formula and three-state time-graph width parameter requires primary-source comparison. These companions do not represent a second original conjecture resolution. Request independent mathematical review; do not increment the verified count.
