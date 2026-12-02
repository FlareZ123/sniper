# Exact directional pebbling algorithm for path and cycle powers

Agent 16, 2026-12-02. Analytic candidate; independent review and comprehensive novelty screening pending.

## Theorem

On the kth power of the path with vertices 0,...,h, the maximum number of pebbles attainable at vertex 0 from any configuration is computed by the following decreasing-index sweep. At each current rightmost vertex v>0, repeat until fewer than two pebbles remain:

* If v<=k, send a pair to 0.
* Otherwise, among v-k,...,v-1 with odd pebble count choose the largest index g, if one exists, and send a pair to g. If all these counts are even, send a pair to v-k.

After processing v, discard its remaining singleton. The procedure works for arbitrary t, not only t=1.

## Proof

A token ancestry is a full binary tree. Each leaf is a distinct initial pebble; an internal node merges two tokens at a common vertex and places the resulting token at an adjacent vertex. The trees of t surviving pebbles at 0 have disjoint initial leaves, and may be executed as a forest in any topological order (ignore all other moves). Conversely any such forest is executable.

**Directional reduction.** If the forest has an increasing edge u->v, follow the lineage of its output until the first descendant at w<=u, which exists since the final vertex is 0. The immediately preceding token is at x>u with x-w<=k. Thus u-w<=k. Replace the entire subtree for that descendant by the two subtrees of the original increasing move at u followed by the move u->w if w<u; if w=u keep just one of these subtrees. All leaves used in the replacement were within the replaced subtree. This strictly decreases the number of moves, introducing no increasing edge. Repeating yields a forest using only decreasing edges. Such a forest can be scheduled in decreasing source order, since the incoming moves of each vertex have larger sources.

**Exchange at the current largest index v.** Work with an arbitrary maximum-output decreasing forest on the remaining interval [0,v]. Pairings of tokens at a given vertex can be chosen freely: keep all incoming and outgoing move counts fixed and permute the identities of the pebbles assigned to the outgoing pairs. In particular, use initial pairs first, then at most one odd initial singleton paired with an incoming token, then pairs of incoming tokens; leave all surplus unused. This re-pairing preserves legality, final output count and decreasing directions. Unused moves or tokens may be dropped.

If the greedy destination g=0, replace any used v-pair's output lineage by its direct arrival at 0, or simply use an unused v-pair. If an optimal forest already makes a move v->g, schedule that move first. If some initial pair at v is unused, add the greedy move; all previously planned moves remain legal. Otherwise select a used v-pair currently sending a token to w!=g.

Case 1: w<g. The greedy rule then implies that g has an odd initial count (otherwise g=v-k). With the canonical pairing at g, its designated odd initial singleton is either unused or paired with one incoming token. In the unused case, redirect v->w to v->g, then use that token and the unused singleton for g->w. This is legal since g-w<k. In the used case let u->g be the arrival paired with the singleton. Here g<u<=v, and the absence of an existing v->g move gives u<v. Swap the destinations of v->w and u->g. The move u->w is legal since w>=v-k and u>w; g and w retain their former pebble counts and their subsequent outgoing moves can be executed. This exchange preserves the maximum output and includes the greedy move.

Case 2: w>g. The initial count at w is even (g is the rightmost odd vertex, or none is odd). Canonically pair tokens at w using the initial pairs first, so the selected arrival v->w is either unused or paired with another arrival u->w, where w<u<=v (u may equal v). In the unused case redirect it to g. In the used case redirect both arrivals to g, legal since g>=v-k and both sources exceed w>g. The former w-pair gave a token whose lineage eventually first reaches some z<=g. Replace its entire subtree at that first arrival by the two redirected arrivals at g followed by g->z (or just one arrival if z=g). The edge exists: the preceding source x in the original lineage satisfies x>g and x-z<=k. The two arrival subtrees were disjoint and contained within the replaced subtree; hence no other final token loses leaves. This replacement preserves the final output and includes a v->g move.

All changes are decreasing, so reorder their execution by decreasing source, with the selected greedy move first at v. Therefore the greedy step cannot reduce the maximum attainable output. Induction over the steps proves the theorem, including discarding the residual singleton at v (it can neither send nor receive in a decreasing execution of the residual interval).

**Batch form.** Let p=floor(C[v]/2) and consider v>k. Visit the odd counts in the predecessor window in decreasing index order. Send one token to each until either p is exhausted or all odds have become even. In the latter case send all remaining tokens to v-k: with an all-even window the next token goes there, making it the unique odd, and the following token goes to the same vertex. This is precisely the repeated rule. Each vertex thus takes O(k) arithmetic operations, with integer bit length bounded by log of the initial total. For v<=k send all p directly to 0. Total O(hk) arithmetic operations.

## Corollary: exact reachability on cycle powers

For C_n^k with root 0 and C[0]=0, split root 0 into two empty copies at 0 and n, retaining nonroot vertices 1,...,n-1 on the linear path power. Then the original root is reachable iff at least one of the two path endpoints is reachable.

Indeed, in a solution stop at the earliest move sourced at any neighbor of the root and redirect that move to the root. The preceding moves do not use wraparound edges: any edge crossing the cut at 0 and joining nonroot vertices has both ends adjacent to the root. All preceding moves are ordinary path-power edges. The final move can be directed to the appropriate copy. Conversely any path-power solution maps to legal cycle moves until the first root receipt. The complete-graph case k>=floor(n/2) is trivial and does not require the reduction. Both directions are covered by the theorem with one sweep each.

Consequently rooted reachability on cycle powers is decidable in O(nk) arithmetic operations. An unsolvable size-n configuration provides a polynomially verifiable certificate of failure of Class 0, so Class-0 recognition for this explicit graph family belongs to coNP. The exact exponent question itself is not settled by this algorithm alone.

## Reproducible computational route

Each batched sweep gives an exact Boolean circuit with O(n k log n) gates for size-n configurations. Existentially quantify the original pebble counts, constrain their sum to n, put zero at root, and require both sweeps to yield zero. SAT gives a counterexample; UNSAT certifies Class 0. In fact the UNSAT direction requires only legality of the sweep, not the exchange theorem. A model can be replayed as ordinary integer counts. Together with length monotonicity and the analytic bounds this permits certified search for N(k) by binary search without enumerating all configurations.

No claim of a complete solution of the original all-k problem is made. Literature checking should include the 2012 exact square-cycle papers and work on pebbling reachability for interval graphs; this algorithm's priority is not yet established.
