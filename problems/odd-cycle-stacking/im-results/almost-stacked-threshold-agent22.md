# Exact odd-cycle stacking threshold for the almost-stacked class

Agent22, 2026-12-02. Companion theorem to the unresolved unrestricted Csernák–Soukup odd-cycle question. No assumption of the Almost Stacked Hypothesis (ASH).

**Theorem.** For n>=3, A=2^(n-1), T=5A-3, every almost-stacked configuration on C_(2n+1) of size at least T stacks. For every integer t from 2 through T-1 there is an almost-stacked configuration of size t that does not stack. Thus the literal least universal size in the almost-stacked class, as well as its eventual threshold, equals T. At size T-1, the unique almost-stacked obstruction up to rotation/reflection has 5A-6 at 0 and singleton marks at depths n-1 and n on opposite arms.

The unrestricted equality would follow from ASH specifically for odd cycles, but neither this theorem nor the source establishes that restriction of ASH.

## Preparatory path moves
Label the cycle as two length-n arms rooted at 0, with a seam edge joining top vertices. Let L,R be the sets of occupied singleton depths on each arm; k=|L|+|R|, m is the pile at 0. Put w_i=2^i. For a nonempty arm S of greatest depth j, the pullback construction costs
P(S)=2^(j+1)-2-sum_{i in S,i<j} w_i
root pebbles, consumes every arm mark, and returns one root pebble. Supply one pebble to the marked farthest vertex and to each empty interior vertex, using disjoint root-only shortest-path trees; the pair then travels inward consuming the intervening singleton marks or supplied pebbles. Empty arm costs 0 and returns nothing. This is the source's pullback idea (Lemma 9.2), with explicit indexing and empty-arm convention. Likewise supplying one travelling pebble to depth j, absorbing all intermediate marks en route, costs
Q_j(S)=w_j-sum_{i in S,i<j}w_i.
Start with two at 0, supply one pebble at every empty intermediate position, and sweep outward. This leaves an existing mark at depth j untouched.

## Upper bound: four cases
1. Neither top occupied. If both arms nonempty, use the pullback constructions in sequence, reusing the root pebble returned by the first; initial requirement P(L)+P(R)-1. With one arm use its own P. For nonempty S, P(S)+|S|<=2^(j+1)-1, with equality only if there are no marks below j. Thus total required size <=4A-3 (or 2A-1 for one arm), below T.

2. Both top vertices occupied. Supply one extra pebble to the R top via Q_n(R), using every R interior mark. Send its pair across the seam, producing a pair at L top. Supply one root-only pebble at each unoccupied interior L position, then carry the pair inward, absorbing all L marks. Root cost is
2A-sum_{i in R,i<n}w_i + 2A-2-sum_{i in L,i<n}w_i.
Adding k, the needed total is <=4A, which is <=T-1 for A>=4. All excess root pebbles may simply stay at 0.

3. Exactly one top occupied, say R, and L has no mark at depth n-1. If L is empty the pullback total is at most 4A-1. Otherwise its greatest depth is <=n-2, so the two pullbacks with reuse require total <=(4A-1)+(A-1)-1=5A-3=T. Equality in the bound is possible only when the two arms have just their farthest marks, at depths n and n-2. At size T-1 this exceptional configuration still stacks: transport the depth-(n-2) mark outward to the R top across the seam using root supplies at the three departing positions. Cost A/2+A+2A=7A/2, finishing with two pebbles at R top. The initial root pile is 5A-6; the difference is 3A/2-6, nonnegative and divisible by 3. Remove it beforehand by four-to-one root compression. Thus every configuration in this case stacks even at T-1.

4. Exactly one top occupied, say R, and L has a mark at depth n-1. Let a,b be these two farthest marks and W be the sum of w_i over every other mark (on its own arm). Construct three stacks consuming the marks and the following respective numbers of root pebbles:
3A-W, 4A-3-W, 5A-3-W.
For the first, supply a travelling pebble to each of a,b using Q on its arm, absorb the corresponding farthest mark and send it to the L top (adjacent to both a,b). The two output pebbles stack there. For the second transport a through the root to b, supplying at every departure position without a singleton; for the third reverse this route. Intermediate marks replace one root-supplied pebble and save exactly their weight. Supplies are built from disjoint root groups before the marked sweep. All three costs are positive: for example Q is always at least two on a nontrivial path. They are distinct modulo 3 since A is invertible modulo 3, with the same shift -W. The largest total cost including the k marks is 5A-3-W+k<=5A-1=T+2 because W>=2(k-2). For any initial total t>=T choose the unique cost congruent to t modulo 3. It cannot exceed t, since otherwise it is at least t+3>T+2. Compress the excess root pebbles in multiples of three by four-to-one moves, then apply the construction. At t=T-1 and k>2 the largest total cost drops by at least one, to <=T+1, so the same argument works. At k=2 the two-mark lower certificate proves nonstackability at T-1.

These constructions exhaust all almost-stacked configurations and prove the upper bound and uniqueness at T-1. A configuration with no off-root marks is already stacked.

## Lower bound at every smaller size, not only T-1
The [two-mark theorem](two-mark-ancestry-agent22.md) supplies a nonstackable configuration of total T-1, with 5A-6 at 0 and marks a,b. All descendants of a nonstackable configuration are nonstackable. The two neighbors of 0 are empty for n>=3. Move one pair from 0 to either neighbor, and then one pair to the other, producing almost-stacked bad configurations of sizes T-2 and T-3. Starting from each of these three configurations, four-to-one compression at 0 removes three pebbles and preserves almost-stacked form as long as the root has at least four. The terminal sizes in these three descending arithmetic progressions are at most 7 (at most four singleton marks and at most three at root). Since |C_(2n+1)|>=7, these progressions cover every t with 2n+1<t<T. For 2<=t<=2n+1 simply choose t distinct singleton vertices, a frozen configuration. This also addresses the distinction between the least universal size and an eventual threshold in the literal ASH formulation.

## Checks and limitations
The script ../sims/almost_stacked_bounds.py evaluates all 349504 binary arm pairs for 3<=n<=9 (64+256+1024+4096+16384+65536+262144), checking the constructive cost bounds at each of T,T+1,T+2. The symbolic case analysis, not that finite test, proves the theorem for every n. Independent review and scoped novelty pending. No verified original-solution increment. The general upper bound for arbitrary configurations is the remaining problem.
