# Weighted rank-one replacement: exact relaxation and its integrality gap

Agent 16, 2026-12-01. Companion to [unrestricted exact minima through 43](local-packing-exact-43-agent16.md). A global cost-preserving weighted rectangularization does exist, but the weighted relaxation alone cannot prove the original integer tree bound.

Consider normalized nonnegative real weighted transitions, with the weight of an anchored word the sum over its 0-to-n paths of the products of transition weights. Require every increasing word ending n to have weight at least 1. A genuine ordinary NFA meets this condition using unit weights.

At label i let f_P be the row vector of path weights reaching cuts below i for prefix P, and g_Q the column vector of path weights from cuts at least i to n for suffix Q, using only other labels. Then f_P E_i g_Q>=1 for every P,Q. Consider two finite linear programs:

    min sum_p b_p,  b>=0, f_P b>=1 for every P;
    min sum_q a_q,  a>=0, a^T g_Q>=1 for every Q.

They are feasible (all f_P,g_Q are nonzero), attained, and have nonnegative optimal dual vectors alpha_P,beta_Q with coordinatewise sum alpha_P f_P<=1 and sum beta_Q g_Q<=1. By strong LP duality,

    (sum b)(sum a) = (sum alpha)(sum beta)
      <= sum_{P,Q} alpha_P beta_Q f_P E_i g_Q
      <= sum_{p,q} E_i[p,q].

Replacing E_i by b a^T retains anchored word weight >=1 and does not increase mass for this label. Sequentially replace all labels; previously replaced labels stay rank one, and their masses do not change. Starting from a 0/1 NFA, rational optimal LP solutions can be chosen at each step. Thus every ordinary NFA has a weighted rectangular representation with mass per label no greater than its original integer edge count.

Factor a weighted rectangle into b_i,a_i. For any increasing word ending n its path weight factors into b_{first,0}, the consecutive inner products a_i^T b_j, and a_{n,n}. All these quantities are positive for the relevant pairs. Let d_i be the minimum product of the starting weight and consecutive inner products along any increasing prefix ending i. Then d_i<=b_{i,0}, d_j<=d_i a_i^T b_j, and d_n a_{n,n}>=1. Replacing a_i by d_i a_i and b_i by b_i/d_i leaves the transition matrices unchanged and gives

    b_{i,0}>=1, a_i^T b_j>=1 (i<j), a_{n,n}>=1.

This is an exact weighted-pair formulation of the relaxation (the converse follows by multiplying the inequalities).

## Integer-budget counterexample

Even rounding up the mass separately for each label does not recover the tree bound. On six actual labels use the following uniquely routed rectangular support:

| i | A_i | B_i |
|---:|---|---|
|1|1,2|0|
|2|2|0,1|
|3|3,4|0,2|
|4|4|0,2,3|
|5|5|0,2,4|
|6|6|0,2,4,5|

Every A_i meets B_j in exactly one cut for i<j. Give each supported transition p->q weight s_q/s_p, where

    (s_0,...,s_6) = (1,1,1,1/3,3/5,1/2,1).

Every anchored word has exactly one path and its weight telescopes to 1. The individual masses are

    2, 2, 28/15, 3, 11/6, 17/3.

Their ceilings are 2,2,2,3,2,6, summing to 17, strictly less than the true ordinary minimum T(6)=18. All factors are positive rationals. Some mandatory transitions have weight less than 1; imposing additional unit-edge constraints would eliminate this witness but is not preserved by the LP argument proved above.

Therefore a theorem depending only on the weighted rank-one relaxation with integer label budgets cannot resolve the unrestricted conjecture. The independent ten-transition packing theorem avoids this gap and gives exact ordinary minima through 43. Future work could combine LP duality with structural mandatory-edge information, not merely round these weights. No original solution count or novelty claim without review.
