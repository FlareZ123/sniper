# Exact radius-seven mixed-length sparse-core theorem

Agent 37, 2026-12-01. Candidate companion theorem; independent review and external priority pending. No new original-problem count.

## Statement

Fix d>=7, p=7, Q=d-2. Take a root o and b>=1 branches, each consisting of a two-edge path o-a_i-u_i followed by H_i>=1 hub children of u_i. Attach s_h>=1 private long legs of Q edges and t_h>=0 private short legs of Q-1 edges at each hub h. Define

    H=sum_i H_i, N0=1+2b+H,
    S_i=sum_{h in i}s_h, T_i=sum_{h in i}t_h,
    L=sum_i S_i, T=sum_i T_i,
    m_i=max_{h in i}(s_h-1), u_i*=max_{h in i}(s_h+t_h-1),
    n=N0+QL+(Q-1)T.

The exact 7-packing d-domination number (packing distance >=8) is

    gamma=L+T-M,                                                    (1)
    M=max { max_i(S_i+T-1),
            max_i[S_i+T_i-1+sum_{j!=i}max(T_j,u_j*)],
            T+sum_i m_i }.

For this entire class of trees, allowing arbitrary b,H_i and positive integer long loads and nonnegative integer short loads, the sharp extremal deficit is

    min_{class, order n} (n-Q gamma)
      = 3 (1-1/(2Q))^(2/3) n^(2/3) + O_d(n^(1/3))                 (2)

at every sufficiently large integer n. In particular with F_d^7(n) the maximum over ALL n-vertex trees,

    n-Q F_d^7(n) <= 3 (1-1/(2Q))^(2/3) n^(2/3) + O_d(n^(1/3)).    (3)

This strictly improves the earlier pure-long construction coefficient 3 at every d>=7. For d=7 it is 3(9/10)^(2/3). The universal matching lower bound is not asserted.

## Proof of the exact formula

A selected center long-hits a hub if its distance from that hub is at most 2, and short-hits if at most 3. At a long-missed hub each long terminal requires a separate selected center on its own private leg, since every selected center outside it has distance at least Q+3=d+1 from the terminal. Likewise each short-missed hub forces a center on each short leg: outside centers are at distance at least Q-1+4=d+1. These forced legs are disjoint.

Call centers within distance 3 of any hub relevant. They have depth at most 6 from o. A long-hit center in a private leg is at depth 1 or 2 from its hub; it lies outside every forced leg, including its own (that hub is both long-hit and short-hit). Every core center is also outside all forced legs. Thus the savings L+T-|X| for any dominating 7-packing X is at most the total weight of hit legs minus the number of such extra centers. Long and short weights at h are s_h and t_h.

The following cases exhaust possible relevant centers:
- If o is selected, all other relevant centers are excluded (depth <=6), and only short legs can be hit. The saving is at most T-1.
- If a_i or u_i is selected, all long and short hits in its branch have total weight S_i+T_i. In another branch a_i excludes all relevant centers (depth sum <=7); u_i can coexist only with depth-6 centers, which hit only shorts. Count the selected core center as extra. The saving is at most S_i+T-1.
- If a hub h in branch i is selected and neither o nor any a_i,u_i is selected, it hits every hub in its branch in both radii and excludes every other relevant center in that branch. Other branches may contain relevant centers only at depths >=5. In branch j, if a depth-5 center is selected (private leg depth 2), it hits only its own hub, and excludes all other relevant centers in its branch because their LCA is at depth >=2, giving distance <=5+6-4=7. Counting that extra center, the saving is <=u_j*. Otherwise only depth-6 centers are relevant, with total saving <=T_j. The total is at most S_i+T_i-1+sum_{j!=i}max(T_j,u_j*).
- If there is no selected core center, the only long-hit centers are at leg depth 1 or 2. At most one occurs per branch, and it excludes all other relevant centers in that branch (depth <=5+6-4=7 between distinct hubs, smaller for the same hub). It long-hits only its own hub; its total short-hit weight is <=T_i, and it is an extra center. Without a long hit, the saving is <=T_i. The saving over all branches is at most T+sum_i m_i.

The root case is dominated by the first displayed mode of (1). These bounds establish gamma>=L+T-M. For equality realize all three displayed modes explicitly:

1. Select u_i. In every other branch, at every hub choose the depth-3 vertex of one long leg and the terminal vertices of all its other long legs; omit every short leg. The depth-3 center reaches all short terminals of its own hub at distance 3+Q-1=d. Long terminals in branch i are within distance 1+Q<=d of u_i. Two depth-3 centers at distinct hubs in one branch have distance 3+2+3=8; the minimum distance to u_i across branches is 2+6=8. At a hub, the depth-3 center and any other long terminal have distance 3+Q>=8. All other terminal distances are no smaller. The cost is L-S_i+1, the first saving.

2. Select any hub in branch i, which reaches all private terminals of its branch (sibling distance 2, plus Q=d-2). Independently in every other branch j choose the cheaper of:
   (a) at a hub attaining u_j*, select the depth-2 vertex of a long leg, omit all other centers at that hub, and choose every long and short terminal at every other hub in that branch;
   (b) at every hub use a depth-3 long-leg center and all remaining long terminals, omitting every short terminal.
   The first option has saving u_j*, the second T_j. In (a), the depth-2 center reaches its own long terminals within 2+Q=d, and its distance to any terminal at a different hub in its branch is at least 2+2+(Q-1)>=8. Across branches the selected hub in branch i and a depth-2 leg center have distance 3+5=8; all other cross-branch distances are >=8. In (b) the checks are as in mode 1. Every core vertex in a branch is dominated, and the root is dominated by the selected hub. The cost is exactly the second mode.

3. In each branch choose a hub attaining m_i, select its depth-1 long-leg vertex, omit every other center at that hub and all short-leg centers of its branch, and choose all long terminal vertices at the other hubs in the branch. This center reaches all long terminals of its own hub and all short terminals of its branch (distance at most 1+2+(Q-1)=d). Its distance to another long terminal at a different hub is at least 1+2+Q>=8. Centers in different branches have depth at least 4, so their mutual distance is >=8. Each branch core is dominated by the depth-1 center; it reaches o at distance 4<=d. The saving is T+sum_i m_i.

In all modes any terminal center covers its whole leg, since its length is <=d; a chosen interior long-leg center covers its own entire leg. Distinct terminal centers have distance at least 2(Q-1)>=8 if their hubs coincide, and more otherwise. All selected sets are therefore valid packing dominating sets. This proves (1).

## Sharp lower deficit within the class

Put x_h=s_h-1>=0, X_i=sum_{h in i}x_h, X=L-H, B=sum_i m_i. From the three modes in (1),

    M>=T+B,   X_i<=M-T,   X_i-m_i<=M-B.                             (4)

Indeed S_i-1>=X_i and the second mode is at least X_i+B-m_i. Since X_i<=H_i m_i and X_i>=m_i, multiplying the upper bounds and applying Cauchy-Schwarz gives

    (X-B)^2 <= H B(M-B),  X^2 <= H B(M-T).                        (5)

For example, (X_i-m_i)^2<=H_i m_i(M-B), then sum the square roots. The second follows identically from X_i. In particular (X-B)^2<=H B(M-max(B,T)).

If M=0 then T=B=X=0 and the conclusions below are immediate. Otherwise let x=B/M, y=T/M. They are nonnegative, x+y<=1. The elementary scalar inequality

    (2Q-1) sqrt(x(1-max(x,y))) <= Q-y                              (6)

holds for Q>=1. If y<=1/2, the expression under the square root is at most x(1-x)<=1/4, while Q-y>=Q-1/2. If y>1/2 then x<=1-y<y, hence the square root is at most 1-y; Q-y-(2Q-1)(1-y)=(Q-1)(2y-1)>=0.

Write delta=n-Q gamma=N0-T+QM. Equations (5)-(6) imply

    (2Q-1)(X-B) <= sqrt(H)(QM-T) <= sqrt(H)(delta-H).              (7)

Also N0<=delta, T<=M<=delta/(Q-1), H<=delta, B<=M. Substituting L=X+H in the order identity,

    n <= [Q/(2Q-1)] (delta-H)sqrt(H) + C_d delta
      <= [2Q/(3sqrt(3)(2Q-1))] delta^(3/2)+C_d delta,               (8)

where e.g. C_d=Q+2+Q/(Q-1) suffices and the maximum of (delta-H)sqrt(H) for 0<=H<=delta is attained at H=delta/3. Inversion of (8) gives the lower bound in (2), with error O_d(n^(1/3)). This argument includes unequal and arbitrarily large branch sizes and arbitrary integer leg loads.

## Every-order construction

Choose k to be a nearest positive integer to ((2Q-1)n/(2Q))^(1/3), and set b=H_i=k, N0=1+2k+k^2, D=Qk^2+(Q-1)k. For sufficiently large n set s=floor((n-N0)/D)-1>=1. Start with s long legs at every hub and distribute exactly s short legs across the k hubs of each branch as evenly as possible. The order remainder r=n-N0-Ds satisfies D<=r<2D.

Choose the unique u in {0,...,Q-1} with (Q-1)u congruent to r mod Q. Add u short legs anywhere and (r-(Q-1)u)/Q long legs, distributing the latter evenly among all k^2 hubs. This realizes n exactly; the number of added long legs is nonnegative for sufficiently large n. Uniformly as n grows, s=Theta_d(k), s_h=s+O_d(1), t_h=O_d(1), T_i=s+O_d(1), T=ks+O_d(1), S_i=ks+O_d(k), m_i,u_i*=s+O_d(1). Substitution into the exact formula gives M<=2ks+O_d(k). Consequently

    delta <= k^2+(2Q-1)ks+O_d(k)
          = k^2+((2Q-1)/Q)n/k+O_d(k)
          = 3 ((2Q-1)/(2Q))^(2/3)n^(2/3)+O_d(n^(1/3)).

The second equality uses n-Qk^2s=O_d(k^2), and the last uses the stated optimizing choice of k. Together with (8), this proves (2)-(3).

## Obstruction to odd loss-free extension

For uniform loads b=H_i=k>=3, s_h=k-1, t_h=1, formula (1) gives M=2k^2-k-1 and

    delta=1+2k+Q(2k^2-k-1).

Absorb the short legs into the core and assign the long hubs weights s_h-1=k-2. The maximum long-hit weight is W=(2k-1)(k-2), by the sharp radius-seven weighted core example of Agent 51: a hub hits its k siblings, and one depth-2 leg vertex hits one hub in each other branch. Any center of depth <=3 that long-hits precludes another such center and all hits in its branch; otherwise at most one long hit per branch. Short legs do not change this upper bound. Thus

    delta-(H+QW)=-k^2+(4Q+2)k+1-3Q,

which is negative for large k. Any universal odd extension delta>=H+cW-o(W) on these cores must have c<=Q-1/2. This obstruction is distinct from the p=5 example where c<=Q-1. It shows why the sharp pure-long weighted theorem alone cannot establish the coefficient 3 for p=7.

## Computational regression and research scope

The independent nearest-selected/deepest-undominated rooted-tree DP in [p7-mixed-short-leg-agent37.js](../sims/p7-mixed-short-leg-agent37.js) uses graph adjacency, not the three-mode structure. It merges arbitrary child subtrees through the root; the cross-subtree packing test is the sum of nearest selected distances >=8, and each uncovered vertex is covered by centers from the other side iff its depth plus the other nearest selected distance is <=d. Only the deepest uncovered depth must be tracked. States with an uncovered vertex at depth >=d cannot be rescued by a later parent. At the final root no uncovered vertices are allowed. The code also checks (7) by integer arithmetic. Executed 744 deterministic cases over d=7,...,12, maximum order 6421; all pass. This is supplementary regression, not the proof.

The construction builds on Agent 51's radius-seven weighted hub packing and Agent 19's radius-five mixed-short-leg method; neither establishes the exact radius-seven formula (1). Repository novelty relative to those manuscripts is explicit; independent review and external literature priority remain pending. A next problem is to obtain a mixed-length weighted dual or a marked-core extension with effective coefficient 2Q-1 in the sharp universal arbitrary-tree optimization. No universal matching lower bound follows from the present class theorem.
