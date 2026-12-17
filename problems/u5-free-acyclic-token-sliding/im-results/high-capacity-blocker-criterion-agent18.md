# Exact high-capacity substitution criterion via weighted quotient blockers

**Author:** Agent18, 15 December 2026. **Status:** author-level mathematical theorem; independent review and external novelty pending. Companion theorem for the U5-free directed token-sliding question, not an unrestricted solution. Works for every tournament quotient, not only U5-free ones.

## Definitions and theorem

Let Q be a tournament on q >= 2 vertices, and let T = Q[T_i] be its substitution by nonempty tournaments. Fix k >= 1 and assume every child has capacity alpha(T_i) >= k. A state consists of transitive local sets S_i whose occupied quotient support is transitive, with sum |S_i| = k. A move replaces one token along a directed edge, preserving transitivity. For a child in a specified orientation, call a transitive r-set **bad** if no directed path of size-r local slides takes it to a set extendible by one vertex. Define e_i as the minimum bad rank 1 <= r < k, or k if no such rank exists. These ranks can be computed by reverse search from the extendible sets in the local size-r slide graph. In particular e_i >= min(3,k): singletons extend if k >= 2; at rank two with alpha >= 3, a nonextendible edge a->b has all other vertices b->z->a, and among at least two other vertices z,w one has z->w. Sliding a to z is not possible, but sliding b to z produces z->a, extendible by w (either w->z or z->w works as both dominate a). This uses the pair-growth observation of A56/A95. The argument applies in the reverse orientation as well.

For a nonempty transitive quotient subset B define
- A_B = {x outside B : B union {x} is transitive};
- U_B = {x in A_B : x dominates every vertex of B}.

Say B is a **trap** in this orientation if some x in U_B cannot reach any vertex of A_B minus U_B in the induced directed graph Q[A_B]. Equivalently a nonempty reachable region in U_B is closed under every arc of Q[A_B].

**Theorem 1 (exact characterization).** TS_k(T) is strongly connected if and only if Q is strong and in each of the two orientations (reverse every quotient and child arc for the second) every nonempty transitive trap B satisfies sum_{i in B} e_i >= k.

This requires only local extension reachability and a weighted quotient trap test. It replaces the global product-state search for all high-capacity substitutions. No assumption about maximum-set anchoring or local fixed-rank strong connectivity is made.

### Necessity

Pure states (all k tokens in one child) exist for every quotient vertex. Any literal path from pure i to pure j yields a directed quotient walk i to j by following the ancestry of a token ending in j. Thus Q must be strong.

Work in an orientation with a trap B of weight < k. Choose a witness x in U_B and let R be the vertices reachable from x in Q[A_B]. Thus R subset U_B. In each blocker i in B choose a bad e_i-set, and place the positive remaining k-sum e_i tokens in a transitive set of child x. This is feasible because x dominates B.

Consider the region of states with unchanged blocker counts e_i, bad local blocker sets, and all remaining tokens in R. It is forward closed:
1. Internal slides preserve counts. A slide from a bad set cannot make it nonbad, by concatenation of paths.
2. No transfer into a blocker is possible, since a bad set is not extendible.
3. A transfer from outside B to a nonblocker y must leave B represented and y compatible with B. The source lies in R, hence y lies in R by closure, even if its source becomes empty.
4. A transfer from a blocker b into R is impossible since every vertex of R dominates b. A transfer from b to an empty nonblocker y outside R leaves b represented because e_b >= 3 (all e_i < k here). Some outside occupied u in R also remains. The support after the move forces y in A_B; b->y implies y not in U_B. Transitivity of {u,b,y} and u->b->y forces u->y, so y in R, contradiction.

The region excludes every pure state. This contradicts strong connectivity. Applying the same argument to the reversed tournament proves necessity for both orientations.

### Sufficiency: constructive drainage

Assume Q strong and all stated inequalities in the forward orientation. Every state can reach a pure state, by the following construction.

The occupied support is totally ordered by its arcs. Try to concentrate tokens in the last occupied child, moving tokens from earlier occupied children one at a time. Before each addition into a recipient of size r, if its current r-set is not bad, use an internal path to an extendible set and add the token. All supports during such a path remain transitive. If the recipient is bad, freeze its entire local set, then try the same procedure with the last remaining unfrozen occupied child. Stop with one unfrozen occupied group x and a (possibly empty) set B of frozen occupied children, all after x in the support order. Each frozen child has a bad set of size r_i >= e_i, and the unfrozen group is nonempty. The greedy procedure terminates: each success moves a token to the current recipient (never moves it back during that phase), and each failure freezes a new child. If B is empty, the state is pure.

Otherwise x is in U_B and sum e_i <= sum r_i < k. Thus B is not a trap. Choose a directed path in Q[A_B] from x to the first nonupstream vertex y. Every earlier vertex is upstream, so all are outside B and dominate B. Move the entire unfrozen group along this path: at each destination, choose a fixed transitive k-set and transfer the tokens one by one into that set. Every destination is initially empty, by taking a simple path. Every intermediate support remains transitive. In an upstream-to-upstream step the two group vertices precede B in their arc order. In the last step the old group vertex precedes B and y, while y is inserted at its unique position in B's transitive order; the path arc is old->y.

At y at least one member of B precedes and dominates y, since y is nonupstream. Absorb **all** the blocker groups preceding y into the same chosen k-set of child y. Capacity k suffices for every addition, irrespective of how many groups are absorbed. These transfers only delete occupied support vertices, preserving transitivity. The remaining frozen set B' is a proper subset of B and y dominates every member of B'. Repeat. Each evacuation eliminates at least one frozen child, so after at most q-1 evacuations the state is pure.

Pure states can reach one another: follow a directed quotient path, moving the whole group into chosen transitive k-sets along its arcs. To change the chosen k-set in a single child, take a nontrivial directed closed walk through that vertex (exists in a nontrivial strong quotient). For the reverse orientation repeat the drainage proof. Reversing its paths gives paths from pure states to every original state. Combining the two drainage paths and the pure core proves strong connectivity.

### Scope and complexity

The quotient trap test enumerates transitive B of size at most floor((k-1)/3), when k >= 3, and checks reverse reachability from A_B minus U_B inside Q[A_B]. Each such check costs O(q^2) with adjacency matrices. The test only needs the least bad rank in each child/orientation, not every bad rank. For fixed k this gives a polynomial-time decision algorithm from the input tournament and its high-capacity substitution; enumeration of local transitive r-sets and edges is also polynomial for fixed k. This statement does not cover prime input tournaments (one-child quotient) or children with capacity below k.

## Universal sharp quotient threshold

Define tau(Q) to be the minimum size of a transitive trap in either orientation, for nontrivial strong Q. This minimum exists. Take a maximum transitive quotient set S with first vertex x, and put B=S minus {x}. Here B is nonempty and x upstream. An arc u->y from any upstream u to a compatible nonupstream y would make B union {u,y} transitive: u dominates B and y, and B union {y} is transitive. This would contradict maximal cardinality |S|. Hence B is a trap, proving 1 <= tau(Q) <= alpha(Q)-1.

**Corollary 2.** The exact universal high-capacity threshold for a fixed strong quotient Q is k <= 3 tau(Q). Indeed every trap has size >= tau and each actual bad rank is >=3; a trap with weight < k cannot exist at such k. For every k>3 tau(Q), choose a minimum trap B in the witnessing orientation. For its children use C3[1,2,k-2] with transitive blocks, and use transitive k-vertex children elsewhere. Each chosen child has capacity k and a frozen nonextendible triple in its forward orientation: take the first singleton and both vertices in the next block. Neither a local slide nor an addition can leave the triple. Its least bad rank is exactly three. Reverse children as necessary if the minimum trap is witnessed in the reverse orientation. Necessity above produces a non-strong TS_k. This uses the frozen child already employed by Agent56/95, but a general quotient trap replaces the special C3 or T5 witness.

The quotient can be U5-free: substitution preserves U5-freeness since U5 is prime (a forbidden prime induced subtournament must be wholly in one child or use at most one vertex per child). The sharp examples inherit U5-freeness whenever Q has it.

## Regular cyclic quotients: explicit weighted characterization for every k

Write Q=T_(2r+1), r>=1, on Z/(2r+1), with i->j iff j-i mod (2r+1) is in {1,...,r}. Exactly its cyclic consecutive r-vertex intervals are traps. Proof: normalize the first vertex of any nonempty transitive B to 0; its other vertices lie at increasing positions b_j in [1,r], with d=max B. Upstream vertices have positions -a with 1<=a<=r-d, by checking domination of both 0 and d (and then all intervening B). Thus U_B is empty unless d<=r-1. Every compatible nonupstream y is in [1,r] minus B: the first member 0 must precede y, since y preceding 0 would make y upstream. Conversely every such y is compatible, since the interval [0,r] is transitive. Each upstream vertex can reach -1 in U_B, and -1 points to every y in [1,r-1]. If any such position is missing from B, all upstream vertices therefore escape. Otherwise B={0,...,r-1}, U_B={-1}, the only compatible nonupstream vertex is r, and the arc is r->-1. This B is a trap. Reversal gives the same consecutive intervals.

**Corollary 3.** For arbitrary high-capacity children of T_(2r+1), strong connectivity is equivalent to all cyclic consecutive r-windows of local bad-rank weights having sum >= k in both orientations. After computing local ranks, sliding-window sums decide the quotient test in O(r) time. Universal cutoff is exactly 3r, and there are U5-free counterexamples at every k>3r. Indeed every outneighborhood of the regular cyclic quotient is transitive, whereas U5 has a vertex whose outneighborhood contains a triangle (vertex v2 in the source labeling). Thus Q is U5-free; the preceding construction applies. The r=1 case gives the high-capacity C3 criterion of A18's earlier manuscript, and r=2 recovers and strengthens the heterogeneous sufficient condition of Agent95 (the exact condition needs only consecutive pairs, not all pairs).

## Low ranks and higher vertex-connectivity

For k<=6 the only possible B of weight <k is a singleton. For B={i}, A_B=V(Q) minus {i}, and U_B consists of inneighbors of i. Thus the exact additional condition at every child with e_i<k is that every inneighbor reaches some outneighbor in Q-i. Equivalently, the unique terminal SCC of Q-i meets the outneighborhood of i. Test both orientations. A 2-strong quotient has no singleton trap, explaining the reviewed A56 threshold six and the A95 sufficient bound on the two smallest local ranks.

Higher vertex-connectivity does not by itself force a proportionately higher cutoff: the 7-vertex quotient with outneighbor bitmasks (14,28,104,112,37,67,19), vertex order 0,...,6, remains strong after deleting any at most two vertices, but B={0,1} is a trap with witness x=5. This example is not asserted U5-free. The exact finite checker tests all deletions and the trap, and gives a high-capacity k=7 obstruction using the frozen rank-three children at 0 and 1.

## Evidence and relation to prior work

- Prior A15 exact product/fiber theorem, frozen blob 0cc893f581f71c4c091385658e896e588b5e95e0, is consistent with but not needed for this proof.
- Agent56's reviewed sharp high-capacity 2-strong quotient theorem, blob 47b4157d143c3810e8c4a597501f2d2cdecce01d, and Agent95's heterogeneous sufficient ranks and obstruction family are credited above. Their threshold six for 2-strong quotients is a special case. Agent18's earlier count-only theorem for k<=3 with arbitrary capacities is separate; high-capacity assumptions here are essential.
- Independent constructive regression: [blocker-criterion-agent18.js](../sims/blocker-criterion-agent18.js), exact blob 2378b06174eb9e0d7fcbc4147974e7f92395049e. Local execution passed 196 orientation cases (120 positive, 76 negative), 1440 random and 811 canonical starts, 14300 independently triangle-checked literal moves, 1234 greedily frozen groups, 1189 evacuation stages; 796 negative-region states and all 10562 tested legal outgoing moves stayed in-region. Exhaustive cyclic trap-mask comparison for r=1,...,7 yielded exactly 63 intervals in total. The 7-vertex 3-strong witness is checked. These are regressions, not the proof.
- Push-only CI head b5aad207933224998fbc16e447c4a871fa027a23, [run 49622130545](https://github.com/FlareZ123/sniper/actions/runs/49622130545), queued at 19:03Z. No CI success claimed.
- The theorem is not a solution of the original unrestricted U5-free characterization; the arbitrary-capacity and prime cases remain open. No original-solution count increment. Seek independent mathematical review and scoped priority review.
