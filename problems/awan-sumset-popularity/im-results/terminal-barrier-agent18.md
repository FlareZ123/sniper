# The 12/5 threshold: single-path compression, sparse nonaxis runs and the exact low-scale balance

Agent 18, 2026-12-12 UTC, issue #4588. Author-level refinement of [fixed-direction masks and algebraic sparsity](mask-compression-agent18.md) (A18). Use the same proved inputs of A7, A68 and A97, and the notation and estimates of the preceding manuscript.

**Theorem.** For every epsilon>0, h>=2 and q>=C h^2, each prescribed active rank-two deficit on ordered distinct four-tuples occurs at most O_epsilon(q^2 h^(12/5+epsilon)) times. Consequently q_0(h,4)=O_epsilon(h^(12/5+epsilon)). This improves 29/12 and reaches the inherited exceptional-profile bound. It is not the optimal-exponent-2 theorem. Independent review of the analytic inputs and the new arguments is pending.

## 1. Retained estimates and notation

As in the previous paper, U<=V are dyadic shortest-basis scales, L=V/U, W the short-corner scale, J actual maximum axis terminal length, B actual maximum weighted nonaxis parent height. A missing scale is 1. A_t<=B_t are weighted parent heights of a terminal t in its signed nonnegative shortest quadrant; nonaxis A_t>=L, axis A_t=1 and B_t~J_t+L. A near terminal has a thin crossing row with y<=2x (x,y are its opposite parent evaluations); set eta_t=A_t/B_t for near and eta_t=1 for far. All estimates below suppress q^2 h^epsilon and fixed constants when indicated; dyadic/logarithmic losses can be absorbed by decreasing epsilon in the inputs. The prior smooth-fan and exposure inputs apply to the generic shifted minimum fan at h+1 with M>=4. Other populations are bounded at exponent 12/5, which is exactly our target.

We retain
    V << h L/max(J,B),                                           (1)
and the far-next-inactive reverse bounds h<<V(1+J_t/L) for axis, h<<V B_t/L for nonaxis. The preceding paper gives single-wedge weights eta_t/A_t^2 and double-wedge weight
    w=L eta_1 eta_2/(A_1^2 A_2 B_2), B_1>=B_2.
The full nonabsolute/nonparabolic quadratic counts are V^2 times these weights; the all-point counts are V^(7/3) times the weights and B_max^(-1/3). Full affine linear factors cannot contain valid points. For a full absolutely irreducible cubic and specified bad slice at t the bad-parameter grid gives
    V^(3/2) L eta_t/(A_t^2 B_t).                                 (2)
Good means good for every terminal-complement slice; bad means bad for at least one, in A97's sense. All ratio comparisons below apply to the actual bad certificate and sum over at most two choices.

## 2. The single-path sign split is at a run boundary

The exponent-4 mask potential and near-weighted last-run cap A^2 B_t^2 in the previous paper were used only for a two-leaf fan (where the four sign roots are consumed by the two terminal intervals). They extend to a single nonaxis path, up to logarithms, for the following reason.

Along an occupied interval the number of row sign roots is nonincreasing under descent to the unique retained child. It must remain >=2 because its final terminal parents have the distinct two-by-two cuts O,A, differing on exactly two rows. If the initial shortest quadrant contains four roots, its endpoints u,v have opposite full sign vectors. The first mediant cannot preserve either endpoint sign vector: preserving v would give weight w(v)-w(u)<w(v), contradicting shortest independence, and preserving u would give w(u)-w(v)<=0. So the first insertion loses at least one root along the retained path. Treat that root insertion separately, with bounded sign/cutoff data.

If an occupied interval has three roots, its endpoints have opposite parity of the number of positive entries, hence one endpoint has a singleton projective cut and the other a two-by-two cut. The only possible cuts are S1,S2,O,A as in A97. An update of the singleton endpoint cannot keep its singleton cut: two distinct minimal corners of the same singleton cut are comparable, even if their signed shortest-chart orientations differ. As long as three roots persist, the singleton must therefore be the fixed endpoint and the two-by-two endpoint moves with unchanged signs. When the path first loses the third root, the singleton must be the replaced endpoint. Indeed the retained interval now has two roots; if both endpoints were singletons, their sign vectors would persist until the terminal, contradicting the terminal O,A classification. The loss of the third root thus occurs at the first update of a run in which the singleton is moving. There is at most one such split after the root. When two roots remain, all nonterminal updates preserve the signs of the replaced endpoint, since any further root loss would preclude the terminal.

For a fixed path we may specify the exceptional root insertion, the run boundary of the one additional split, and their finitely many local signs/cutoff bits. There are O(log(2B_t)) run boundaries by Fibonacci growth of ordinary endpoint heights. The remaining sign-stable parts of runs have nondecreasing weights by A7's weight-ordered symmetric fan, and the prefix mask estimate from the preceding paper applies. Deleting the bounded exceptional updates only decreases the mask factors in the telescoping potential. The prefix before the final run has ordinary heights O(A); its masks cost O(A^4) times logarithms. The final run has length O(B_t/A) and may have one exceptional initial update (already separately counted); its remaining far masks cost O((1+B_t/A)^2), near masks O((1+B_t/A)^3). Hence for **either a one-leaf or two-leaf nonaxis path** the effective mask count including eta is
    C_path << min((1+d)^6, A^2 B_t^2) log^O(1)(2h),               (3)
where d is path depth. We use the ordinary six-variable arrangement for the first bound, with eta<=1. This proof does not assume that all sign roots lie in the sole terminal interval.

For a single nonaxis leaf in a dyadic shell A,B_t,d, the number of leaf choices is <<min(A B_t/L,B_t^2/(1+d)) log^2(2h), from the parent determinant-coset count and ordinary depth tail. Multiplying (3) by A^-2 and summing the shells gives effective single-leaf weight
    << B^(7/2) L^(-1/4)                                      (4)
(the homogeneous inequality singleLeaf in the Lean file, or integrate min(A^2 B^2,(1+d)^6) against the B^2/t tail and balance the trivial A^3 B^3/L cap). The all-point weight has the extra B^-1/3, hence <=B^(19/6). This improves both the previous near and far single-leaf entries.

## 3. Two nonaxis leaves: stronger depth constraints and sparse last-run grids

For two nonaxis leaves, all sign roots are in their terminal intervals. The sign-stable path decomposition and bounded fork data from the preceding paper apply.

Two further simple path bounds are useful. Let d denote 1+depth, let A<=B_t be the final parent heights. The prefix before the last maximal run has all ordinary heights O(A); the number of updates is O(A), since each addition increases the largest ordinary height by at least 1. The last run has length O(B_t/A). Thus
    d << A+B_t/A.                                              (5)
Also among O(log B_t) runs some sign-stable run has length s >> d/log(2B_t), unless d is bounded. Replace its factor (1+3s/5)^4 in the telescoping potential by the exact O((1+s)^3) mask estimate. This saves a factor s, with no accumulation of constants on the other runs. Thus the effective path masks also satisfy
    C_path << B_t^4/d * log^O(1)(2h).                           (6)
The near factor can be omitted from this inequality, which is intentionally weaker than the corresponding near-weighted bound. Root/fork and final exceptional updates cost constants and do not affect (5)-(6).

### 3.1 Algebraic sparsity across nonaxis last runs

Fix the other terminal path and its full description, the small fixed parent p of the selected last run, and the last-run initial other endpoint q0. The final other parent is q=q0+m p. For either determinant sign, q0 belongs to a translate of Z p and has weighted height at most A=w_height(p); therefore there are O(1) possible q0 for p. The prefix path is fixed, with O(A^4) masks by the fixed-direction potential, and the number of small parents p in a dyadic A shell is O(A^2/L). The remaining parameter m ranges over O(1+B_t/A) integers. Write M0=B_t/A>=1; bounded M0 requires no saving.

The algebraic mask sparsity proof of the preceding manuscript (Section 5 there) applies in the unimodular chart p,q0 as well as u,v. In the long sign-stable last run the O,A parent cuts make the fixed-parent forms alpha,beta,s independent, and the moving initial weight form A0 independent of them. At s=0 the top cubic is
    E+N A0^3-P(A0+alpha)^3-Q(A0+beta)^3+R(A0+alpha+beta)^3.
The three displayed shifted forms are independent. In the near case fix m; the mask triples giving reducible top are O(M0^2), using a proper algebraic grid subset certified by a ternary diagonal irreducible limit. Summing m and including eta=A/B_t=1/M0 gives O(M0^2) effective choices. In the far case, if R>0 and not full, R=P+Q-m+c for bounded c, so the two-parameter diagonal limit gives O(M0) reducible descriptions per m. Full R has O(1) descriptions per m. If R=0, vary m,P,Q together: E|s=0 is independent of m for fixed boundary choices, since the final moving rays and the inactive next ray have the same signs, and all their affine weights and join offsets at s=0 are constant in m. The other path is fixed and its shared prefix, if any, is the root fork, independent of m. N=m+O(1); the ternary diagonal limit in A0,A0+alpha,A0+beta again gives a proper bounded-degree algebraic grid subset of size O(M0^2). As before, this is a count in an algebraic family containing all valid masks, not a feasibility claim for arbitrary parameter values.

Thus when the full level is reducible, after fixing the other leaf and its description, summing over the selected leaf in its A,B_t shell and its effective masks costs at most
    (A^2/L) * A^4 * (B_t/A)^2 = A^4 B_t^2/L.                  (7)
We may ignore any depth restriction in (7). The bound is valid for both near and far, and for either choice of selected leaf. The two savings are alternative bounds on a joint count, not multiplied as if independent.

For absolutely irreducible full levels in the bad high-V second branch below, B_t<=g<=C h^e L^-1/2 and V>=h^(3/4), e=1/10. The ratio of (2) to the quadratic double-wedge estimate is <=g^2/sqrt(V), including both near factors (the ratio computation is in the preceding manuscript). Since g^3/sqrt(V)<<1, it is at most a constant times A_t/B_t for **either** terminal t, regardless of which terminal certifies badness. The gain A_t/B_t lets us use the same grouped cap (7) for this population, now by counting all masks and charging the gain to the bad point count per polynomial. This does not claim sparsity of the absolutely irreducible polynomials themselves.

### 3.2 Bad high-V second branch optimization

Fix dyadic shells for both leaves, larger height B_1>=B_2, and use logarithms to base h. Let a,b,A',B',d,D be the logarithms of A_1,B_1,A_2,B_2 and the two (one-plus) depths. Let n,N' be logarithmic upper bounds on their numbers of leaf choices, m,M' logarithmic upper bounds on their effective individual masks (including eta), c' an upper bound on the joint effective masks for a fixed leaf pair. We have the inequalities of noaxisPair in the preceding manuscript, in particular
    n<=min(a+b-l,2b-d), N'<=min(A'+B'-l,2B'-D),
    m<=min(6d,2a+2b,4b-d), M'<=min(6D,2A'+2B',4B'-D),
    c'<=m+M', c'<=6 max(d,D),
where l=log_h L, l<=a,A', a<=b, A'<=B'<=b. The new inequalities follow from (5)-(6): d<=max(a,b-a), D<=max(A',B'-A'). Logarithmic constants are harmless. Write t' for the logarithmic joint count of effective descriptions (or, for the irreducible case, their effective counts after the per-polynomial gain). Then
    t'<=n+N'+c',
    t'<=4a+2b-l+N'+M',
    t'<=4A'+2B'-l+n+m
by the two alternative grouped bounds (7). These bounds hold after fixing the other leaf, so there is no product of two independent sparsity factors.

Multiply by the remaining double-wedge weight L/(A_1^2 A_2 B_2), and use V^2<=C h^2 L^2/B_1^2. The logarithmic exponent beyond h^2 is
    t'-2a-A'-B'+3l-2b.
In the bad high-V second branch 2b+l<=2e. The above homogeneous linear inequalities imply
    t'-2a-A'-B'+3l-2b <=4e.                                   (8)
The Lean declaration sparseBadPair proves this in the eight cases of the two depth-max alternatives and the two joint depth orders. It intentionally ignores additional near factors in its arrangement and depth-cap constraints, so covers all four near/far combinations. Every dyadic shell obeys (8); sum logarithmically. The bad high-V pair contribution is <=h^(2+4e).

### 3.3 Good near-near pair optimization

In the good surviving regime both terminals must be near (proved in Section 4). Retain eta_i in the arrangement bounds: m<=6d+a-b, M'<=6D+A'-B', c'<=6 max(d,D)+a-b+A'-B', alongside the mask cap and leaf count inequalities of noaxisPair. These imply
    n+N'-2a-A'-B'+c'+l <= (11/2)b+l/6.                         (9)
The Lean declaration nearPair proves the two depth orders. Thus the effective pair weight for the all-point estimate, retaining B^(-1/3), is
    << B^(31/6) L^(1/6).                                     (10)
No algebraic reducibility assumption is needed for (9)-(10).

## 4. Endpoint e=1/10: thresholds, slack and far exclusion

Put e=1/10, T=5/2-e=12/5. Keep the direct discard U^2 V^3<=h^(T+1), the small-gap discard delta=h^(T+1)/(U^2 V^3), and W<<min(h,V^6/(L^2 h^(T+1))). The ordinary and good slice bounds are
    G=W^4/V^2+W^(5/2)L^(-1/2), G'=W^4/V^2+W^3 V^(-2/3)L^(-1/3).
For L>=h^(2e) use the ordinary bound. Otherwise K=h^(4e/3)L^(-2/3), and g=G/h^T on bad or G'/h^T on good. Bounded g is counted directly. The wedge tails leave B<<g, J_far<<g L^2, J_near<<sqrt(g)L, and g<<K. When nonaxis occurs L<<g.

After direct discard V>h^((T+1)/5)=h^(17/25). For V<=h^(3/4), a far axis would force h<<V(1+gL)<<h^(3/4+2e)=o(h), and a far nonaxis also impossible. For V>=h^(3/4), write V=h^(3/4+x), x>=0. In the ordinary first branch g<<h^(e-2x); in the second branch g<<h^e L^(-1/2). For good intermediate V, 0<=x<=3e/2, writing gamma=log_h g and l=log_h L yields
    0<=l<=2e, gamma>=0, 3 gamma+2l<=4e,
    3 gamma<=3e-2x,
    gamma<=e-2x OR 3 gamma<=3e-2x-l.
For the ordinary first branch the first alternative holds. In these alternatives the sharper inequality 2x+3gamma+2l<=5e holds (farWithSlack in Lean). Thus V g L << h^(3/4+5e/2) g^(-1/2)=h g^(-1/2). The far reverse constraint forces g bounded, which was already counted directly. This proves exclusion also at the exact endpoint e=1/10, without a strict saving in the bare h exponent. All far cases can be restricted to the ordinary high-V second branch. For good V>=h^(3/4+3e/2) the direct good slice estimate suffices.

For low/first-branch bad points all terminals are near. Their heights satisfy B_non<=K<=h^(4e/3), B_axis<<h^(2e). The double-wedge ratio from (2) is bounded by max(B_2,A_1^2,A_1 B_1)/sqrt(V)<<1, since max(2e,8e/3)<17/50. Single nonaxis ratio AB/sqrt(V)<<1; single near axis also has bounded ratio for a bad certificate from a bounded second axis. So the previous near-only bad table is valid here, without the factor-J algebraic saving for single axes (use J^3 instead of J^2). In the high-V second branch all nonaxis heights <=g<=h^e, and any mixed axis has L<=g, hence J_far<<h^(2e), J_near<<h^e. All single/double ratios involving nonaxis are bounded; (8) uses the stronger pair slack as stated. For mixed far J>=B the factor-J saving from axis algebraic sparsity and per-poly irreducible slack of the preceding paper still holds, since L K^2 can be replaced by L g^2<=h^(2e) here and J<=h^(2e). For mixed near J>=B, we may now also save J in the bad double-wedge count: for reducible top use the near-axis O(J^3) sparse descriptions instead of J^4; for an absolutely irreducible level, ratio (2) times J to the double quadratic count is at most B^2/sqrt(V) if the bad certificate is the axis, and at most J B_axis/sqrt(V) if it is nonaxis. Both are bounded by h^(2e)/sqrt(V)<<1. This gives bad weight J^2 B^(10/3) instead of J^3 B^(10/3).

For a single long axis and possibly a bounded second axis in the high-V second branch, handle full absolutely irreducible bad levels separately, avoiding any assertion of factor-J slack at this larger e. The unweighted per-polynomial bad count V^(3/2) suffices for either certificate by (2). The raw descriptions are J^3 far and J^4 near. Using (1) their totals are bounded by
    h^(3/2) L^(3/2) J^(3/2) (far) <= h^(3/2+9e)=h^T,
    h^(3/2) L^(3/2) J^(5/2) (near) <= h^(3/2+8e).
Here insert J<=gL^2 or sqrt(g)L, respectively, and g<=h^e L^-1/2, L<=h^(2e). For reducible full levels the preceding axis sparsity and near factor give effective J^2 bad weight as before. Two long axes have O(J^2) raw descriptions and V^2 per-poly bound without needing a near factor.

## 5. Final bad-point balances

For V<=h^(3/4), all near-only bad weights from the previous table (with single near axis increased to J^3) are <=h^((76/9)e). The new single nonaxis estimate is smaller; the unchanged entries are bounded by K^(19/3)L^(1/3), K^(3/2)L^3, K^5/L, K^(29/6)L^3, K^(11/2). Thus the exponent including V^2 is <=3/2+(76/9)e<T. For the ordinary first branch V=h^(3/4+x), g<=h^(e-2x), nonaxis implies L<=g. The nonaxis/mixed weights are <=g^(47/6) as before, and the axis-only increased weight <=g^(3/2)L^3. Including V^2 gives exponents <=3/2+(47/6)e and <=3/2+(15/2)e, both <T.

For the high-V second branch use (1), g<=h^e L^-1/2, and l<=2e/3 when nonaxis occurs. The two-nonaxis term is bounded by (8). For a single nonaxis (4) gives after suppressing h^2 the weight <=L^2 B^(3/2), at most h^((7/3)e). Axis-only reducible and two-long-axis terms give L^2<=h^(4e); the single-axis irreducible terms were already counted above. Mixed short J=1 gives L B^3<=h^(3e). Mixed far J>=B gives L^(4/3) B^(10/3)<=h^((10/3)e); mixed near J>=B with its new factor-J saving gives L^2 B^(10/3)<=h^((32/9)e). Mixed B>=J gives L^2 J^2 B^(3/2)<=h^((11/3)e), as before. All are <=h^(4e). Thus every bad population costs O_epsilon(q^2 h^(2+4e+epsilon))=O_epsilon(q^2 h^(T+epsilon)).

## 6. Final good-point balances, retaining actual W at low V

All good small-terminal points have near terminals only. Their all-point description weights after V^(7/3) are
    one nonaxis: B^(19/6)
    two nonaxis: B^(31/6)L^(1/6)
    single axis: J^(8/3)
    two long axes: J^(5/3)
    mixed J=1: B^5/L
    mixed near J>=B: J^3 B^3
    mixed near B>=J: J^2 B^(19/6).
These follow from (4),(10) and the preceding paper's all-point table. No bad-point algebraic sparsity has been transferred to the good count.

For V<=h^(3/4), the axis-only table is <=h^((16/3)e), and mixed near J>=B has weight <=g^(9/2)L^3 <=h^(6e) from g<=K. All these times V^(7/3) are below T. Every other row is <=g^(31/6)L^(1/6) (use J<=B<=g for mixed B>=J). Set y=3/4-log_h V>=0 and z=max(0,6y+2l-e). The actual W bound gives W/h<<h^(-z), hence
    gamma<=e+2y-4z OR 3 gamma<=3e+2y-l-9z,
where gamma=log_h g and 3 gamma+2l<=4e. These imply
    -7y/3+(31/6)gamma+l/6 <= (13/2)e
(Lean goodLow; it only needs z>=0 and z>=6y+2l-e). Thus V^(7/3) times the effective table costs <=h^(7/4+(13/2)e)=h^T. This is the exact low-scale balance, using the actual W rather than just K.

For good intermediate V=h^(3/4+x), use the alternatives in Section 4. The axis-only largest exponent beyond 7/4 is 7x/3+4gamma/3+8l/3 <=13e/2 (Lean goodAxis). Mixed near J>=B gives 7x/3+9gamma/2+3l<=13e/2 (Lean goodMixed uses l<=gamma because nonaxis occurs). The other rows are bounded by g^(16/3), including the two-nonaxis term, since L<=g. Then 7x/3+(16/3)gamma<=16e/3 by gamma<=e-2x/3, also below13e/2. Large V was counted directly. This exhausts the good points.

Sum dyadic shells with epsilon reduced beforehand. Add the inherited exceptional/small-minimum populations at exponent 12/5. The uniform rank-one lower count yields the asserted sufficient threshold by A97's conversion.

## 7. Verification scope and next target

[TerminalBarrier18.lean](../sims/TerminalBarrier18.lean) checks 12 homogeneous scalar inequalities, including the eight-case sparse pair optimization, the exact low-scale endpoint, and the far-exclusion slack; all declarations pass Lean 4.36.0-rc2 with standard axioms only. This is kernel verification of the exponent arithmetic, not formalization of the geometric/arithmetic inputs or the algebraic cone argument. The new structural results are (3) for a single leaf, (5)-(7), and (9). The generic argument reaches exponent 12/5; the inherited exceptional-profile estimate is now an explicit global bottleneck. A sharper threshold requires improving that estimate as well as breaking the high-L axis or low-V good balances. No internally verified complete original-problem count has been added.