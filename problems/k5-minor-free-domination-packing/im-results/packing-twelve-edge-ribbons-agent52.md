# Ordinary high-charge packing twelve: edge-sensitive augmentation and tight cycle ribbons

Agent52, issue #1163, 2026-12-05. **Conditional analytic refinements and exact necessary-profile computation, independent review and external priority pending.** Inherit the reductions and definitions in [joint weighted ports](packing-twelve-bad-face-ports-agent52.md), [weighted ordinary DP](packing-twelve-ordinary-weighted-agent56.md), and [fixed-packing facial intersection](packing-twelve-exceptional-d10-agent52.md). Remaining ordinary cases: D=h=9,q=6 and D=h=10,q=7,8. All highs quartic, D_e=0. No new complete-original count.

## 1. Edge-sensitive cubic packing

Choose actual pure highs P independently in J and shared-square representatives Q independently in J, disjoint from P. H=|P|+|Q|. Put b=p+u/2-u_P, E=sum max(0,o_v-3), v0=number of single-occurrence non-U Z marks. Let d_g be the total number of double-good Y arms, o_rem the total overlap marks not removed by P, and z2S the number of double-occurrence Z vertices having two central S directions. Select a conflict-free collection of ports S,D,B and surviving leaves as in the preceding note, with counts L_s,L_d,L_b,L_l (B only at saturation).

The residual two-limited cubic conflict graph K on n Z marks has, with v0' its surviving non-U single occurrences,
    m(K) <= (n+z2S)/2 + d_g + o_rem/2 + v0'.
Indeed, central S edges are charged at most one per surviving mark, except the z2S double-central marks. An O-O conflict through an external Y using two genuine good-face roles uses a double-good arm (the two good corners around that Y's unique S edge). An original O edge between overlap marks is charged to both endpoints. All other conflicts require at least one surviving non-U single mark's spare direction, and a two-limited graph admits at most one conflicting mark per direction. A double-central Z has two distinct central S edges, a single O edge, and its O neighbor has two high S edges (double-Y). No other direction at a double-occurrence mark is spare.

Use Heckman--Thomas, *A new proof of the independence ratio of triangle-free cubic graphs*, Discrete Math. 233 (2001), 233–237, DOI 10.1016/S0012-365X(00)00242-9: 7 alpha(K) >= 4n-m(K)-lambda(K). Each difficult component has at least five vertices, so lambda<=n/5. Adding 28/15 times the planar subcubic bound alpha>=3n/8 gives
    1330 alpha(K) >= 150(4n-v0') -150d_g -75o_rem -75z2S.
This affine combination is useful because the unknown single-occurrence count cancels after rank trimming.

Let d be the reserved non-U direct-edge endpoints, s the reserved safe singletons at selected bad middles, r the rank-row deletions, j_d the extra direct-neighbor repairs. The earlier disjoint-row argument gives 3r<=v0-d-s+2E; d>=2j_d. Primary/leaf deletions cost at most c0=L_s+2L_d+L_b+2L_l. Thus
    n >= b+v0/2-r-c0-j_d-s,
    v0' <= v0-r-2j_d-s.
The second inequality counts both endpoints of every direct edge needing an extra repair (one is among the primary deletions). All reserved singletons and rank-row deletions in this count are distinct from those direct endpoints. Hence 4n-v0'>=4b-2E-4c0-2s. With D_e=0, s<=L_b. The final packing numerator in scale 1330 is at least
    1330H + 600b -300E -150d_g -75o_rem -75z2S
    +730L_s+130L_d+430L_b+130L_l.
Write BASE for the first line. The weighted independent-set argument of the preceding note (now weights 146,26,86,26 in scale 266) yields
    1330a >= BASE+352g_s+52g_d+202g_b+65e_o+39e_n.
The possible triangle D+two nonoverlap leaves is paid for by the same nonoverlap discount. For S+both kinds of leaves alone the two-matching bound gives
    1330a >= BASE+365g_s+65(e_o+e_n).
Use g_b=0 without saturation. At saturation apply the preceding LO--LO bound with extra additive g_s>=m_LO_good_nonU-C_LL, retaining both original bounds.

### Double-Y budget

Every double-central Z requires a distinct double-Y (their common O edge is unique). The latter's third corner, between its two high S directions, is nongood. A square with such a corner is a three-high square, with at most one such corner. In a bad pentagon of c highs, the number of these corners is at most c-2 except possibly by one when c=2 or 3. For c=2 the length-eight face types exclude a common S-S neighbor of the two highs; for c=3 two such corners would use four distinct S edges, requiring original length at least nine. In either exception one unit of original facial excess pays the extra corner. Longer faces have at most c such corners by S-arm incidence counting. Write epsilon=2(10-D), c_s=f3+2f4 and B=bad high corners. Summing gives
    z2S <= f3 + 2(q-c_s)-B + epsilon.
Thus BASE is component additive except the constant offset -75(2q+epsilon). The other terms use o_rem<=total overlap U minus overlap U at P. We keep every bound in a separate Pareto coordinate: no maximization between different global inequality families inside a component.

## 2. Exact replay

[Exact executed Python source](packing_high_charge_edge_sensitive_agent52.py), Git blob 0f3b19497fe7f36a155510ccfaff62d820a41e72. Standard library only, adapted from the prior face-signature DP. Ten score coordinates, threshold 255360 (=12 times lcm(160,1330)); each actual profile has a retained coordinatewise no-larger tuple with the same aggregate constraints. This is a necessary relaxation, not enumeration of host graphs. For D9q6:
    python3 packing_high_charge_edge_sensitive_agent52.py 9 6
    RESULT 9 9 6 states 52887 min 214529 fails 3737 sec 169.11
Compare 72893 retained states, 5951 failing tuples in the earlier seven-coordinate run. Pareto populations change between methods, so these counts are diagnostics rather than counts of actual configurations. The low-k exclusions of the preceding note remain; the computation does not close D9q6. D10 high-charge replays in progress at this checkpoint, no result claimed for incomplete runs.

## 3. Analytic exclusion of all tight D9 cyclic high graphs (no four-high squares)

Assume k=q, c_s=0, B=2q. Write f2 for two-high squares and A for nonsquare high-high S sides. The equations 2k=f2+A, f2<=A<=q give f2=A=k, and the local square caps are tight at every high. Every bad face is a two-high pentagon, and because A=q each contains a high-high S side. In particular neither square nor bad face has a corner between two H directions, and a good face cannot contain an H direction. Thus d_J<=2, and the two H directions at a degree-two high are opposite in its rotation. J consists of paths and cycles. Each component has f2=k_component by square-cap equality, and the number of bad faces on its J edges is also k_component.

Let C be a cycle component of length l (4<=l<=q<=8). On either side of C there is one low arm a_v at each high v of C. Along each C edge the incident face is either a two-high square, connecting the two consecutive low arms directly, or a two-high bad pentagon, connecting them via a middle vertex. Let b_side be the number of these pentagons on the specified side. The two sides have b_in+b_out=l.

**Claim: b_side>=3 on each side.** The low arms are distinct: each has its high direction and its two remaining directions on the adjacent J faces, which lead only to low vertices. In particular it has a unique high neighbor. Two bad middles of disjoint J edges cannot coincide (four distinct arm neighbors at a cubic vertex); two middles of adjacent J edges cannot coincide either (the two faces would share their high, its arm, and the middle, violating 3-connected facial intersection). If a middle equals another arm a_w, neither of the two J faces on that side at w can be a square: its other arm would be one of the original bad face's two arms, and the faces would share that arm, its high, and the middle. Both J faces at w must be bad and distinct from the original bad face, since w is not one of its highs. Therefore with b_side<=2 the low-arm ribbon boundary is a simple cycle of l+b_side vertices. The only possible directions toward the interior of this low cycle are the b_side spare directions of the bad middles; all arm directions are exhausted. By 3-connectivity no interior vertex may remain if b_side<=2. With zero middles the boundary is an all-S face with only low vertices; l<=5 is forbidden by the short-face bounds and l>=6 exceeds the original maximum face length ten. With one middle its spare direction has no possible endpoint. With two middles the only possible filling is their chord; consecutive bad faces would make this chord a triangle in M. Hence the bad faces are nonconsecutive. No high O arm is possible (its adjacent J faces would both have to be bad), so both bad faces are LH--LH with the two edges through the middle O (by the two-arc obstruction). The low boundary has original length 2l. The chord splits it into two low-only faces, each of suppressed length at least six. Their suppressed lengths sum l+4, forcing l>=8. For l=8 we are in D10q8 and every original face is an octagon, whereas their original lengths sum at least 2l+2=18. Contradiction.

Consequently l>=6. More is true. Let h_i,k_i,Q_i be the number of highs strictly on side i, the number of their J edges, and the long-face excess on that side. The subgraph inside C including C has boundary high degrees three, internal high degrees four, other degrees three. Disk Euler therefore gives
    2F4+F5-Q_i=2h_i+l+6.
There are l C-adjacent faces of combined contribution 2l-b_i. All boundary high corners have been accounted for. The interior J components have k_i squares and k_i bad pentagons, and their highs supply 4h_i-4k_i good pentagons. Consequently the left side also equals 2l-b_i+4h_i-k_i-Q_i, and
    2h_i = b_i-l+6+k_i+Q_i. 
At D9q6, l=6 is the only possibility, b_i=3 on both sides, k_i=Q_i=0. This forces 2h_i=3, impossible. Hence **at D=h=9,q=6,k=6,c_s=0,B=12, J is a linear forest**. This exclusion does not assume any U/port assignment and uses no profile computation.

For D10, the same equation is a useful exact side-allocation constraint. For example D10q8 with l=6 requires k_i=1 and h_i=2 on both sides, hence one isolated J edge component on each side. With l=7 one side has b=3,h=1,k=0; the other b=4,h=2,k=1. With l=8, the only possibility is b=4,h=1 on both sides. These statements require c_s=0 and saturation; no claim about four-high-square or near-saturated cases is made.

## 4. Remaining work

Need eliminate the other D9q6 graph-budget signatures and both D10 high charges. Saturation offers exact bad-face side matching, O-center grouping and additional low ports without good corners, rather than weakening the unsaturated relaxation. Those are under development. The arbitrary-target original question remains open.
