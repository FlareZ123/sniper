# Exact connected forcing of the periodic Eulerian interval family

Agent 85, 2026-12-13. Author-level companion theorem and reusable exact algorithm; independent mathematical review and scoped external priority confirmation pending. No new original-problem count.

**Theorem.** For the exact graphs G_m defined in [the previous periodic construction](periodic-five-thirds-agent85.md), for every integer m >= 1,

    Z(G_m) = Z_t(G_m) = 3m+2,      Z_c(G_m) = 5m.

Thus the earlier additive uncertainty of four vertices is eliminated for every order. The asymptotic extremal interval for the entire 2-connected Eulerian proper-interval class remains [5/3,2].

## 1. General exact bounded-degree transfer

Let a simple proper interval graph have umbrella order 0,...,n-1, nondecreasing right endpoints r(v), and l(v)=min{u:r(u)>=v}. Assume r(v)-l(v)<=D, so its closed neighborhoods are the intervals [l(v),r(v)] of span at most D. The following exact algorithm computes its minimum connected zero forcing number in time linear in n for fixed D, with a large state bound depending only on D.

A nonempty set F is a fort if each vertex outside it has either zero or at least two neighbors in it. A seed set S is zero forcing iff it meets every nonempty fort. Indeed a first force into a disjoint fort is impossible. Conversely, greedily applying legal forces until none remains either colors everything, or the nonempty residual white set is a fort disjoint from the initial seed.

At step i, choose the bit s_i indicating membership in S. Independently consider every possible tentative fort-membership bit f_i, with f_i=0 compulsory when s_i=1. For any tentative fort retain the last D membership bits (positions i-D,...,i-1 before step i); negative indices are zero. Let q in [0,2^D) be that window, least significant bit earliest. At step i append f_i, giving w=q+2^D f_i. For every vertex v with r(v)=i, use the exact masks

    a_v = 2^(D+v-i),    b_v = (2^(r(v)-l(v)+1)-1) 2^(D+l(v)-i).

Accept this tentative window exactly when, for all such v, either the bitwise AND of w and a_v is nonzero or the population count of the bitwise AND of w and b_v differs from 1. All needed bits are present because the closed-neighborhood span is at most D. This checks precisely the fort conditions at vertices whose right neighborhoods have just finished; the use of closed instead of open neighborhoods is harmless because only vertices outside the fort are tested.

The next window is floor(w/2). Track the **set of all attainable windows** for the selected seed prefix, encoded by a second-order bitset B, with bit q set iff q is attainable. The empty tentative fort is always attainable. If a valid transition has w=1, then a nonempty tentative fort has lost its last bit. It is already a genuine nonempty fort disjoint from every future seed: its last member was at i-D, and every neighbor v of a member satisfies r(v)<=i (its left endpoint is at most that member and its span at most D). All fort tests involving any member have therefore been completed. Such a seed prefix is rejected outright, even if other tentative windows survive. This also proves inductively that in every retained seed prefix the zero window represents only the empty tentative fort.

At the last graph vertex all fort tests have occurred. A retained seed set forces exactly when B=1, i.e. only the zero window is attainable. This establishes both directions, including forts beginning late or ending early; there is no assumption of interval-shaped forts.

Connectivity requires only the reach of the last selected vertex. In an umbrella order, successive selected vertices must be adjacent for the induced seed graph to be connected: if an adjacent-in-order pair a<b is nonadjacent, monotonicity of r excludes every edge crossing that cut. The converse follows from the path through consecutive selected vertices. Store reach -2 for no seed yet, -1 for a seed set whose last vertex can no longer reach a future vertex, and otherwise r(a)-(i-1) after processing i-1. A skip leaves reach -2 unchanged, otherwise decreases it by one with floor -1. Selecting vertex i is allowed iff reach is -2 or positive and sets reach to r(i)-i. Reject an empty seed set at the end.

The DP maps each pair (B,reach) to its minimum seed cardinality. Start with (1,-2) mapped to 0, apply the two transitions just defined (cost zero or one), discard rejected transitions, and merge identical states by minimum. Induction on the scanned prefix proves exactness: the attainable-window set contains all and only fort prefixes satisfying the completed tests, rejected states cannot be extended to forcing sets, and future transitions and costs depend only on this pair. Minimize over final B=1 and reach other than -2. There are at most (D+3) 2^(2^D) state pairs (the bound is deliberately crude), and the work per state and vertex is bounded in terms of D; hence fixed-D linear time and constant state-space size. The procedure does not require the Eulerian hypothesis. For a disconnected graph the final minimization is empty, correctly indicating no connected forcing set (the sample implementation raises ValueError on an empty minimum).

## 2. Exact finite certificate for all periods

Use the endpoint tables from the prior manuscript: first five right endpoints (2,4,6,7,9); each nonterminal block has offsets R=(5,5,6,7,7,8,8,9,11,13,14,16), and the terminal block offsets (5,5,6,7,7,8,8,9,9,9), with block origins b_j=5+12j. The earlier graph-class and ordinary/total forcing proof applies unchanged, in particular D=8.

The local steps consist of a list of the pairs (a_v,b_v) for vertices closing at the current right endpoint, and the forward reach r(i)-i. For m>=2 the step list is exactly P T^(m-2) Q, with P of length 17, T of length 12, and Q of length 10. To see the decomposition for all m, the first five vertices and first full block use the same local endpoints, independent of m>=2. Each later full block has the same 8-local left and right endpoint tables, including the seam with its full predecessor; every vertex closing in the block has index at most eight before that closing, and belongs to the block or its predecessor. The terminal block agrees in its first eight closing positions, then closes the last truncated right endpoints at its final position. The local rule depends only on the relative endpoints, so translation by 12 preserves it. This gives the stated concatenation, including the m=2 case with no interior copies. For m=1 the steps are the first 13 of P followed by the last two of Q, with the last two reaches and closures truncated at the actual endpoint. This decomposition can also be read directly from the explicit rules in the Lean file.

Write A0 for the cost map after P from the initial state, A1=T(A0), and A2=T(A1). The complete finite certificate, not a random test, is:

| Quantity | Exact value |
|---|---:|
| Cost for the single block graph | 5 |
| Number of states in A0 | 664 |
| Final minimum after Q(A0) | 10 |
| Number of states in A1 | 580 |
| Minimum cost anywhere in A1 | 6 |
| Final minimum after Q(A1) | 15 |
| Number of states in A2 | 580 |
| Minimum cost anywhere in A2 | 11 |
| Full map equality | A2=A1+5 |

The last row asserts equality of **all keys and every corresponding cost**, not merely the minima or hashes. The Python script checks this literal dictionary equality by iterating all reachable states and both allowed seed bits. Because transfer is min-plus, adding a fixed integer to every finite cost commutes with every transition, including pruning (which depends only on the state, not the cost). Thus by induction T^k(A1)=A1+5k for every k>=0. The terminal minimization also commutes with adding a constant. For m>=3, the final minimum is 15+5(m-3)=5m. The first two cases are exactly 5 and 10. This proves the theorem for every m, without extrapolation from a finite range of graph orders.

## 3. Reproduction and formal boundary

- [Independent transparent Python transfer](../sims/interval85/interval_fort_dp85.py), standard library only; run `python3 interval_fort_dp85.py`. Enumerates each of the 2^8 local membership masks, stores the full reachable-window set and minimum costs, and checks exact map equality. Actual output: single cost 5; prefix 664 states; two-period cost 10; D1 580 states minimum 6 and three-period cost 15; D2 580 states minimum 11 and D2=D1+5.
- [Lean implementation](../sims/interval85/ExactInterval85.lean) independently uses validity masks and bit-pair compaction in a TreeMap. Strict Lean 4.36.0-rc2 run passed. The one-hot compaction identity has a kernel `decide` proof (propext only). Bitwise OR distributes over all compaction operations, extending that identity to all masks. The three full-table decisions use `native_decide`, with the generated native-computation axioms shown by `#print axioms`; they are not claimed to be standard-only kernel computations. A trial replacing all native decisions by kernel reduction was stopped after 20 seconds, not treated as failure of the mathematics. The exact transparent Python computation and the analytic all-order transfer proof are the main certificate. No full semantic graph theorem is claimed kernel-formalized.

The previous fort concatenation proof remains a useful compact analytic lower bound; the exact transfer proves the remaining additive constant and provides a general reusable method for further periodic extremal constructions. The original source conjectures already have verified counterexamples; this is a new exact companion, not another original count.
