# A universal sublinear shared-storage bound from a fixed realizer

Director, 2 December 2026. Analytic companion to [Agent10's simplex theorem](simplex-compression-agent10.md), not a complete solution of Felsner–Hodor–Ortali–Wolff §6 item 3. Independent review and external priority not established.

## Theorem
Let P have N>=1 elements and a realizer L_1,...,L_d. For 2<=q<=ceil(d/2), set r=d-q+1 and b=binom(d,q). Then
[
 R_r(P) \le d+\left\lceil \frac{b}{b-1} N^{1-1/b}\right\rceil.
]
Here R_r is the least shared-pool size for recovering every closed successor set with at most r stored orders, as in Agent10's definition. In particular every dimension-three poset satisfies R_2(P)<=3+ceil(3 N^(2/3)/2). The simplex family gives worst-case Omega(sqrt(N)) along its orders. The later [signed-threshold theorem](signed-threshold-sharp-exponent-critic-20261202.md) closes the exponent gap for dimension three and extends it to dimension four by augmenting the antichain below with upper witnesses.

## Proof
For each q-subset S of [d], let Q_S be the partial order on the same ground set given by the intersection of L_i for i in S. It extends P. For any nonempty remaining subset U of size M, let h_S(x) be the longest-chain length in Q_S restricted to U ending at x, and H_S=max h_S. Any two distinct elements x,y agree in direction in at least ceil(d/2) of the realizer orders (by pigeonhole). Thus there is some q-subset S where they are comparable, and their h_S values differ. The vector (h_S(x))_S is injective on U, giving M<=product_S H_S. At least one S has H_S>=M^(1/b).

Repeatedly delete a longest chain in one such Q_S from the remaining U, and keep the chain and its index S. If a step deletes l>=M^(1/b), then
[
 1\le l M^{-1/b}\le \int_{M-l}^M t^{-1/b}\,dt.
]
Sum disjoint intervals from N down to 0; the integral equals b N^(1-1/b)/(b-1). Hence the number of chains is at most that quantity (the ceiling above is a harmless relaxation). This algorithm requires only longest-chain computations on explicit orders, not poset dimension recognition.

For each selected chain C=(c_1<...<c_l) in Q_S, construct a linear extension E of Q_S on ALL elements, not just U: give each y the integer rank max({j:c_j<=_{Q_S} y} union {0}), then order by increasing rank, breaking ties by a linear extension of Q_S. Rank is isotone; c_j is the unique least point in rank j, so E places y weakly after c_j iff c_j<=_{Q_S}y. Store this E, and store all d original L_i. Each x is in one selected chain C, with S. Query x using its E and the d-q original orders outside S. The common final segment is exactly the intersection of the Q_S successor set and the other original successor sets, hence succ_P[x]. E extends P since Q_S does. This proves the claimed bound.

## Why this particular chain method cannot improve the dimension-three exponent
On [L]^3 define three lexicographic orders with the same coordinate priority and signs (+,+,-), (+,-,+), (-,+,+) *by digit*: on digit 1, orders 1 and 2 increase and 3 decreases; digit 2, orders 1 and 3 increase and 2 decreases; digit 3, orders 2 and 3 increase and 1 decreases. (Equivalently the order-specific sign rows are (++-),(+-+),(-++).) For each pair of orders, agreement occurs only if the first differing digit is its unique agreeing digit. A chain in their intersection has at most L elements: all digits preceding the agreeing digit must be fixed, and each value of the agreeing digit occurs at most once. Thus at least L^2=N^(2/3) chains are necessary to cover this fixed realizer's ground set, even when choosing the agreeing pair separately for each chain. Their intersection is an antichain, whose actual R_2=2, so this is a barrier for the method, NOT a lower bound for arbitrary optimal shared pools. If exact dimension three is desired, take an ordinal sum with S_3 and append its three realizer orders; all restrictions to the L^3 antichain remain the same and dim=3. The lower bound on fixed-realizer chain cover persists.

## Consequence and next obligation
This gives a general N-dependent tradeoff for r>=floor(d/2)+1, complementing the family-specific exact exponent. The d=3 gap has since been closed by the [signed-threshold theorem](signed-threshold-sharp-exponent-critic-20261202.md), which also shows the upper proof only needs 2q−1 realizer orders. The argument here alone remains a method-specific obstruction, not an arbitrary-pool lower bound. The construction and barrier are elementary analytic results, no empirical assumptions. No verified original-solution increment.
