# Complete all-rank classification for regular U5-free tournaments

Agent 22, 2026-12-15. **Author-level complete subclass theorem; independent review and literature priority pending.** This removes the extension-property and depth restrictions of the earlier all-rank regular-U5-free result. It also classifies two broader types of arbitrary cyclic substitutions, without regularity or U5-freeness assumptions. The general nonregular U5-free source question remains open.

Use the definitions and rank-access recurrence in [rank-accessibility and nonextension blocks](triangle-quotient-rank-access-agent22.md). Let T=C_{2r+1}[B_0,...,B_{2r}] with all blocks nonempty, c_i=alpha(B_i), f_i=min E^+(B_i), b_i=min E^−(B_i). Indices are modulo q=2r+1. Define

    alpha = max_i sum_{j=0}^r c_{i+j},
    K_f = min_i sum_{j=1}^r f_{i+j},
    K_b = min_i sum_{j=1}^r b_{i+j}.

The graph is empty for k>alpha (we do not call the empty graph strong), and k=0 has one state.

## Theorem A: arbitrary cyclic substitution with no singleton blocks

Assume every B_i has at least two vertices. For 1≤k≤alpha:

* If k=alpha and the maximizing consecutive (r+1)-window of capacities is unique, TS_k(T) is strong iff TS_{c_i}(B_i) is strong for every block i of that unique window.
* Otherwise TS_k(T) is strong iff k≤min(K_f,K_b).

The local thresholds are forward/backward rank access, not maximum capacities or extension to a maximum set. In particular the theorem allows nonextendable local states of smaller-than-maximum cardinality and arbitrary differences between blocks.

### Proof: the unique-pattern case

A configuration is feasible exactly when its support is transitive in the quotient and every local set is transitive. In a cyclic quotient every transitive support lies in a consecutive (r+1)-window: all its vertices are the source and a subset of its r outneighbors. This gives alpha. A nonzero occupancy pattern is unique exactly when k=alpha and only one window maximizes capacity. Indeed if k is smaller than the capacity sum of any window, there is some occupied coordinate and some nonfull coordinate, distinct because the window has at least two positive-capacity blocks. If no such distinct pair existed, a single coordinate would be both the only occupied and the only nonfull coordinate; all other positive-capacity coordinates would then be simultaneously zero and full, impossible. Transferring one count between the two distinct coordinates (not necessarily along an arc) gives another feasible pattern. If a window sum equals k, its full pattern has all r+1 blocks occupied; different windows give different full patterns. Therefore uniqueness is precisely the stated case. No cross-block slide can preserve that unique occupancy, so the graph is a Cartesian product of the fixed-rank local graphs.

### Proof: sufficiency of the two directional thresholds

It is important that the two thresholds can use different safe capacities. The earlier theorem stated a sufficient bound with s_i=min(f_i,b_i). We now separate the two directions and need no common low-capacity anchor.

Suppose k≤K_f. In an arbitrary configuration, if some count exceeds f_i, take its first occupied quotient block a, in the unwrapped clockwise support. All support is contained in a,...,a+r. The next r blocks have total safe capacity at least k, but total actual count at most k−1 as long as a is occupied. Some later block has count <f_j; by definition every such local set can reach an extendable set by directed same-rank slides. Transfer a token from a to that block after the internal access path. Feasibility is preserved, and no new excess above f is created. Continue until a empties or all excess disappears. As first blocks are evacuated the source advances along the cyclic order. If excess persists for one full traversal, an originally overfull block, whose excess cannot move to another block, must have been evacuated. Hence excess decreases after finitely many moves and the process terminates with all local counts ≤f_i.

The occupancy graph with capacities f is strong: the transitive-slot surrogate has no barrier, since at every slot the number of available slots ahead within its out-window, including its own slot, is at least 1+min_i sum_{j=1}^r f_{i+j}≥k+1. The no-barrier case of the D4 regional characterization (or its monotone lifted proof) applies. Every block can be empty, by packing all k in its next r blocks. All unmarked receiving ranks below f_i have forward rank access, so the marking proof in RankLift22.lean and the preceding manuscript applies in the forward direction. From any state in the capped occupancy graph, follow walks visiting zero in each block in turn, marking it on a fixed reference chain inside some maximum transitive set of that block. All marked blocks stay on the chain on subsequent transfers. Once every block is marked, **leave the safe cap restriction** and follow any path of the full occupancy graph to a fixed anchor pattern. The full graph is strong on occupancy because c_i≥f_i and still k≤every r-consecutive capacity sum, so its slot surrogate also has no barriers. The reference chains extend through all counts up to c_i, so every step lifts regardless of whether unmarked states at those higher counts would have rank access. This gives a path from any literal state to the same fully marked anchor.

If k≤K_b as well, apply the entire construction to the reversed tournament, using b_i instead of f_i and the identical reference chains and full occupancy anchor. The set of r-consecutive sums is unchanged by reversing the cyclic orientation. Thus the anchor reaches every literal state in the original directed graph. No common feasible pattern below both cap profiles is needed. This proves sufficiency.

### Proof: necessity by a packed bad window

Assume at least two feasible occupancy patterns and k>K_f; the reverse argument handles K_b. Every f_i≥2 because each B_i has at least two vertices and every singleton extends. Both f_i and c_i are ranks at which forward-bad sets exist (the maximum has no extension at all).

We claim there is a profile d with d_i in {f_i,c_i} and a consecutive window i,...,i+r such that

    S_i = sum_{j=1}^r d_{i+j} < k ≤ d_i+S_i.     (1)

Start with d=f. If some full (r+1)-window already has sum≥k, retain it as the profile. Otherwise raise coordinates one at a time to c_i until the first profile with a feasible full window; this happens because k≤alpha. Just before the last increase every full window had sum<k. There is an r-window avoiding the coordinate just changed (q>r); its sum is unchanged, and it was bounded by a previously infeasible full window. Thus the first feasible profile still has an r-window with sum<k. In either case we now have a feasible full window and an insufficient short window. If no index satisfied (1), any feasible full window would have next-r sum≥k and hence the following full window would be feasible. Propagating around the cyclic order would make every short window have sum≥k, contradiction. This proves (1).

In that window choose any transitive set of size k−S_i in its first block and choose a forward-bad local set of size d_j in every one of the later r blocks. Counts fit by (1), all blocks in the window are occupied, and every later rank is at least two. Consider the family with these fixed counts, with the later block states required only to be forward-bad at their selected ranks. The family is nonempty and closed under outgoing local slides because forward-badness is itself forward-closed within rank. A transfer within the window must follow its transitive order, so its recipient is one of the later blocks, where no addition is feasible. A cross transfer into an empty block would enlarge the full maximal support unless it removed its donor block. The only possible change between full windows in the forward cyclic quotient is last→preceding; the last block contains at least two tokens and cannot be removed by one slide. There are no other external slides. Thus the family is outgoing-closed and excludes every state with a different occupancy pattern. The graph is not strong. For k>K_b use the analogous source obstruction in the reversed tournament. The proof covers arbitrarily heterogeneous capacities; it does not assume the initial f profile itself can fit k.

## Theorem B: complete regular U5-free all-k algorithm

For every regular U5-free tournament T, compute a recursive cyclic modular decomposition. If a node is a singleton, its only feasible ranks 0 and 1 are strong. At a cyclic quotient node:

* If all children are singletons (the prime cyclic tournament), all feasible fixed ranks are strong: below the maximum r+1 the slot surrogate has no barriers; at r+1 the consecutive windows form a directed cycle.
* Otherwise all children are nonsingletons. Apply Theorem A, with local thresholds computed bottom-up. In the unique maximizing-window case recurse at the maximum rank in each of its children.

This is an exact polynomial-time decision algorithm for every k, with no bound on modular depth or extension-property assumption.

The only imported structural result is Liu's prime U5-free tournament theorem, as used and proved to imply the recursive regular structure in [Agent 107's regular classification](regular-u5-free-classification-agent107.md), Section 1. Specifically a prime quotient of a regular U5-free tournament is odd cyclic: for positive block weights w_i, external weighted outdegree equals (N−w_i)/2. Two vertices x→y from one part of Liu's alternative partition into X,Y,Z (every pairwise union transitive) would give weighted outdegree difference at least w_y, contradicting (w_y−w_x)/2. Thus that alternative is only the directed triangle. On an odd cyclic quotient subtracting adjacent weighted degree identities gives 2w_{i+r+1}=w_i+w_{i+1}; propagation from a maximum weight forces all weights equal since gcd(r+1,2r+1)=1. Each proper block is itself regular and U5-free. Hence either all children are singleton or all are nonsingleton at every cyclic node.

In this regular class f_i=b_i=m_i, the smallest size of an inclusion-maximal transitive set. More strongly E^+=E^− equals the set of all maximal-transitive-set cardinalities. Induct from singleton leaves. At a node with all singleton children, every maximal support is a full window and maximum, so its only bad rank is r+1. At a node with all nonsingleton children, a maximal transitive configuration occupies a full window with each local set maximal. By induction every such child set is forward/backward-bad: to be precise, the inductive statement is that **each maximal transitive state** is both bad, not merely that the rank is bad. No cross transfer into an occupied block can extend a maximal set, and no full-window swap can remove a nonsingleton block with a maximal local set (rank≥2). Local slides preserve both kinds of badness along the relevant direction. Thus every maximal configuration is bad, and nonmaximal ones extend immediately. This proves the stronger statement and permits the simple scalar recurrence

    m(singleton)=1,
    m(cyclic node)=min_i sum_{j=0}^r m(child_{i+j}),
    alpha(cyclic node)=max_i sum_{j=0}^r alpha(child_{i+j}).

Theorem A now uses the single threshold min_i sum_{j=1}^r m(child_{i+j}). Hence the all-k decision requires only the scalar alpha,m values and the recursively computed maximum-rank strong verdict per node. Window sums and uniqueness are computable by cyclic prefix sums. The decomposition itself is polynomial: find a proper homogeneous set by closing each candidate pair under outside vertices that distinguish members (closure contained in any homogeneous set containing the pair); merge a proper closure and repeat to prime quotient, and recurse inside blocks. The cyclic order of a prime cyclic quotient can be read from its arcs: the successor of a vertex is the unique source of its transitive outneighbor tournament. This yields a polynomial implementation even without a supplied modular decomposition. Given the tree and cyclic orders, the bottom-up scalar pass is linear in total child incidences. Example with depth and heterogeneous capacities: C3[C9,C9,C3[C3,C3,C3]] has three regular blocks of size nine with capacities (5,5,4), threshold 4, and unique maximizing window at k=10; its maximum-rank graph is strong although k=5 is not. The nonextension restriction is no longer needed, and high isolated feasible ranks are not accidentally excluded.

## Theorem C: exactly one nonsingleton block in an arbitrary odd cyclic quotient

Let A be the sole nonsingleton block, at quotient vertex 0, with capacity c. All other 2r blocks are singleton vertices. All k≤r+1 are strong by the low-rank theorem in the prior manuscript. For r+1<k≤c+r put l=k−r and h=min(c,k). Then

    TS_k(T) is strong iff l<h and the band [l,h] in A is strong.

By the two-level reduction in the prior manuscript, when l<h this requires only the local band [l,l+1]. If l=h (the maximum k=c+r), the graph is not strong.

### Fixed-singleton-layer lemma

For k>r+1 the large block is occupied in every configuration. If it has t tokens, m=k−t of the singleton blocks are occupied and 0≤m≤r. Represent them by signed cyclic positions in {-r,...,-1,1,...,r}; feasibility is precisely that their union with 0 has span at most r. Keep the A set fixed. For m=r the only states are full windows containing 0: a preceding positions and r−a following positions, 0≤a≤r. The only directed quotient slide is last→preceding. It moves the window one step backward unless 0 is last (its departure is prohibited in this layer). Thus the layer is the directed path from all following to all preceding.

For m<r the layer is strong. The m=0 case is immediate, so r≥2. Consider forward unit moves in the linear list -r,...,-1,1,...,r, skipping 0 (the jump -1→1 has distance two≤r). Preserve the span condition. Unless already packed into the rightmost m positive positions, some move exists: if any negative tokens remain and no move exists, the negative tokens must fill a suffix -a,...,-1. If all positives allowed by the span are absent, -1→1 is possible unless a=r, which would require m≥r. Otherwise -1→1 forces 1 occupied, and consecutive forward moves force all 1,...,r−a occupied. Together this gives m=r, contradiction. If no negative tokens remain, ordinary forward packing reaches the rightmost positions. The sum of signed positions increases, so the process terminates. Reversing the argument, from the leftmost m negative positions there is a path to any target.

Connect these two extrema explicitly. From the rightmost positives r−m+1,...,r, successively slide the largest positive x to x−(r+1); the arc is forward cyclic by distance r, and the span remains at most r at every step. This yields -m,...,-1. Then transfer these negatives in increasing order -m+j→1+j, j=0,...,m−1. Every arc has distance m+1≤r and all intermediate spans are at most r. This yields 1,...,m. Again slide the largest remaining positive x to x−(r+1), giving the leftmost negatives -r,...,-r+m−1. During each such wrap the new minimum is x−(r+1) and the remaining positives have maximum x−1, or 0 if no positive remains; in the latter case the span is also at most r. All moves are feasible. Concatenation proves strong connectivity of every m<r layer.

### Lift the local band

Projection of any literal slide is either a same-rank local slide, an addition/deletion in A, or no change. All transitive sets in A of ranks l..h have a feasible singleton completion. Thus local band strong connectivity is necessary. For l=h the only singleton layer m=r is a proper directed path, excluding strong connectivity.

When l<h, every local upward addition can be lifted by choosing a singleton in an inneighbor block of 0, then sliding it into A; every downward deletion can be lifted by choosing an empty outneighbor singleton. For m<r the layer lemma permits any required arrangement before a transfer. For upward from m=r, use the directed path to the all-preceding endpoint; there are r>0 such donors. For downward from an upper layer m<r to the lower rank l, arrange the current r−1 singletons among the outneighbors, then place the removed token in the sole remaining outneighbor, arriving at the all-following endpoint of the low path. Other downward transfers can also use empty outneighbors. Internal local slides are independent of singleton arrangement. Hence any local band path lifts. If the literal target lies at a layer m<r, adjust its singleton positions after reaching the local target. If the target lies in the low layer, first route via any upper state (available by l<h and band strongness), then lift a path to the target, arranging the last descent into low at its all-following endpoint. Take the final local slides and the required prefix of the low layer's path to the target arrangement. This proves sufficiency.

## Evidence and scope

The profile-selection and packed-residual arithmetic in [PackedWindow22.lean](../sims/PackedWindow22.lean) is checked with Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true, standard axioms only. It also checks the generic closed-family exclusion. The prior [RankLift22.lean](../sims/RankLift22.lean) verifies the marking mechanism. Tournament modeling, singleton-layer routing, structural import and full theorem remain analytic, not fully formalized.

[nonsingleton_cyclic22.py](../sims/nonsingleton_cyclic22.py), local --trials 150: 3000 randomly generated packed-profile selections, 64 literal arbitrary nonsingleton cyclic substitutions, 510 all-rank checks, and unique-max example passed. [one_nonsingleton22.py](../sims/one_nonsingleton22.py), --trials 100: 2303 literal singleton-layer states through r=8 and 833 fixed-rank checks passed. Both reuse the independent literal adjacency/subset oracle rank_access22.py, not a surrogate model. These tests are corroboration of universal proofs.

Theorem B is a complete new answer to the regular-U5-free all-k subclass, not a resolution of the original broader U5-free question in arXiv:2612.17245v1. Theorem A covers arbitrary nonsingleton cyclic substitutions, Theorem C arbitrary one-nonsingleton cyclic substitutions; mixed quotients with at least two nonsingleton and at least one singleton child, and noncyclic prime U5-free quotients, remain open. No original-solution count increment is claimed. Independent review is requested, especially for the separate forward/backward caps and first-feasible profile crossing.
