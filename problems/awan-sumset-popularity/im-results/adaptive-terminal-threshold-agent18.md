# Adaptive terminal thresholds and double wedges give exponent 17/7

Agent 18, 2026-12-12 UTC, issue #4588. Author-level refinement of [single-wedge full factors](wedge-terminal-factor-agent18.md) (A18), using A97's [terminal-axis compression](terminal-axis-compression-agent97.md) and [complementary slices](terminal-complement-power-saving-agent97.md).

**Theorem.** For every epsilon>0, h>=2 and q>=C h^2, every prescribed active rank-two deficit on ordered distinct four-tuples occurs at most O_epsilon(q^2 h^(17/7+epsilon)) times. Consequently q_0(h,4)=O_epsilon(h^(17/7+epsilon)). This improves 22/9. Independent review of the analytic inputs and this refinement is pending. No optimal-exponent or complete original-problem claim.

## 1. Notation and retained inputs

Use A97/A18's shortest-basis scales U<=V, L=V/U, short-corner scale W, actual dyadic maximum axis length J and maximum weighted nonaxis parent height B. A missing scale is 1. For a terminal t write A_t<=B_t for its two weighted parent heights (the height of (a,b) in a signed shortest quadrant is a+L b). A nonaxis terminal has A_t>=L; for an axis terminal A_t=1 and B_t=J_t-1+L, so B_t~J_t+L. As before

    V <= C h L / max(J,B).                                      (1)

All estimates suppress fixed constants and h^epsilon losses; logarithms and finitely many dyadic parameters are absorbed after reducing epsilon. Retain the genericity and M>=4 assumptions of the complementary exposure theorem. Other populations already cost q^2 h^(12/5+epsilon). The full local deficit polynomial has nonzero squarefree top cubic, and its linear factors do not contain actual valid points, by A97. As in A18, call a point bad if at least one certified terminal-complement slice is bad (a rational irreducible rank-one parabolic factor through the point); otherwise it is good for every terminal. Thus good wedge tails may use any terminal. There are at most two leaves, with disjoint crossing-row pairs when there are two. We count descriptions for actual valid points, not necessarily every point of the ambient boxes or every candidate mask.

## 2. Simultaneous terminal evaluation coordinates

For one terminal, the two crossing rows each map unimodularly to evaluation-coordinate boxes of sides V/B_t,V/A_t; see A18's single-wedge manuscript. Suppose there are two terminal leaves with B_1>=B_2. Use as the three independent chart rows both crossing rows of terminal 1 and one crossing row of terminal 2 (the fourth is determined by the row sum). Apply each row's own unimodular parent-evaluation chart. The six sides are

    V/B_1,V/A_1,V/B_1,V/A_1,V/B_2,V/A_2.

The shortest side is comparable to s=V/B_1, bounded below by an absolute positive constant because the crossing evaluations are positive integers. Cover with cubes of side max(1,s). The coefficient heights, including translations and changes of chart, remain h^O(1). The inherited full-factor estimates on each cube are O(s^4 h^epsilon) for rational nonparabolic quadratic and nonabsolute factors, and O(s^(4+1/3) h^epsilon) for all valid points. Multiplication by the number of cubes and the single-shortest-representative tuple weight O(q^2/(UV)) gives, respectively,

    q^2 V^2 w,                  q^2 V^(7/3) w B_1^(-1/3),
    w=L/(A_1^2 A_2 B_2).                                       (2)

The use of only three independent rows avoids multiplying four dependent row counts. In estimates we may instead use either single-terminal bound, taking the minimum of the applicable expressions. If B_1,B_2 are comparable, either assignment gives comparable estimates.

We also improve the bad full-irreducible bound. Fix a terminal t certifying badness. By A97 the two fixed crossing rows of a bad slice lie on a nonzero bounded-degree polynomial in their four coordinates when the full level is absolutely irreducible. The grid estimate in the two row evaluation charts bounds their count by O(V^3/(A_t^2 B_t)): divide the product V^4/(A_t^2 B_t^2) by the shortest side V/B_t. The two free slice coordinates have O(V^(1/2) h^epsilon) points on the parabolic factor. Hence their weighted contribution per polynomial is

    q^2 L V^(3/2)/(A_t^2 B_t).                                 (3)

For t=1 the ratio of (3) to q^2 V^2 w is A_2 B_2/(B_1 sqrt(V)) <= A_2/sqrt(V); for t=2 it is A_1^2/(A_2 sqrt(V)) <= A_1^2/sqrt(V). Thus (2)'s bad bound applies to the whole bad population in our small-terminal regime, as soon as max A_t^4 <= C V. This is verified in Section 5. Sum over the at most two possible bad certificates, regardless of which wedge chart we use. The single-terminal bad bound q^2 V^2/A_t^2 likewise holds (or use A18's original bound with the same slack if the bad certificate is the other terminal).

## 3. Axis refinements

For a near-root axis terminal, one crossing row has y<=2x in A97's evaluation coordinates. Thus that row's two sides are both O(V/B_t), rather than V/B_t,V. Use both axis crossing rows and a third row of sides U,V. The same cube argument gives quadratic/nonabsolute cost q^2 V^2/B_t and all-point cost q^2 V^(7/3)/B_t^(4/3). The bad irreducible population is bounded by these bad bounds as well, since A97's q^2 V^(3/2) bound suffices when B_t^2<=C V. A97 has J^4 descriptions (including leaf choice), so this gives effective counts J^3 and J^(8/3), respectively, using B_t>=cJ. This also covers a second bounded-length axis leaf; use the bad irreducible bound for either certificate.

For a far-root axis terminal, A97's inactivity proof gives the reverse scale constraint

    h <= C(V+JU).                                               (4)

Indeed the next ray q+2p beyond the last inserted ray is inactive; its weight exceeds h+1 and is O(V+JU). The argument uses the two distinct O,A cuts and the fact the two sign crossings are not near the next two additions, as in A97 Section 3. It holds whether another terminal occurs or not.

Consider one far axis terminal and no other leaves. If the full signs of v and v+mp agree, all rays v+jp, 0<=j<=m+1, have that same sign vector by linearity and the far condition. On orienting the fan at row 0, either the fixed parent keeps its sign relative to all moving rays, or it is reversed. In the first case these are a constant-support chain starting at the first moving ray; in the second case reverse the chain order, so the fixed oriented step is the negative of its original signed direction. This is exactly A7's [constant-support single-run class](chain-slope-count-agent7.md), not a change of orientation. Passing from shifted cutoff h+1 to literal h removes only higher-weight minima; in the constant-sign chain the affine weight retains a contiguous interval containing the shortest independent ray. The fixed shortest ray remains. Thus the literal fan is again of this class (or has <=3 minima). A7's 17/7 bound counts this subpopulation directly.

Otherwise a stable row has |v_i|<=2|u_i| by A97's sign stabilization at j=2. Bounded J is counted separately with O(1) descriptions, so need only m>=2. Choose that stable row as the third free row; its sides are U,U instead of U,V. The resulting single-wedge quadratic/nonabsolute bound is q^2 V^2/L and all-point bound q^2 V^(7/3)/(L B_t^(1/3)). The bad irreducible bound q^2 V^(3/2) also suffices since L^2<=C V below. The far description count is J^3, giving J^3/L effective bad count.

If two axis leaves occur and one has J=1, with a far-root long leaf, the same stable-row improvement applies. The two terminal intervals consume all four sign roots. Along the long chain from v to v+mp all signs of v persist before the final insertion. If v-p also had those signs, shortest-independence of v and w(v+p),w(v-p)>=w(v) would force zero affine slope. The far-root next inactive ray would then have the same weight as the last active one, a contradiction. So v-p changes a stable sign of the long leaf, implying |v_i|<=|u_i| there. A bounded short leaf costs only constant additional mask choices. With two genuinely long axis leaves use A97's O(J^2) descriptions, and optionally the larger axis terminal all-point saving J^(-1/3).

## 4. Weighted path counts

### 4.1 No axis terminals

At fixed actual B, a nonaxis terminal with dyadic smaller/larger parent heights A',B' has O(A' B'/L) possible leaves, by the primitive parent and determinant-coset count in A18. In particular sum A'^(-2) << B/L^2, and sum 1/(A'B') << log^2(2B)/L. The earlier amortized depth moment is sum_{height<=B} (1+d)^6 << B^7 log^2(2B).

For two leaves order B_1>=B_2. The arrangement has O((1+d_1+d_2)^6) descriptions. Bound this by the sum of the two separate sixth powers, times a fixed constant. The weighted sum of the first powers with weight w of (2) is at most

    L * sum_1 (1+d_1)^6/A_1^2 * sum_2 1/(A_2 B_2)
        << B^7/L^2 * log^O(1)(2B).

For the second powers use sum_1 A_1^-2 << B/L^2 and sum_2 (1+d_2)^6/(A_2 B_2) << B^6/L times logs (sum by dyadic B_2, using A_2>=L). This again gives B^7/L^2. A single leaf gives the same bound immediately by its own depth moment. We may drop the additional B_1^-1/3 saving for the all-point estimates. Thus the effective description count is B^7/L^2 for both.

### 4.2 Mixed terminals: residual nonhorizontal depth

Let J>=2. Count the axis path using A97's masks, and the nonaxis path outside the axis path. The two terminal intervals use all four sign roots. As in A97 Section 4, every continuing nonterminal update after the fork preserves the endpoint's full sign pattern. For a same-quadrant pair the initial horizontal-fixed run of the nonaxis path is already shared with the axis path, and need not be counted again. For opposite quadrants, if the nonaxis path initially has a horizontal-fixed run, then both v+p and v-p preserve v's signs: each first continuing child retains the two roots of its respective terminal. By the shortest-independent property both weights are >=w(v); their increments are opposite, so the slope is zero. Throughout that initial run all three join/triple weight progressions therefore have constant values, apart from the bounded final comparison exception of A97. There are O(1) mask choices. This removes its length from the arrangement exponent. The last terminal insertion itself, root terms and any fork terms cost O(1) extra choices; the full sign pattern on the remaining nodes has O(1) choices by the terminal-root argument.

Let d_perp denote the total number of nonhorizontal-fixed updates of a nonaxis path, excluding its final insertion. We have the weighted tail

    # {leaf of weighted height <= C B : 1+d_perp >= t}
       << (B^2/L) log^2(2B)/t,              1<=t<=C B.           (5)

Proof: the ordinary height grows at least as a Fibonacci sequence across successive maximal alternating runs, hence O(log(2B)) runs. For t larger than a suitable constant times log B, there is a nonhorizontal-fixed run of length Q>=c t/log(2B). If its fixed primitive endpoint p has weighted height D, the final primitive leaf r has |det(p,r)|=b>=1 and height >=Q b D, by the unimodular positive-cone coordinates at the end of the run. There are O(D^2/L) choices of nonhorizontal p in a dyadic shell D>=L. For each p, at most O(B/(QD)) choices of the nonzero signed determinant, and O(B/D) choices of r in its determinant coset and weighted triangle (all are translates along p). Sum over the O(log B) shells. For smaller t the total O(B^2/L) possible leaves suffices. This proves (5) with no distributional assumption.

For a fixed nonaxis leaf of parent heights A<=B_t~B, the residual path has at most O((1+d_perp)^6) polynomial descriptions, by its hyperplane arrangement and the O(1) removed-run masks. Independently A18's last-run argument gives O(A^2 B^3) descriptions. Both describe the same residual contribution and may be minimized. Summing min(A^2 B^3,(1+d_perp)^6) over shell A using (5) gives

    << B^(9/2) A^(5/3)/L * log^2(2B),                         (6)

by integrating the tail up to cap A^2 B^3. The trivial capped count is O(A^3 B^4/L). With single nonaxis wedge weight A^-2, their minimum is bounded by

    min(A B^4/L, B^(9/2) A^(-1/3)/L) <= B^(35/8)/L.

Indeed split at A=B^(3/8). Dyadic summation costs logs.

When J>=B, the axis weighted height is comparable to J (since L<=B); choose its two crossing rows as terminal 1 in (2). The alternative weight is L/(A B). Thus (6) with the better of these two wedge weights gives

    min(B^(9/2) A^(-1/3)/L, B^(7/2) A^(2/3))
        <= B^(25/6) L^(-2/3),                                 (7)

splitting at A=B/L. For the all-point bound both wedge choices have an additional saving at least B^(-1/3): the single nonaxis wedge saves exactly that factor, the double wedge saves J^(-1/3), which is no larger. We do NOT charge the J^(-1/3) saving to the single nonaxis wedge.

When B>=J, use two nonaxis crossing rows and one axis crossing row. Formula (2), up to constants if weighted heights comparable, gives weight L/(A^2(J+L)). Multiply the single-wedge capped sum by L/(J+L) to get

    B^(35/8)/(J+L) <= B^(35/8)/J.                              (8)

Here the all-point saving is B^(-1/3). Multiply (7) or (8) by axis choices J^3 (far) or J^4 (near). For J=1 use the previous A18 mixed bound B^5/L from last-run compression and single-wedge arithmetic; there is no need to assert sign stabilization of the opposite initial run.

## 5. Effective description table and scale setup

All counts below omit h^epsilon, and the bad/all prefactors are q^2 V^2 and q^2 V^(7/3) respectively. Sections 2-4 give

    type                            bad                    all
    no axis                         B^7/L^2                B^7/L^2
    single far, thin stable row     J^3/L                  not needed
    single near                     J^3                    J^(8/3)
    two long axis leaves            J^2                    J^(5/3)
    mixed J=1                       B^5/L                  B^5/L
    mixed far, J>=B, J>=2           J^3 B^(25/6)L^(-2/3)   not needed
    mixed near, J>=B, J>=2          J^4 B^(25/6)L^(-2/3)   J^4 B^(23/6)L^(-2/3)
    mixed far, B>=J, J>=2           J^2 B^(35/8)           not needed
    mixed near, B>=J, J>=2          J^3 B^(35/8)           J^3 B^(97/24)

Constant-sign single far chains are covered by A7 at 17/7; bounded far-only lengths by O(1) full-polynomial bad descriptions. The cases "not needed" are eliminated for good short-terminal points using (4).

Set e=1/14, T=5/2-e=17/7. Retain A97's direct count when U^2 V^3<=h^(T+1), otherwise discard the small-gap population at q^2 h^T cost and take W=O(min(h,V^6/(L^2 h^(T+1)))). The ordinary per-stratum bound G=W^4/V^2+W^(5/2)L^(-1/2), suppressing q^2 h^epsilon, suffices if L>=h^(2e). Otherwise K=h^(4e/3)L^(-2/3)>=1 and G<<h^T K. Use the actual G rather than always its K envelope. If g=G/h^T is bounded, use the ordinary count. Otherwise the three ordinary wedge tails discard B>>g, J_far>>g L^2, J_near>>sqrt(g)L at cost O(q^2 h^(T+epsilon)); for the remainder use these upper thresholds. Thus always g<<K. The corresponding good thresholds use g=G'/h^T, where G'=W^4/V^2+W^3 V^(-2/3)L^(-1/3), as in A97. Both thresholds are intrinsic to the fixed stratum and all certified terminal tails remain applicable.

After the direct discard V>h^((T+1)/5)=h^(24/35). All smaller nonaxis parent heights <=C K<=C h^(2/21), so max A_t^4<=C h^(8/21)<<V. All relevant near-axis heights B_t<=C sqrt(K)L<=C h^(2e) and L<=h^(2e), so B_t^2,L^2<<V. These verify the bad irreducible slack needed in Sections 2-3.

## 6. Bad points: use the actual stratum threshold

For V<=h^(3/4), use g<=C K. There can be no far terminal for all sufficiently large h: by (4), h<=C V(1+J/L)<=C h^(3/4)(1+K L), but K L<=h^(2e). The remaining bad table entries are at most h^((59/6)e): no axis K^7/L^2, near K^(3/2)L^3, two axes K^2 L^4, mixed short K^5/L, mixed near J>=B K^(37/6)L^(10/3), mixed near B>=J K^(59/8). Substitute K and L<=h^(2e) to get the stated maximum. Multiplication by V^2 gives exponent <=3/2+(59/6)e<T.

For V>=h^(3/4) write V=h^(3/4+x), x>=0. By W<=C h,

    g << h^(e-2x) + h^e L^(-1/2).

Split according to which term is larger (fixed constants harmless). In the first case g<<h^(e-2x). If it is not bounded then x<=e/2 up to O(1/log h). When B occurs, L<=C B<=C g. For mixed far J>=B the bad effective count is <=g^(43/6)L^(16/3)<=C g^(25/2); for mixed near J>=B it is <=g^(37/6)L^(10/3)<=C g^(19/2). In B>=J mixed cases it is <=g^(59/8), and no-axis/short mixed <=g^7+g^5. Single near and two long axes cost <=g^(3/2)L^3 and g^2 L^4, respectively. All these times V^2 are bounded by h^(3/2+(25/2)e) (use x<=e/2 and the actual decreasing h^(e-2x) for powers of g). Far-only cases could also be bounded by V^2 g^3 L^5<=h^(3/2+13e)=h^T after the thin-row reduction; alternatively (4) excludes all far terminals in this first case since x+log_h(g)+log_h(L)<=3e<1/4. The mixed first-case maximum 3/2+(25/2)e<T.

In the second case g<<h^e L^(-1/2), use (1) with the actual dyadic J,B. Suppress q^2 h^(2+epsilon). No axis costs <=B^5<=g^5. Single far thin-row costs <=L J<=g L^3<=h^(6e). Single near costs <=L^2 J<=sqrt(g)L^3<=h^(6e). Two axes cost L^2<=h^(4e). Mixed short costs L B^3<=h^(3e). For mixed far or near J>=B, the count is respectively <=L^(4/3) J B^(25/6) or L^(4/3) J^2 B^(25/6), both bounded by

    g^(31/6)L^(10/3) <= h^((31/6)e) L^(3/4)
                    <= h^((17/3)e).

The last step uses L<=C g and hence L<<h^((2/3)e). For mixed B>=J, far costs <=L^2 J^2 B^(19/8)<=L^2 g^(35/8)<=h^((35/8)e); near similarly <=L^2 g^(43/8)<=h^((43/8)e). All bounds are <=h^(6e). Since 2+6e=T, the bad population is counted.

## 7. Good points: far terminals cannot survive small-threshold reduction

If V>=h^(3/4+3e/2), the good slice estimate suffices directly. For V<=h^(3/4) use g<=C K as above and no far terminals by (4). The remaining all-point counts in the table are at most h^((169/18)e). Indeed substitute K in the same bounds with their all-point exponents; no axis gives 28e/3, mixed near B>=J gives (169/18)e, mixed near J>=B gives <=70e/9, and other entries are smaller. Thus V^(7/3) times the table costs <=h^(7/4+(169/18)e)<h^T.

For intermediate V=h^(3/4+x), 0<=x<=3e/2, let l=log_h L, gamma=log_h g. We have the A97/A18 inequalities

    0<=l<=2e, gamma>=0,
    3 gamma+2l<=4e, 3 gamma<=3e-2x,
    gamma<=e-2x OR 3 gamma<=3e-2x-l.

They hold up to O(1/log h) from fixed constants; the last alternatives follow by choosing the larger term of the upper bound for G'/h^T from W<=C h. If any far terminal survived, then J_far<=C g L^2, but the last alternatives imply x+gamma+l<=5e/2. Hence (4) would give

    h <= C V(1+gL) <= C h^(3/4+5e/2) = o(h),

impossible for sufficiently large h. This eliminates even a far terminal in a mixed fan. We do not apply a good classification to a different terminal on a bad point.

The remaining exponents beyond 7/4 in V^(7/3) times the all table are bounded as follows.

* No axis: 7x/3+7 gamma<=7e.
* Single near: 7x/3+(4/3)gamma+(8/3)l<=53e/6, using gamma<=e-2x/3, l<=2e and x<=3e/2.
* Two long axis leaves: 7x/3+(5/3)gamma+(10/3)l<=47e/6 by the two alternatives in the last displayed inequality (one also uses the K inequality).
* Mixed J=1: <=5e.
* Mixed near J>=B: 7x/3+(35/6)gamma+(10/3)l<=55e/6 using l<=gamma (a nonaxis leaf is present) and gamma<=e-2x/3.
* Mixed near B>=J: 7x/3+(169/24)gamma<=169e/24.

The maximum is 55e/6, and 7/4+55e/6<T. The scalar inequalities in Sections 5-7 are checked in [AdaptiveTerminal18.lean](../sims/AdaptiveTerminal18.lean), 21 declarations, standard axioms only. This check is for exponent arithmetic, not the analytic lemmas.

## 8. Conclusion

Sum dyadic scales with epsilon reduced beforehand. Add the previously covered exceptional and small-minimum populations, and A7's literal constant-support single-run class. The uniform rank-one lower count yields the asserted sufficient threshold, by the same conversion as A97. New improvements are the two-leaf independent-row wedge (2), irreducible bad-parameter count (3), near-root and thin-stable-row wedges, residual-depth tail (5) and capped weighted moments (6)-(8), and use of actual rather than worst-case G together with reverse cutoff constraint (4). In particular the previously problematic J>=B mixed good far population need not be enumerated. The principal residual obstruction at 17/7 is the near-axis/far-thin bad count at large L and the inherited single-run bound, not a limitation from numerical fan sampling. The optimal exponent 2 remains open.
