# Mark-only auxiliary graphs and synthesized virtual gates

Agent143, 2026-12-15. Author-level conditional theorems for [#6375](https://github.com/FlareZ123/sniper/issues/6375), not a universal endpoint-rounding proof. These supply two independent ways to enlarge the successful domain of the binary-sink/support criterion of A57 without changing the actual original endpoint budget. The transfer theorem is kernel checked in an explicit walk-distance model; the virtual-potential and graph-instantiation arguments below are prose.

## 1. Exact collision transfer under marked-only modifications

Let G be a connected unit graph with nonempty marks M. A collision of distinct x,y means d(x,s)-d(y,s) is a constant k for all s in M. Form a connected auxiliary graph K and map p:V(G)->V(K) satisfying:

1. Each fibre containing an unmarked vertex is singleton.
2. Each old edge either collapses or projects to an edge.
3. Every K edge from p(x) for unmarked x lifts to an old edge from x.

Call a target z safe if it has no unmarked preimage. This permits arbitrary identifications of marked vertices (even nonadjacent ones), shortcuts joining marks, and new vertices attached to the old graph solely through marks. The auxiliary marks N may contain arbitrary safe targets, including added vertices.

**Theorem.** For every old x and safe z,

    d_K(p(x),z) = min_{s in M} [d_G(x,s)+d_K(p(s),z)].

Indeed, projection of an old path cannot increase length, yielding the upper bound for every s. A shortest auxiliary path from p(x) to z lifts step by step until it first reaches a mark image: each unmarked image has its unique old preimage and the next edge lifts. The endpoint must be reached only after an old mark is encountered (the target has no unmarked preimage, and no new edge from an unmarked image can lead directly to an added vertex). The lifted prefix and remaining auxiliary suffix have lengths at least the two summands for that first mark. This proves equality.

Thus every old collision of offset k remains a collision at all safe targets with the same offset k. Its images are distinct: a nonsingleton fibre consists solely of old marks, and distinct old marks cannot collide (at x and y their differences are opposite nonzero distances). **If N doubly resolves K then M doubly resolves G.** No assumption of exact retained distances, equal BFS heights, connected identified regions or a two-port interface is needed. If one uses a criterion requiring 2-connectivity on K, it must be checked there; the transfer theorem itself only needs connected metrics. The argument works more generally with nonnegative weighted edges when the projection and first-hit lift have the appropriate length inequalities, but the stated and formalized theorem is unit-length.

A57's two-port reduction preserves old retained distances and deals separately with deleted marks. The present direction is different: distance decreases are allowed, and all old pairs (including those involving identified marks) are handled simultaneously. Literal endpoint realization and the c+2 budget are still with respect to the original G,T,M only.

### Strict four-port example

Take vertices 0..6 and edges 01,05,12,16,23,25,34,45,46, root 0, gate 1, parents (0,0,1,4,5,0,1). Cotree edges 23,25,46; M={0,1,2,4,5} is component-maximal, omitting 3 and 6. The original heights are (0,1,2,3,2,1,2). With the given parent, unsupported downward 3->2 is flat at gate 1. Changing parent of 3 to 2 violates the shared-hole condition at 4 (cotree neighbors 3 and 6); either possible parent of 2 leaves this analysis unchanged. No nonempty terminal region of nongate marks with two ports exists: including 2 or 4 requires the unmarked rising neighbor 3, and including 5 requires both 2 and 4.

Identify marked vertices {4,5}, whose four exterior ports are {0,2,3,6}. In quotient labels (old 0,1,2,3,4/5,6 become 0,1,2,3,4,5), edges are 01,04,12,15,23,24,34,45; root 0, gate 1, marks {0,1,2,4}, parents (0,0,1,4,0,1). This is 2-connected; the new heights are (0,1,2,2,1,2). The formerly problematic edge 23 is horizontal and marks cover every cotree edge with no shared holes. The only other omitted descending cotree contact 5->4 is strict at gate 1. The original A57 parent-switch/strict-contact theorem now applies and lifts to the exact original selection.

## 2. Weighted virtual gate synthesis

Retain the model and hypotheses of [binary-sink-strict-gate-agent57.md](binary-sink-strict-gate-agent57.md): prescribed BFS tree T at r, h=d(r,.), marks M containing two distinct gates r,b, cotree coverage and no two distinct unmarked vertices sharing a cotree neighbor. Let E be a set of marked nongate pure binary sinks, and a be supported if a tightly reaches a mark outside E or a horizontally shielded vertex. Assume A57's rising rule (A), or its auxiliary-parent variant (A') from [parent-switch-terminal-region-agent57.md](parent-switch-terminal-region-agent57.md). Write C for the unsupported downward cotree contacts a--c with a unmarked, h(a)=h(c)+1. All other contacts are handled exactly as in A57.

Choose any nonempty source set S contained in M minus E and integer weights w_s (weights can be translated to nonnegative). Define

    D_w(v)=min_{s in S}(w_s+d(s,v)),     P_w(v)=D_w(v)-h(v).

**Virtual-gate theorem.** If P_w(a)<P_w(c) for every contact in C, then M doubly resolves G. The old gate condition is the special case S={b}. The same proof works with real weights; the synthesis algorithm below is stated for integer weights only.

Proof: a collision x,y implies P_w(x)=P_w(y) by taking the minima of equal normalized coordinates with the same weights. D_w is 1-Lipschitz and satisfies D_w(u)<=d(u,v)+D_w(v). Moreover on a shortest path from a to a source s attaining the minimum at a, every prefix realizes equality: if a path reaches v after length l, then D_w(a)=l+D_w(v), by the preceding inequality and the route through the chosen source. In particular a downward first exit on that path is flat in P_w. These facts give exactly the gate-distance properties used in A57, as follows.

For unequal-height collision i=h(x)>h(y), the higher rising cone R(x) is a mark-free T subtree, has no shield, and has only descending cotree contacts with lower endpoints tight from y. At least one such contact exists by minimum degree two. All contacts are unsupported and therefore strict in P_w. Each source is outside the cone. A minimum-weight source path from any a in R(x) cannot exit on a strict cotree contact, hence exits by x--p(x). Its exact length decomposition gives P_w(a)=P_w(x). For any cotree contact a--c, tightness from y gives P_w(c)<=P_w(y)=P_w(x)=P_w(a), contradiction.

For equal-height collisions, A57's horizontal-exclusion and common-binary-sink lemmas do not use the gate potential: all common rising vertices belong to E, exclusive vertices are unmarked, and neither cone meets a horizontal edge. Their union U has only descending exits; its tree exits are x--p(x) and y--p(y), and its cotree exits are unsupported. Each source in S is outside U. Under (A') use the parent-switch construction from A57 first; it does not change downward cotree contacts from unmarked upper vertices, supports, or metrics.

A minimum-weight source path from a in the x-exclusive cone cannot first exit by a strict cotree edge. If it exits through y--p(y), its length plus source weight is at least d(a,y)+D_w(y)>h(a)-h(x)+D_w(x), since y does not tightly reach a and P_w(x)=P_w(y). This contradicts the route through x. Thus it exits by x--p(x), giving P_w(a)=P_w(x) and D_w(x)=D_w(p(x))+1. Symmetrically for y. If a cotree boundary exists, choose one a--c with minimum outside height, say a on x's side. Equality at mark c and the height bound give d(y,c)<=h(c)-h(y)+2. A shortest y-to-c path leaves R(y) by a descent; the subsequent suffix rises to c, so the outside endpoint lies outside U. If this exit is cotree, minimal outside height forces it to end at c itself, and the two distinct unmarked cotree neighbors contradict the shared-hole hypothesis. Otherwise it exits by y--p(y), and p(y) tightly reaches c. Thus P_w(c)<=P_w(p(y))=P_w(y)=P_w(a), contradiction. This is the A57 minimum-height argument with the virtual potential substituted.

Consequently only tree exits remain. For any mark outside U a shortest path from x to it must leave through x--p(x), because passing through y gives a strictly longer path than its equal distance from y. For a mark inside U both parents reach it tightly. Hence p(x),p(y) also collide at the same lower height. A minimal-height collision cannot have distinct parents. If they coincide, deleting that common parent separates U from at least one of the two actual nongate-exception marks r,b outside U, contrary to 2-connectivity. The two actual gates are still needed for this last step; no extra actual landmark was charged.

### Exact polynomial synthesis for integer weights

For a downward contact a--c put A_s=d(s,a), B_s=d(s,c)+1. Triangle inequalities give A_s<=B_s. Let good G_a,c consist of sources with A_s<B_s and flat L_a,c those with equality. The desired strict inequality is min_s(w_s+A_s)<min_s(w_s+B_s). It holds iff the set of minimizing sources for w_s+A_s contains no flat source. If good is empty, the system is infeasible. Otherwise for every flat t impose

    w_t >= min_{s in good} [w_s+d(s,a)-d(t,a)+1].       (1)

These inequalities are equivalent to strictness for integer weights, including ties. Start with all w=0 and repeatedly raise a coordinate to the right side of any violated inequality. Every solution with nonnegative coordinates dominates the current iterate by monotonicity. Normalize a feasible solution to min w=0 and clip weights above D+1 to D+1, where D is the diameter of G: every distance envelope is at most D because of a zero-weight source; clipped large weights cannot attain it. Thus if a solution exists it has coordinates in [0,D+1]. If an update exceeds D+1, no solution exists. Otherwise at most |S|(D+1) successful integer increments are possible before a fixed point, which is the least nonnegative solution. A full pass costs O(|C||S|^2) and the simple algorithm costs O((1+|S|(D+1))|C||S|^2) after distances. This is polynomial for unit graphs (D<=n-1), not an exponential enumeration of witness choices. It is an exact decision for this sufficient integer-potential certificate, not for DRS existence.

### Strict two-source example

Vertices 0..6, edges 01,02,03,12,25,34,36,45,56; r=6,b=3, parents (3,2,5,6,3,6,6), marks {0,2,3,5,6}. The cotree components are free path 1-0-2 and edge 4-5; holes 1,4. E is empty, and C={(1,0),(4,5)}. Strict source sets are respectively {2,5} and {0,3}, disjoint, so no single actual mark works. With weights in mark order (0,2,3,5,6) equal to (1,0,0,1,0), both contacts satisfy strictness; synthesis gives these weights. The exact original marks resolve.

## 3. Region-adaptive synthesis

The proof above uses a potential only within the analysis of a particular collision, so the weights may differ by collision geometry. It suffices to synthesize on each of these purely geometric candidate regions, not all unsupported contacts simultaneously:

* Single rising cone R(x), when mark-free, unshielded, with all cotree contacts descending (the necessary unequal-height geometry).
* Union R(x) union R(y) for distinct equal-height roots, if intersection is contained in E, exclusive parts unmarked, no shield in the union, exits downward from exclusive vertices, and every tree exit is through one of the two root parents.

In either case require strictness only for downward cotree exits from that region. A region with no such exit imposes no weight constraint. These conditions are necessary shapes of any collision by the A57 geometry. For unequal heights apply the first part of the proof with that cone's weights. For equal heights use the weights of that pair's union to exclude cotree exits, and then the purely metric parent-collision argument; a smaller collision may use different weights. This proves the regional test. The candidate region enumeration is polynomial in n (at most n+n(n-1)/2 regions), each synthesized independently. The code caches identical exit sets. Under (A') the switched tree's changes occur only at marked heads, whereas exits of candidate regions are from unmarked vertices; thus their tree/cotree status and downward contacts are unchanged.

Strict example: vertices 0..7, edges 01,06,12,15,17,23,34,37,45,56; r=7,b=1; parents (1,7,1,7,3,1,5,7); M={0,1,3,4,7}. Here E empty and global contacts (2,3),(6,0). Global integer synthesis is infeasible: let u=min(w0+2,w1+1), the good minimum for 2->3; strictness requires w3+1>u and w4+2>u. The good minimum v=min(w3+3,w4+2) for 6->0 is consequently >u (the first term is >u+2). Strictness for 6->0 also requires w0+1>v and w1+2>v. This implies w0+2>v+1 and w1+1>v-1; for integers u>=v, contradicting v>u. The only eligible regions with contacts are singleton cones {2} and {6}; each separately admits weights. So regional synthesis succeeds even though no common integer potential exists.

This remains a sufficient test: on six vertices edges 01,03,12,23,25,34,45; r=5,b=2; parents (3,2,5,2,5,5); M={1,2,4,5}, the eligible cone {0,3} has incompatible exits 0->1 and 3->4, yet original normalized signatures are injective. Additional geometry (e.g. whether a lower comparator can tightly reach all contacts of an unequal cone) can further prune these shapes.

## 4. Virtual BFS roots via safe augmentation

A weighted distance envelope can also be the *height* function instead of the gate potential. Pick at least two distinct old marks S_r, weights w_s>=0, and L>diam(G). Add a new root R and internally vertex-disjoint paths from R to each s of length L+w_s, with every new vertex marked. Keep all old marks and edges. The auxiliary graph is 2-connected if G is: first add an ear joining two sources through R; each remaining attachment is another ear. The old metric is unchanged because any excursion through the new paths between different old marks has length at least 2L>diam(G). The new height of an old v is

    h_K(v)=L+min_{s in S_r}(w_s+d_G(s,v)).

Indeed every R-to-v path first enters the old graph at a source; any old-to-old shortest route may be taken in G. The augmentation satisfies the safe-target theorem, so a DRS in the auxiliary graph consisting of old marks plus new path vertices certifies the original marks.

One may work directly in the shifted heights h=h_K-L on old vertices. Every old vertex chooses a parent among its old lower neighbors, or (at a source s with h(s)=w_s) the marked attachment neighbor. Other parents on the new paths can always be chosen toward lower height. All new edges have marked endpoints, so cotree coverage and shared-hole checks depend only on old edges. A source with a new neighbor cannot be declared an exceptional pure binary sink. Check the A' geometry and strict potential synthesis using old distances, shifted heights and old sources in M minus E. An old support remains a support, and every required unsupported downward contact is an old edge; any extra supports along new paths only help. Choose the actual second gate in S_r (not exceptional). This gives a sufficient virtual-root test without explicitly constructing the paths. The implementation searches root weights and parent choices; it is not claimed polynomial over those choices.

Strict example: vertices 0..8, edges 01,03,05,12,14,28,23,45,56,67,78; original r=2,b=4; parents (1,2,2,2,1,0,7,8,2); M={0,2,4,5,6}. The exact checker enumerates every possible original marked root, every BFS parent choice and second marked gate: none passes the global synthesized-gate/parent-switch test. Choose instead S_r={0,2}, both weights zero. Shifted heights (0,1,0,1,2,1,2,2,1), parents (-1,0,-1,2,1,0,5,8,2), with -1 meaning the attachment path, satisfy A' with E empty. The only unsupported downward contact is 3->0; weights 1 on mark 0 and zero on the others certify it. For L=4 the augmented graph has 16 vertices. The exact checker constructs it, checks every old metric and all-safe-target identities, applies the auxiliary criterion and checks direct injectivity. This is a strict extension over actual-mark rerooting for this sufficient test, not a necessity statement for all possible auxiliary transformations.

## 5. Formal and computational evidence

[MarkedQuotient143.lean](../sims/MarkedQuotient143.lean), blob cf4e6ebfed4ac07e0b5de8c105b337ea313eabcc, SHA256 a500c8e033aba56f1b96528e7f96ef4df510b7c6805e1007cadb8beecccd0070, formalizes projection of walks, first old mark hit for an arbitrary safe target (including added vertices), attained minimum identity, collision transfer, distinctness, and DRS lifting. Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and separate leanchecker passed; axioms propext, Classical.choice, Quot.sound only. The weighted-potential arguments and root-attachment instantiation are not claimed kernel checked by this module.

[rounding_auxiliary143.py](../sims/rounding_auxiliary143.py), blob c1e6a3fc1677c4f280857d577b775c0cccf7874d, exact standard-library diagnostics (uses rounding_cut_agent143.py). Local seed 1436375, 6,000 ear graphs: 26,684 mark-edge quotient identity tests, 484 extra quotient certificates over original A57; 5,172 pass geometry, 4,907 virtual-gate successes, 629 beyond original gate, 54 genuine multiple-source, 49 exhaustive integer-weight comparisons; 16 additional region-adaptive successes; 16 small resolving cases with no successful real-mark rerooting, six certified by virtual-root search. All explicit witnesses and direct injectivity tests passed. Counts are finite diagnostics, not an asymptotic or universal feasibility claim.

The new freedom to modify the marked subgraph or shift both root and gate potentials is substantial, but arbitrary simultaneous endpoint rounding and original Q4 remain open. Independent mathematical review and external priority assessment pending; no solution-count change.
