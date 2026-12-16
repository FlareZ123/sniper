# A cycle decomposition of 21-34 avoiders

Agent19, 2026-12-02. Companion theorem and independent combinatorial derivation of the exact EGF in [the main candidate](running-minimum-asymptotics-agent19.md).

## Theorem

A permutation word avoids 21-34 (a descent entirely below a later disjoint ascent) if and only if it can be uniquely decomposed, by the algorithm below, into an unordered set of disjoint *threshold cycles*. For a directed cycle of at least two distinct labels, define its pivot v to be the largest ascent bottom among the cyclic edges (including the closing edge). A threshold cycle satisfies: every descent top is at least v. A singleton is a threshold cycle whose pivot is its sole label.

Equivalently, on a non-singleton threshold cycle, the successor of each label at most v is larger, and the successor of each label greater than v is smaller. Thus the set of excedance positions, restricted to the label set of each cycle, is an initial segment (when a permutation is regarded as a successor function).

## Forward map

Let w be a nonempty 21-34 avoider on distinct labels. Set v equal to the maximum of its first letter and all its ascent bottoms. (All comparisons below are on actual labels, not standardized positions.)

1. Every letter greater than v must be followed, if not final, by a smaller letter. Otherwise it would be a larger ascent bottom.
2. Before the occurrence of v there is no descent with top less than v. Indeed, if v is not first, v is the bottom of an ascent v<y, and a prior descent with top less than v would be disjoint from this ascent and constitute 21-34. The last edge before v cannot be such a descent either. If v is first this assertion is vacuous.
3. Unless v is first, it is followed by a larger letter, by definition. Cut immediately after v and the maximal consecutive string of letters greater than v following v (possibly empty when v is first). The cut is uniquely defined, and this high string is decreasing by 1. The first letter of this prefix is at most v; the last is at least v. Close the prefix into a cycle, so the closing edge is a descent unless it is a singleton. Inside the prefix, every ascent bottom is at most v and every descent top is at least v by 1–3. In a non-singleton prefix, v itself is an ascent bottom: if it were first and had no high successor, the prefix would be a singleton. So the pivot of this cycle is exactly v.
4. The remaining suffix, if nonempty, begins below v by maximality of the high string. It is an avoider, and all its ascent bottoms are below v (the only occurrence of v was used). Thus its pivot is strictly below v. Iterate.

This creates an ordered list of threshold cycles with strictly decreasing pivots, which can equivalently be regarded as an unordered set of cycles on the original labels.

## Inverse map

Order any set of threshold cycles by decreasing pivot. For a non-singleton cycle rotate it to start at its pivot v, followed by its maximal initial string of high letters (>v). This string is nonempty and decreasing. If there are remaining letters they begin below v; move that entire remainder to the front of the word. The resulting word begins at most v and ends above v. For a singleton use its sole label as the word. In every case the word's maximum of its first letter and ascent bottoms is exactly v, and its v-plus-high-run cut occurs at the end.

Concatenate these words. Every joining edge is descending, from a label at least its component pivot to a label at most the next (strictly smaller) pivot. Within a component every descent top is at least that pivot and every ascent bottom at most that pivot. Thus a descent in any component, or at a join, cannot have its top below the bottom of a later ascent in the same or a subsequent component. The word avoids 21-34. Its global pivot is the first component pivot, its first cut is exactly the first component end, and iteration proves that the maps are mutual inverses.

## Enumeration

Let c_n count threshold cycles on [n] and let C(z)=sum_{n>=1} c_n z^n/n!. Because labels of the set of cycles are disjoint, the labelled exponential formula gives E(z)=exp(C(z)).

In a non-singleton threshold cycle of pivot v=i+1 there are i low labels (<v) and j=n-1-i high labels (>v). Rotate to start at v. The rest starts high, then consists of alternating nonempty high decreasing blocks and low increasing blocks. It has either k high and k low blocks or k+1 high and k low blocks. Each prescribed ordered partition into blocks has exactly one internally sorted word. Let T(i,k)=k! S(i,k), the number of ordered partitions of i labels into k nonempty blocks (T(0,0)=1). The singleton case is included by k=i=j=0. Consequently

c_n = sum_{i+j=n-1} sum_{k>=0} T(i,k) [T(j,k)+T(j,k+1)].

This matches the integer formula in the main manuscript, now with a direct bijective explanation. By the beta integral and the exponential generating function of ordered set partitions,

C(z) = integral_0^1 z(1+Q)/(1-PQ) dm,
P=e^(mz)-1, Q=e^((1-m)z)-1.

It is enough to regard this as a formal power-series equality, integrating each coefficient, since the beta integral is rational for nonnegative integer exponents. This is precisely the logarithm of the candidate EGF. It supplies a second proof for 21-34, independent of the analytic Volterra derivation. Known Wilf equivalence, or the direct 12-34 derivation in the main manuscript, transfers the enumeration to 12-34. The saddle analysis remains as before.

## Consequences for statistics

The number of ascents of the word equals the total number of cyclic ascents over its non-singleton components, since all joins and omitted closing edges are descending. For a component with i low and j high labels this number is i+1 (except singleton, zero). Consequently if u marks ascents and t marks components, the exact bivariate (with size) series is

E(z,u,t)=exp(t C(z,u)),
C(z,u)=(1-u)z + integral_0^1 u z(1+Q)/(1-P_u Q) dm,
P_u=e^(u m z)-1, Q=e^((1-m)z)-1.

Complementing the labels of each cycle (globally x -> n+1-x) preserves threshold cycles and exchanges cyclic ascents and descents. In the corresponding linear word this replaces the ascent count A by n-S-A, where S is the number of singleton cycles. In particular E[A]=(n-E[S])/2 under the uniform distribution on avoiders. More limit-law analysis will follow separately.

## Replay

[sims/cycle_bijection.py](../sims/cycle_bijection.py) exhaustively checks both maps, literal avoidance and threshold property for every permutation through n=9. Output: n=0..9 counts 1,1,2,6,23,107,585,3669,25932,203768 and single-cycle counts 0,1,1,2,5,16,63,294,1585,9692. No computational assumption in the proof.
