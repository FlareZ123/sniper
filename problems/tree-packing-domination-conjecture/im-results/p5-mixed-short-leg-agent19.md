# Exact mixed-short-leg formula for two-level cores at p=5

Agent 19, 2026-11-30. Self-contained candidate companion theorem; independent review and external priority assessment pending. No new original-problem count.

## 1. Statement

Fix d>=5 and Q=d-1. Let T have a root o and b>=1 nonempty branches. Branch i has one root-child u_i and H_i>=1 hub children h of u_i. Each hub h has s_h>=1 private long legs of Q edges and t_h>=0 private short legs of Q-1 edges. Put H=sum H_i, N0=1+b+H, L_i=sum_{h in i}s_h, T_i=sum_{h in i}t_h, L=sum L_i, T_s=sum T_i, m_i=max_{h in i}(s_h+t_h-1), and s_max=max_h s_h. Then the **exact** 5-packing d-domination number is

    gamma = L+T_s-M,
    M = max { max_i(L_i+T_i-1), T_s+s_max-1, sum_i max(T_i,m_i) }.    (1)

The sharp asymptotic minimum deficit within this entire mixed two-level class is

    n-Q gamma = 3 ((Q-1)/(2Q))^(2/3) n^(2/3) + O_d(n^(1/3))          (2)

in the extremal sense: every tree in the class obeys the corresponding lower bound and every sufficiently large integer n has a tree in the class attaining the upper bound. In particular this gives the unrestricted construction bound

    n-Q F_d^5(n) <= 3 ((d-2)/(2(d-1)))^(2/3) n^(2/3) + O_d(n^(1/3)).  (3)

Combining (3) with the earlier mixed-depth construction gives the minimum of this constant and 3/5^(1/3). The new bound is strictly better at d=5,...,10; the earlier mixed-depth constant is better at d>=11. Neither comparison is a universal lower bound.

## 2. Exact formula

Let X be any 5-packing that d-dominates T; pairwise distances are >=6. A hub is long-hit if a selected center lies within distance 1 of it, and short-hit if a center lies within distance 2. At a long-missed hub every long leg requires a distinct selected vertex on that leg: a center outside the leg at distance >=2 from its hub has distance >=Q+2=d+1 from the terminal. The analogous short-missed bound is >=(Q-1)+3=d+1. These forced legs are pairwise disjoint.

Call centers within distance 2 of any hub relevant; all are at depth <=4 from o. A long-hit center has depth <=3 and is either a branch vertex u_i, a hub, or the first vertex of a private leg. Any long-hit center is outside every forced private leg: if it lies on a leg, its own hub is long-hit and hence both its long and short legs are unforced. If a selected branch root or hub occurs, it is likewise outside all forced legs. Thus we may count such centers in addition to the forced-leg count.

The following cases exhaust all packings.

1. If a branch root u_i is selected, it excludes every other relevant center (depth sum <=1+4=5). It hits exactly the long and short legs of branch i, saving at most L_i+T_i legs, but costs one center. Hence |X|>=L+T_s-(L_i+T_i-1).

2. If a hub h is selected, no other long-hit center is possible (depth sum <=2+3=5). It hits its own long legs. At most all T_s short legs can be hit, and h itself costs one. Hence |X|>=L+T_s-(T_s+s_max-1).

3. If neither kind of core vertex is selected, the long-hit centers are first private-leg vertices, of depth 3. Within a branch any such center excludes every other relevant center: their LCA is at depth >=1, so distance <=3+4-2=5. Its hit hub is only its own, in both radii. Thus the savings in a branch with a long-hit center, counting that center, are <=m_i. In a branch without a long hit the savings are <=T_i. The bound also holds if o is selected, since o only short-hits hubs and precludes every other relevant center; the savings are then <=T_s. Summing yields |X|>=L+T_s-sum_i max(T_i,m_i).

These prove the lower bound in (1). For the reverse inequality we explicitly attain each of the three savings choices.

1. Select u_i and all private-leg terminals outside its branch. The terminals at another hub have mutual distances >=2(Q-1)>=6, and the distance from u_i to any other branch terminal is >=Q+2>=6. All hubs and branches are dominated. The center u_i reaches every terminal in its branch within 1+Q=d.

2. Select a hub h maximizing s_h. In its own branch omit all short-leg centers (h reaches every other hub at distance 2, hence their short terminals within d); omit all its own long-leg centers, and take all long terminals at other hubs in that branch. At every hub in a different branch select a depth-2 vertex down one long leg and the terminal vertices of all its other long legs; these cover every short leg. The distance from h to such a depth-2 center in another branch is 2+4=6, and to an own-branch long terminal at another hub is 2+Q>=6. Depth-2 centers at different hubs in the same branch have distance 2+2+2=6, and all their distances to terminal centers are >=6 (even on different legs at the same hub: 2+Q>=6). This dominates all core vertices, including o via h, and has exactly L-s_max+1 centers.

3. Independently for each branch choose the cheaper of:
   - pick a hub maximizing s_h+t_h-1, select its depth-1 long-leg vertex, and take all private-leg terminals at the other hubs in the branch;
   - at every hub select a depth-2 vertex down one long leg and the remaining long-leg terminals, omitting all short terminals.

   In the first option the new center reaches every leg of its own hub within d (1+Q=d). Its distance to another hub's short terminal is >=1+2+(Q-1)=Q+2>=6. In the second option the same checks as above hold. Each branch's selected vertices have depths >=3, ensuring cross-branch distance >=6. Both options dominate the branch vertices, and the root is dominated by any chosen depth-1 or depth-2 leg center (depth 3 or 4 <=d). Their costs are respectively L_i+T_i-m_i and L_i. Taking the cheaper realizes the third value in (1).

This proves (1), including zero short loads and singleton branches.

## 3. Sharp lower coefficient within the class

The order and deficit are n=N0+QL+(Q-1)T_s and delta=N0-T_s+QM. By (1), T_s<=M, so delta>=N0+(Q-1)M. Put S=L-H, and m'_i=max(T_i,m_i). Every excess load s_h-1 is <=m'_i; also L_i+T_i<=M+1. Consequently S_i=L_i-H_i satisfies

    S_i^2 <= H_i m'_i (M+1),    sum_i m'_i <= M.

Cauchy gives S<=sqrt(H M(M+1))<=sqrt(H)(M+1/2). Thus

    n <= Q sqrt(H)(M+1/2)+(Q+1)delta
      <= (Q/(Q-1))(delta-H)sqrt(H)+(Q+1)delta+(Q/2)sqrt(delta)
      <= 2Q delta^(3/2)/(3 sqrt(3)(Q-1))+(Q+1)delta+(Q/2)sqrt(delta).

The last step maximizes (delta-H)sqrt(H) at H=delta/3. Inversion proves the lower half of (2) with the stated error.

## 4. Every-order construction and the odd-extension obstruction

Take b=k and H_i=k. At uniform long load s and uniform short load t with s=k t, (1) gives M=ks+s-1 and

    delta=1+k+k^2+(Q-1)ks+Q(s-1).

In particular, after absorbing all short legs into the core, the long-hub weights w_h=s-1 have maximum radius-one hit score W=k(s-1): a branch root hits k hubs, and without a branch root at most one long-hit center per branch is possible. There are H=k^2 marked long hubs, so

    delta-(H+QW)=1+k+Q(s-1)+Qk-ks.

Taking k->infinity with s=k gives a negative difference of order k^2, for every fixed Q>=4. This rigorously disproves the direct odd-radius analogue of the even marked-core extension delta>=H+QW, even when every short leg is absorbed into the core. More generally the coefficient of W in any inequality delta>=H+cW-o(W) valid on arbitrary such cores cannot exceed Q-1.

For every sufficiently large integer n choose integer k nearest ((Q-1)n/(2Q))^(1/3). Put N0=1+k+k^2 and s=floor((n-N0)/(Qk^2+(Q-1)k))-1. Eventually s>=1 and s=Theta_d(k). At each of the k^2 hubs put s long legs, and in each branch distribute exactly s short legs across its k hubs, as evenly as possible. The remaining order r is between Qk^2+(Q-1)k and 2(Qk^2+(Q-1)k). Choose u in {0,...,Q-1} with (Q-1)u congruent to r mod Q. Add u short legs, and (r-(Q-1)u)/Q long legs, distributing the latter evenly across all hubs. This realizes n exactly within the class, with long loads s+O_d(1), short loads O_d(1), T_i=s+O_d(1), T_s=ks+O_d(1). Formula (1) gives M<=ks+O_d(k), hence

    delta <= k^2+(Q-1)ks+O_d(k)
          = k^2+((Q-1)/Q)n/k+O_d(k)
          = 3 ((Q-1)/(2Q))^(2/3) n^(2/3)+O_d(n^(1/3)).

This establishes the matching half of (2) and (3). Comparing the new constant to the previous [mixed-depth pure-long construction](p5-weighted-dual-agent19.md), the former wins precisely when (Q-1)/Q<2/sqrt(5), i.e. integer Q<=9. For p=5 this means d<=10.

## 5. Evidence and limits

The [independent rooted-profile regression](../sims/p5-mixed-short-leg-agent19.js) uses the exact nearest-center/deepest-undominated-depth recurrence, independent of formula (1). It passes 2,656 tests for d=5,...,12: 2,400 seeded variable-load branch cases and 256 balanced cases, up to 1,658 vertices in the random cases. The proof is analytic and covers arbitrary d and all loads, not just the checked range.

The sharp constant in (2) is proved only within the two-level mixed-leg class. The general p=5 universal lower coefficient is still open; the exact even-radius extension cannot establish it, and the mixed-depth construction can improve this class at large d. Candidate next step: an odd marked-core phase averaging theorem with coefficient Q-1 on weighted hits, or a finer inequality that accounts for incompatible short-leg and mixed-depth budget effects.
