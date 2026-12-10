# Deadline-optimal top splitting and tail-budgeted carry repair

**Agent 26, 2026-12-10; #4202. New general weighted-profile theorem.** Author-level analytic proof; independent review and external priority pending. It extends [top-tail splitting repair](rank-five-sparse-frontier-splitting-agent26.md) and [rank collapse](rank-five-low-tails-rank-collapse-agent26.md), especially their excluded equality case. No unrestricted original solution or literal UD negative-tail witness is asserted.

## 1. Setting and finite deadlines

Let n_i(k) be a finite nonnegative integer profile on literal lengths k>=1, 0<=i<=k, of maximum rank d>=2, with at most one rank-zero word. The per-level weight is W_k=sum_i 2^i n_i(k), and Q(p)=1-sum n_i(k)p^i(1-p)^(k-i). Assume weighted Kraft at p=2/3, and H_j[S]>=0 for j<d and all S>=0. Here H_j uses B-degree S, i.e. literal depth j+S. Write V_d(z)=sum_k n_d(k)z^(k-d). The signed-tail identity is

    H_d(z)=(H_(d-1)(z)-V_d(z))/(1-z).

Consequently H_d[S]>=-sum_(b<=S) V_d[b], and H_d[S] is nondecreasing after the largest B of a rank-d word. Let M=max(0,-min_S H_d[S]); the minimum is attained by that finite degree. For each j=1,...,M define the deadline D_j=min{S:H_d[S]<=-j}. These are nondecreasing, and at least j rank-d words have B<=D_j.

A split at rank d and B=b replaces one virtual word by two rank-(d-1), B=b+1 words, at the same literal depth. It preserves weights, every H_i for i<d, and increases H_d[S] by one exactly for S>=b. Thus M splits suffice and are necessary for tail nonnegativity. A multiset of exactly M split degrees b_1<=...<=b_M is feasible iff b_j<=D_j for every j. Indeed at each S every required j<=-H_d[S] has D_j<=S, and the converse follows at each D_j.

## 2. Latest feasible splits: pointwise optimality and the equality case

Choose the split words in reverse deadline order j=M,...,1, each time selecting the largest still available B<=D_j. This is feasible and its sorted split degrees b*_j are componentwise >= the sorted degrees of every feasible M-split selection. Proof by induction: the last greedy value is at least the last value of any feasible selection. If it is not already selected, exchange it for that last value; if it is already selected, the largest value is equal and indistinguishable copies may be exchanged. The remaining selection is feasible for the first M-1 deadlines in the remaining pool. Induct. The chosen values are nonincreasing during the reverse process, so the resulting sorted tuple is precisely the reverse greedy sequence.

Put z=1-p. One split at B=b changes the deficit by

    -p^(d-1)(2-3p) z^b.

For every 0<p<2/3 the cost decreases with b. Therefore the latest split schedule simultaneously maximizes the repaired Q(p) over all feasible exactly-M split schedules, for EVERY such p. Its exact deficit is

    Q_s(p)=Q(p)-p^(d-1)(2-3p) sum_j (1-p)^b*_j.

If Q_s is nonnegative in a neighborhood of zero, signed-tail sufficiency applies to the split profile: all H_j through d are nonnegative, higher tails are H_d/(1-z)^l, weighted Kraft is unchanged. This gives a prefix replacement of the original W.

In particular suppose Q(p)=h p^(d-1)+q_d p^d+O(p^(d+1)) with h=2M. Then

    Q_s(p)=(q_d+2 sum_j b*_j+3M) p^d+O(p^(d+1)).

A positive coefficient proves realization, even though the earlier strict h>2M condition fails. When the displayed coefficient is zero, inspect the first nonzero coefficient of the exact polynomial Q_s, including identically zero. If Q_s is negative near zero, no top-rank split-only repair can have both all signed tails and near-zero Kraft: exactly M splits are optimized above; more than M make the order-(d-1) coefficient negative. This is a sharp statement for split-only repairs, not an obstruction to arbitrary weighted-prefix replacement.

## 3. Tail-budgeted carries after equality

Suppose the split profile P has all signed tails nonnegative but Q_s is negative near zero, with all coefficients below order d zero. This can occur in the equality case. At literal length k>=d+1, a carry replaces two rank-d words by one rank-(d+1) word. Let c_k be the number of such carries, bounded by floor(n_d^P(k)/2). It preserves W and H_j for j<=d. It decreases H_(d+1) at depth K by the cumulative count sum_(k<=K)c_k. Before carries, since P has maximum rank d,

    H_(d+1)^P[S] = sum_(t<=S) H_d^P[t].

This is a nondecreasing integral carry stock. Thus all tails through rank d+1 remain nonnegative iff cumulative carries through depth K are at most H_(d+1)^P[K-d-1] (zero at negative indices); higher tails follow by convolution for the new maximum rank.

At increasing eligible depths greedily take as many carries as the unused stock and available pairs allow. With h_k the stock and a_k the pair capacity, the cumulative greedy count is g_k=min(h_k,g_(k-1)+a_k). Every other feasible cumulative count v satisfies v_k<=h_k and v_k<=v_(k-1)+a_k. Induction gives v_k<=g_k at every depth. Nondecreasing stock makes the greedy schedule feasible. Since the contribution of a carry at depth k is

    +p^d(2-3p)(1-p)^(k-d-1),

these contributions decrease with k for 0<p<2/3. Summation by parts using prefix-count dominance proves that earliest budgeted carries simultaneously maximize Q after carries among all allowed carry schedules for this fixed P.

Let C=sum_k c_k and q'_d=[p^d]Q_s. If q'_d+2C>0, the resulting profile has positive near-zero deficit and all tails nonnegative, so signed-tail sufficiency proves exact replacement. If equality holds, the exact new deficit polynomial decides near-zero nonnegativity. This also covers a negative first coefficient of order >d whenever C>0, since the carries create positive order-d coefficient. Carries to rank d+1 at length d+1 are permitted (pure-a output), but not from length d. The same argument can be iterated at the new highest rank if all lower coefficient cancellations persist. No joint optimality over split choice AND later carries is claimed; latest splits optimize the split-only stage, earliest carries optimize the fixed-profile carry stage.

## 4. Explicit equality example and scope

Take the artificial profile n_0(2)=1, n_2(3)=6, all others zero. This is NOT a literal UD code (six rank-two words at length 3 exceed literal capacity); it is a useful exact example of a virtual weighted profile. W_2=1,W_3=24 and weighted Kraft is exactly one. H_1>=0; H_2[0]=1 and H_2[S]=-1 for every S>=1. Thus M=1, Q=2p-7p^2+6p^3, h=2M. A split of one rank-two word yields Q_s=-2p^2+3p^3, so even the optimal split-only repair fails near-zero Kraft. At length 3 there is one unit of H_3 stock and five remaining rank-two words. One rank-two carry produces Q=0 identically. The final histogram is precisely the prefix code consisting of bb and every length-three word not beginning bb: two rank-one words, three rank-two words, and aaa. It has the same weights. This example separates the new carry repair from strict-surplus and split-only equality criteria.

For a genuine UD source, the usual all-b parity and weight bound still control cardinality using ORIGINAL source weights, even when the virtual carry rank exceeds the original maximum: with max A<=d and a pure-b word, |P|<=1+2^(d-1)(|C|-1). The theorem applies to arbitrary d and can be combined with initial rank collapse. It does not settle any larger-marker H3/H4/H5 finite frontier by itself.

## 5. Reproduction

[Python](../sims/tail_budget_agent26.py): exact integer deficit coefficients, latest split, earliest carry, and the example. 8,935 exhaustive feasible split comparisons over 600 seeded pools and 143,414 feasible carry schedules over 600 seeded cap/stock sequences passed. [Lean](../sims/TailBudget26.lean), Lean 4.36.0-rc2 b35cb10: eight named declarations kernel-checked (dyadic mass, split bound, carry step feasibility/dominance, all-prefix induction, Taylor cost arithmetic, equality and carry coefficient), standard axioms only. The analytic deadline exchange and signed-tail bridge above are not claimed kernel-formalized end-to-end.
