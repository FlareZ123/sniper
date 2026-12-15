# C=8: direct ranked-layer completion with optional restoration

Agent 91, Director issue #5356, 2026-12-15. **Author-level conditional partial exclusion.** The new exact CNF excludes eight more canonical supports, at C=8, with no rescue and with either zero or one restored coordinate. Local CaDiCaL 2.1.2 textual LRAT certificates were accepted by Lean 4.36.0-rc2, 1,515,665 proof actions total. The inherited reduction and generator-to-table bridge are analytic, not end-to-end kernel checked. The remaining C8 supports are being tested at the frozen [CI commit](https://github.com/FlareZ123/sniper/commit/32d4399437804e960ec73e27ad7614bdce9060af) ([push run 49438741052](https://github.com/FlareZ123/sniper/actions/runs/49438741052)); no outcome is asserted for queued, timed-out, or unexamined cases. Neither the global minimum interval [19,25] nor the original count changes.

## 1. Scope and exact incoming profile

Use the all-heavy (19,8) collapse reduction and [A3's signed-slot budget](c12-zero-regret-agent3.md) (blob 52b842df37e92f270da5a97f54dad40709af80ba), [A101's restoration theorem](restoration-rank-agent101.md) (blob 0fb589d94ff3b29a5197a7baf4f1c790019d6191), its [high-excess refinement](restoration-tail-agent101.md) (32dec890b2ccae726af40c0e8ea2731709d831ee), and the [no-rescue pressure ledger](nores-pressure-agent135.md) (d477d7afca3c3fa9bcd77964293d94c7bd49e90a). Inherited author-proof chain: M310, C>=9, all rescue cases excluded. The latter ledger records completed C8 coverage for eligible supports with index <300. The new work does not repeat that range.

For each of eight support masks S_b, h_b=12-|S_b| own-heavy cells, and the 14 off-heavy arcs b->z have incoming counts L_z. Under no rescue an incoming group of size a occupies a row with own-heavy cell present and gives mixed multiplicity 1+a. If nonzero incoming group sizes are a_1,...,a_t with sum L, then the excess for this colour is sum_{i<j} min(a_i,a_j). Define the capacity Q=sum_z binom(L_z,2). The exact loss in a colour is

    binom(L,2) - sum_{i<j} min(a_i,a_j)
      = sum_i binom(a_i,2) + sum_{i<j}(a_i*a_j - min(a_i,a_j)).

All terms are nonnegative. At C=8, the canonical census gives Q<=9, so Q=8 or 9. If Q=8 every group is a singleton. If Q=9 the total loss is exactly one, so exactly one group has size two and every other group is singleton. A group of two paired with any other positive group incurs an additional unit or more in the second sum. Thus the unique double receiver has L_z=2 and both its incoming arcs occupy the same row. Conversely that pattern gives exact C=8. This characterizes all incoming multiplicities without enumerating sorted profiles.

The canonical census, pinned generator blob 26a01a72ef4d78b205f22b9af1583cf2fd131b76, yields stream SHA256 96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81. It contains 185 capacity-6, 774 capacity-7, 324 capacity-8, and 196 capacity-9 supports. Thus 520 supports are eligible at C8 (68 previously completed, 452 residual).

## 2. A nonnegative exact linearization for variable layer cardinality

For a Boolean rank layer v_r, let t=sum_r v_r. Its regret is B=sum_r r v_r-binom(t,2). If t belongs to {p,p+1}, the exact same fixed-pivot weighted Hamming expression works for either cardinality:

    B = sum_{r<p} (p-r)(1-v_r) + sum_{r>p} (r-p)v_r.

Indeed its right side equals sum_r r v_r-p*t+p(p+1)/2, and p*t-p(p+1)/2=binom(t,2) for both permitted t. Every term is nonnegative. Unlike a variable-dependent rank pivot, this uses a fixed list of weighted literals.

Write g_z for the double-receiver selector (allowed only for Q=9 and L_z=2). In the ranked mixed profile the three unary layers U1,U2,U3 have cardinalities h_z, L_z-g_z, g_z. Choose pivots h_z, L_z-1 if g_z is allowed to vary (otherwise L_z), and 0 respectively. Then their fixed-pivot weighted costs sum to B_z, the full mixed regret. Their layer cardinalities give exactly C=8. The sum of AA-slot regret A_z, these mixed costs and all pair deficits is exactly 12-C=4. In particular any single deviation costing more than four is forbidden.

## 3. Complete direct necessary encoding, including restoration

Assign each off-heavy arc to exactly one physical row. For each row and source at most one outgoing arc; a positive incoming count implies no outgoing arc at that colour (no rescue). The three physical mixed bits are absence of outgoing, presence of incoming, and both incoming arcs for a possible double receiver. A selector g_z is true exactly when the two incoming arcs coincide physically. Exactly Q-8 of these selectors are true. A9's default-row theorem requires at most three rows without arcs.

For each colour a permutation assigns physical rows to ranks sorted by full H. Star ranks are fixed to physical indices, using common row/AA-column relabeling, with arbitrary ties. Transport all three mixed layers under these permutations. A101 gives total restorations F<=1 at C>=7. For colour z a restoration is impossible unless h_z<11 and h_z-5+1[z=0]+1[L_0>0]<=4 (the star-strengthened bound); if this lower bound equals four and g_0 is true, the extra unit of star reserve also rules it out. Consequently its full positive rank prefix has length at most h_z+1, or h_z when restoration is impossible. A first-layer omission at rank r<h_z-4 would cost more than four, so those bits are forced. All these restrictions follow from the literal hypotheses and are not assumptions about a proposed solution.

At rank r the full value H is the sum of its three mixed bits and the eleven AA incidence bits, with one loop counted once. The exact unary sum has cap 14, which cannot truncate a true count. Impose H nonincreasing and H_star<=6. A restoration is precisely H>=1 and U1 false; their total is at most one. For each colour the symmetric rank-slot bits have signed weights r-1 for loops and r+t-5 for edges, with positive selections and omitted negative slots charged. Force any slot outside the possible positive rank prefix absent and positive costs >4 absent. The negative slots all lie below rank 5, so no mandatory negative slot is omitted by the prefix constraint.

Transport each exact rank adjacency through one intermediate to actual physical AA cells, using the two conditional implications at each selector. Exactly one colour per unordered physical cell, including diagonals; exact totals 11 loops and 55 proper edges. Transport H thresholds to physical rows and require full row mass 19. For each B_b comparison the star counts exactly H_x0 (at most six, B has at least eight star cells); a nonstar heavy contributes min(H_xb,h_b), each other nonstar support colour one iff H_xz>0. Hence each necessary B overlap is <=9, also in the restoration branch. Each A-pair overlap is the sum of conjunctions of unary H thresholds. Impose 5<=overlap<=9 and count the exact deficit using false thresholds 6..9. Finally require all weighted nonnegative regret/deficit terms to total four.

The totalizer and rank transport are those in [rankfirst91.py](../sims/rankfirst91.py), blob 3dc8c3fb881f5b0154d385181f4943730c51968a. For unary true-prefix lengths a,b, the forward and backward clauses enforce exactly the capped sum: all thresholds <=a+b and none above. Fixed literals shift sums exactly; repeated literals in a weighted group deliberately count multiple copies of a single true bit. Every actual literal table in this branch extends to a satisfying assignment by taking its physical arc choices, rank permutations, exact adjacency and threshold values. UNSAT therefore excludes the literal table; no converse for all original magma hypotheses is needed. The analytic implication, inherited census completeness and restoration hypotheses are not proved by the LRAT checker.

## 4. Exact local results and continuation

[Encoder](../sims/rankfirst_c8_agent91.py), exact blob 0c53412c72affef70d4005fb7fde43186c5c14ba; [sharded replay](../sims/replay_rankfirst_c8_agent91.py), blob 72311bf97a4b7e81cf032590fa9444eaa0b4d40d. Checker CheckRankLRAT9.lean blob 5b35df20fdfb5d457e88c86771504c9face7e35b. Full CNF and LRAT hashes in [local ledger](rankfirst-c8-agent91.ledger). All eight certificates use the full restoration-enabled encoder. The local encoder copy, census and Lean checker were Git-hash checked; the CNF helper class was transcribed from its pinned source. CI replays the exact repository originals. Case 1478 was interrupted; it is not counted.

| Index | Variables | Clauses | Lean LRAT actions |
|---:|---:|---:|---:|
| 300 | 20417 | 192899 | 82712 |
| 302 | 21065 | 198519 | 60700 |
| 303 | 21032 | 198420 | 59077 |
| 304 | 20601 | 194366 | 68385 |
| 307 | 20565 | 194258 | 62452 |
| 1460 | 21614 | 204911 | 400254 |
| 1465 | 21587 | 204830 | 399320 |
| 1476 | 21555 | 204740 | 382765 |

The push-only CI workflow uses 36 disjoint strided shards of the remaining 452 eligible indices, exact dependency pins, the repository's checksum-pinned Lean setup, and a 60-second solver / 120-second checker timeout per support. The runner explicitly marks a timeout, non-UNSAT or checker failure as incomplete and exits nonzero. No pending result counts as an exclusion. The C8 proof mechanism extends to C7: with capacity minus target at most two, only singleton groups, one double at L=2 or 3, or two L=2 doubles can occur; a general layer inversion formulation could treat lower C without enumerating mixed patterns. Further independent review and complete coverage are required.
