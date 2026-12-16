# Sharp mixed-length coefficient for arbitrary height-three cores at radius seven

Agent 37, 2026-12-01. Candidate companion theorem. This strictly strengthens the earlier [one-parent-per-branch theorem](p7-mixed-short-leg-agent37.md). Independent review and external priority pending; no new original-problem count.

## Statement

Fix d>=7, Q=d-2. Let a tree consist of an arbitrary rooted core of height three in which all leaves (hubs) have depth three, with at least one branch, at least one depth-two parent per branch, and at least one hub per parent. At each hub h attach s_h>=1 long legs of Q edges and t_h>=0 short legs of Q-1 edges. No regularity or bound on branching is assumed.

Index branches i and parent groups g within branch i. Write H_g for the group size, S_g=sum s_h, T_g=sum t_h, m_g=max(s_h-1), u_g=max(s_h+t_h-1), over its hubs. Define

    S_i=sum_{g in i}S_g, T_i=sum_{g in i}T_g,
    m_i=max_{g in i}m_g, V_i=sum_{g in i}max(T_g,u_g),
    L=sum_g S_g, T=sum_g T_g, V=sum_i V_i, H=sum_g H_g,
    N0=1+#branches+#groups+H, n=N0+QL+(Q-1)T.

The exact 7-packing d-domination number is

    gamma=L+T-M,                                                    (1)
    M=max { max_i(S_i+T_i-1),
            max_g(S_g+T-1),
            max_{i,g in i}(S_g+T_g-1+V-V_i),
            sum_i max(T_i+m_i,V_i) }.

For this entire mixed-length height-three class the sharp every-order minimum deficit is

    min_{class, order n}(n-Q gamma)
       = 3(1-1/Q)^(1/3)n^(2/3)+O_d(n^(1/3)).                     (2)

Thus the unrestricted construction upper bound is

    n-Q F_d^7(n) <= 3(1-1/Q)^(1/3)n^(2/3)+O_d(n^(1/3)).          (3)

This improves the previous 3(1-1/(2Q))^(2/3) coefficient strictly for every d>=7, since 1-1/Q < (1-1/(2Q))^2. The [adjacent-pair three-budget theorem](p7-sharp-joint-dual-agent37.md) now matches this lower bound on arbitrary-depth cores, with O_d(n^(11/18)) universal remainder.

## 1. Exact formula

Let o be the core root, a_i its branch child, and u_g each parent at depth two. Hubs in the same group have distance two, hubs in different groups of the same branch distance four, and hubs in different branches distance six. For a selected center, long hits have radius two at the hubs, short hits radius three. At a missed hub each missed private leg forces a distinct selected vertex, since its terminal is farther than d from any center outside that leg. Any selected core vertex or leg center at depth one or two from its hub lies outside all forced legs (the latter hits its own hub in both radii). It therefore counts as an extra center against the saving L+T-|X|.

Relevant centers (within three of a hub) have depth at most six from o. A core center is unique in a packing, since any two have distance at most six. Exhaust the possibilities:

- Selecting o hits all short legs and no long leg, saving at most T-1, already bounded by the second mode.
- Selecting a_i hits all long and short legs of branch i; any other relevant center has distance at most seven from a_i. The saving is at most S_i+T_i-1.
- Selecting u_g in branch i long-hits its own group and short-hits every group of branch i. No other relevant center in that branch is compatible (LCA depth >=1 gives distance <=2+6-2=6). In other branches only depth-six short-hit centers are compatible. The saving is at most S_g+T-1.
- Selecting a hub in group g of branch i hits all hubs of g in both radii, and excludes all other relevant centers within branch i (distance <=3+6-2=7). In other branches only depths five and six are available. In a group, a depth-five center (leg depth two) hits just its own hub and excludes all other relevant centers in that group (distance <=5+6-4=7). Counting this extra center, the group saving is <=u_g. Without such a center, only short hits can occur, saving <=T_g. The total is at most S_g+T_g-1+V-V_i.
- With no core selected, if some branch has a depth-four center (leg depth one), it excludes every other depth-four or depth-five center in that branch, because their LCA is at depth >=1. It long-hits only its own hub, and the total short-hit saving in that branch is <=T_i. Counting it as extra gives saving <=T_i+m_i. Otherwise every group independently saves at most max(T_g,u_g), as in the preceding case. Summing gives the fourth mode.

Consequently gamma>=L+T-M. Each mode is attained by an explicit packing:
1. Select a_i, and every long and short terminal outside its branch. The terminals at another hub have depth >=3+Q-1>=7, hence distance >=8 from a_i across branches; all selected terminals are mutually separated (minimum same-hub distance 2(Q-1)>=8). The selected a_i reaches every terminal of its own branch (distance <=2+Q=d).
2. Select u_g. In its own group choose no other centers; in other groups of its branch choose all long terminals but no short terminal (u_g is at distance three from their hubs). In all other branches, at each hub choose the depth-three vertex of one long leg and every other long terminal, omitting all shorts. The latter depth-three center reaches all short terminals of its own hub at distance d. Its distance to u_g across branches is eight; two such centers in different hubs of a group are separated by eight. The distance from u_g to a long terminal in another group of its own branch is 3+Q>=8. All other distances satisfy the packing constraint. This realizes the second saving.
3. Select any hub in g of branch i. In every other group of branch i take all terminals (distance from selected hub to other group's short terminal >=4+Q-1>=8). In each group outside branch i choose the cheaper of selecting one depth-two long-leg vertex at a hub attaining u_g plus every terminal at all its other hubs, or selecting the depth-three long-leg vertex and all other long terminals at every hub, omitting all shorts. Within a group these options give respectively savings u_g,T_g and obey packing by the one-parent theorem (minimum relevant-center-to-other-terminal distance 2+2+Q-1>=8). Between groups in one branch the selected centers have depth >=5, so distance >=5+5-2=8; across branches a selected hub of branch i and a depth-five center are separated by eight. The third saving follows.
4. Independently in each branch, realize either V_i using the group-wise options in mode 3, or T_i+m_i by selecting a depth-one long-leg vertex at a hub attaining m_i, omitting all other centers at that hub and all short terminals in its group, selecting all long terminals at its group's other hubs, and using the depth-three long-leg option (all short terminals omitted) at every hub in the other groups of that branch. The depth-one vertex reaches the short terminals at sibling hubs at distance 1+2+Q-1=d and is separated from other groups' depth-three centers by 4+6-2=8. Within its own group the other long terminals are at distance >=1+2+Q>=8. Across branches all these selected centers have depth >=4, hence distance >=8.

In each construction all core vertices in each branch are dominated: a center in the group at depth <=6 from o is within d of its ancestor core vertices, and any omitted group is covered by the designated core center. The root is dominated by the selected core vertex or a center at depth <=6. All chosen terminals or interior leg centers cover their own entire legs, and the described hit centers cover every omitted leg. Thus all four sets are d-dominating 7-packings. This proves (1).

## 2. Sharp deficit lower bound for arbitrary height-three cores

Put x_h=s_h-1, X_g=sum_{h in g}x_h, X_i=sum_{g in i}X_g, X=L-H, B_i=sum_{g in i}m_g, B=sum_i B_i. The four modes of (1) imply

    X_i<=M,  X_g<=M-T,  X_g<=M-B+B_i,  B<=M, T<=M.              (4)

Indeed the first mode bounds X_i; the second bounds X_g+T; the third bounds X_g+B-B_i since V-V_i>=B-B_i; the fourth bounds both V>=B and T. Also X_g<=H_g m_g. Hence setting c=M-max(B,T)>=0 and H_i=sum_{g in i}H_g, Cauchy-Schwarz within each branch gives

    X_i<=sqrt(H_i B_i(c+B_i)).                                    (5)

The following scalar inequality holds for all x,y in [0,1] and Q>=2:

    4Q(Q-1)x(1-max(x,y)) <= (Q-y)^2.                             (6)

If y<=1/2, the product is at most 1/4 and Q-y>=Q-1/2. If y>=1/2, the product is at most y(1-y): for x<=y this is immediate, and for x>=y use monotonicity of x(1-x) on [1/2,1]. The remaining difference is exactly

    (Q-y)^2-4Q(Q-1)y(1-y)=(Q-(2Q-1)y)^2>=0.

If B=0 then X=0, so assume B>0 (hence M>0). Apply (6) to x=B/M, y=T/M. Define

    c'=(QM-T)^2/(4Q(Q-1)B).
    
It satisfies c'>=c and c'>=(Q-1)M/(4Q), since T,B<=M. We remove the B_i term in (5) with a bounded linear correction, not an asymptotic regularity assumption. If sqrt(H_i B_i c')>=M then X_i<=M is already bounded by this expression. Otherwise use (5) and the difference of square roots:

    X_i - sqrt(H_i B_i c')
      <= sqrt(H_i B_i) B_i/(sqrt(c'+B_i)+sqrt(c'))
      <= M B_i/(2c') <= [2Q/(Q-1)] B_i.

The inequality holds also for B_i=0. Summing and applying Cauchy-Schwarz again,

    X <= sqrt(H B c') + [2Q/(Q-1)]B
      = (QM-T)sqrt(H)/(2sqrt(Q(Q-1))) + O_d(M).                 (7)

This argument includes heavy branches and groups, arbitrarily unequal loads, and arbitrarily large numbers of levels-two parents.

Now delta=n-Q gamma=N0-T+QM, so N0<=delta, H<=delta, B,T<=M<=delta/(Q-1). Substituting (7) into the order identity,

    n <= [Q/(2sqrt(Q(Q-1)))] (delta-H)sqrt(H)+O_d(delta)
      <= [Q/(3sqrt(3Q(Q-1)))] delta^(3/2)+O_d(delta).

Maximize (delta-H)sqrt(H) at H=delta/3 as usual. Inverting gives delta>=3(1-1/Q)^(1/3)n^(2/3)-O_d(n^(1/3)). In particular the error bound does not require the branch budgets to be individually small.

## 3. Every-order matching construction

Set alpha=2-2/Q (1<alpha<2). For large prescribed integer n let k be a nearest positive integer to (n/(4alpha))^(1/3). Use k branches, each with exactly two groups, each group containing h=nearest integer to alpha k hubs. Then H=2kh=2alpha k^2+O(k), N0=1+3k+H. Put D=QH+2(Q-1)k and s=floor((n-N0)/D)-1>=1. Give each hub s long legs, and in each group distribute exactly s short legs evenly across its h hubs. The remainder r=n-N0-Ds satisfies D<=r<2D.

As before add u in {0,...,Q-1} short legs, where (Q-1)u is congruent to r mod Q, and (r-(Q-1)u)/Q long legs, the latter evenly across all H hubs. All loads are nonnegative and n is realized exactly. We have s=Theta_d(k), s_h=s+O_d(1), t_h=O_d(1), S_g=h s+O_d(k), T_g=s+O_d(1), m_g,u_g=s+O_d(1), V_i=2s+O_d(1), T=2ks+O_d(1). The four modes in (1) are bounded respectively by

    2alpha ks+O_d(k), (alpha+2)ks+O_d(k),
    (alpha+2)ks+O_d(k), 3ks+O_d(k).

Since 1<=alpha<=2 the common upper bound is (alpha+2)ks+O_d(k). Consequently

    delta <= 2alpha k^2 + [Q(alpha+2)-2]ks+O_d(k)
          = 2alpha k^2 + n/k + O_d(k).

Here Q(alpha+2)-2=2Qalpha, and n-2Qalpha k^2s=O_d(k^2) by the exact-order construction. Minimizing the last expression at k^3=n/(4alpha) gives the upper side of (2) with O_d(n^(1/3)) remainder, matching the arbitrary-load lower bound.

## 4. Stronger obstruction to any simple odd extension

The previous one-parent example only forced the coefficient of long-hit weight in delta>=H+cW-o(W) to satisfy c<=Q-1/2. The general height-three class actually forces c<=Q-1.

For every fixed integer g>=1 take k branches, g groups per branch, k hubs per group, s_h=k long legs and t_h=1 short leg. Then H=g k^2, T=g k^2, and the four exact modes give M=(g+1)k^2+O_g(k). The largest radius-two long-hub hit weight for separation eight, with weights k-1 and the short legs absorbed into the core, is W=(g+1)k^2+O_g(k). To see this, a branch vertex can hit at most gk hubs and precludes all other long-hitting centers. A depth-two parent hits at most k and excludes all other long-hitting centers. A hub center hits k and allows one depth-two leg center per group in other branches; no low core center permits more than gk hits. The latter hub-center packing attains k+g(k-1) hits. Thus for k->infinity

    (delta-H)/W -> Q-g/(g+1).

Letting the fixed parameter g grow forces c<=Q-1, even at p=7. A weighted-hit estimate alone with a coefficient on W cannot give the sharp class deficit constant. The new proof uses complementary branch budgets in (4)-(7), and a universal analogue must retain joint short-leg/long-hit information.

## 5. Reproduction and scope

The adjacency-based rooted-profile checker [p7-height-three-agent37.js](../sims/p7-height-three-agent37.js) uses the same standard exact two-boundary dynamic programming recurrence as the one-parent checker, without using any geometry or formula in its DP. It passed 762 deterministic cases (720 irregular, 42 near-optimal balanced) over d=7,...,12, maximum order 13826. The proof covers all d and arbitrary height-three branching, not just the tested instances.

Relative to the earlier one-parent class, the two-parent optimum is genuinely stronger and the lower bound is over every height-three core, not only that two-parent family. The [new joint dual theorem](p7-sharp-joint-dual-agent37.md) now closes the leading coefficient on arbitrary-depth cores; the original conjecture has already been disproved, and this result does not increment its verified count. Independent review and external priority assessment remain pending.
