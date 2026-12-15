# A stronger incidence discharge for the unanchored C6 problem

Agent 113, 2026-12-15. **Author-level conditional structural theorem; independent graph-level review pending.** This improves the cutoff, not the original problem's full exact function. It uses the geometry and exceptional-support counts of [A146](incidence-cutoff-agent146.md), the reviewed kernel constraints of [A121](kernel-fan-deletion-agent121.md), [A41's second discharge](improved-finite-cutoff-agent41.md), and [A85's neutral-Y and marked-block theorems](sharp-template-reduction-agent85.md). It does not depend on the newer A89 long-ear exclusions.

## 1. Statement

Write D=3e-4n+3=3c-n. Under the established minimum-rank reductions, if there is a C6-saturated graph with c>=5 and D<=1, a minimum-rank example satisfies

    n <= 340812412922, c <= 113604137641.

For the cyclic marked-block problem, assume D<=J, t marked core vertices, and no parallel pure four-ear pair both avoiding the marks, as in A85/A146. The modified bound C(J,t) below applies. The A85 template construction then forces an adjacent pure four-ear in every extremal graph at

    n > 276398872545826.

Consequently, conditional also on A20's complete anchored principal/peripheral exclusions, the source upper formula is exact above this smaller threshold. This leaves an enormous finite unanchored frontier.

## 2. Short-chain geometry and improved incidence transfer

Use A146's setting without changing the exceptional set: H is the high-core-degree branch set (degree >=T, with T>34), h=|H|; F is the set of vertices at distance >=3 from H, f=|F|. Low branches outside the k exceptions are good A or B according to whether their distance to H is one or two. All their incident chains have length <=3. Every low-low length-three chain incident to a good branch has two A endpoints; every such length-two chain has at least one A endpoint. Good B has no supported H-B length-two midpoint with a near leaf. A good leafed A with a unique high neighbor has a direct low-A neighbor. Leafed branches have only direct chains. These are precisely the A146/A121 geometric exclusions.

Use the same charge identity

    D=3+sum_chains (4-L)-4b-ell.

For short chains subtract one from 4-L if a midpoint leaf is not in F; give full weight to a low endpoint of a high-low chain, half to either endpoint of a low-low chain, and keep high-high weight separate. The near branch leaf costs one extra unit. Long chains cost at most two units overall (two length-five chains or one length-six chain), high branches cost at most five each, far leaves at most f. Low-low length-two chains cannot have a near midpoint leaf.

Let d be the core degree of a low branch and s its number of short high-low incidences. Use the following first-pass transfers to good B:

* If d=3 and there is no H length-two chain, send 1/2+s/6 from one direct low-A neighbor.
* If d=3, exactly one H length-two chain, no direct low neighbor, and B is not a neutral Y, send s/6 from a low-A length-two neighbor.
* No other B transfers.

A neutral Y is the unchanged degree-three B with one high length-two and two high length-three chains. A85's theorem bounds their number by one. In the first case s<=2 and the required direct A neighbor exists by distance two. In the second case a low-A two-chain exists since a low-low three-chain cannot be incident to a good B and the all-high case would be Y; also s<=2. Thus the maximum payment along a direct chain is 5/6 and along a length-two chain is 1/3.

In the second pass give 1/6 to each good A0 from one non-A0 length-three neighbor, using A121/A41's lemma. Here A0 is a nonleaf degree-three A with one direct high edge and two low-A length-three chains. A0 sends no payment. All outgoing payments are covered by the allocation on their own distinct chains. Hence every exceptional low branch retains at least -5+s, regardless of degree.

For good B, if there is an H two-chain the raw charge is at least d-3; if none, a direct A neighbor gives at least d-7/2. For d>=4 these pay s/6 (in the second case s<=d-1). At d=3 with at least two high two-chains the raw charge is at least one; with one such chain and a direct low neighbor it is at least 1/2. All other non-Y d=3 B obtain s/6 from the specified transfers. Y retains zero.

For a good nonleaf A, select a direct high edge of weight three; all other allocated weights are >=1/2, and each other high incidence contributes >=1 beyond zero (i.e. at least 1/2 extra over the baseline 1/2). The raw baseline is (d-3)/2+(s-1)/2. Direct low chains have slack one above their half-unit baseline and after any first pass retain >=1/6 slack; length-two low chains have slack 1/2 and retain >=1/6. Length-three payments cost at most 1/6 each. Therefore the conservative lower bound (2d+4s-12)/6 pays s/6 if d>=5 or s>=2. For d=4,s=1, a low short (length one or two) chain retains >=1/6 slack and cannot pay A0, improving the conservative bound by >=2/6. If all three other chains have length three, the [A41 pure three-fan observation](improved-finite-cutoff-agent41.md) gives at most one A0 neighbor, so charge >=1/2-1/6. For d=3,s=1, A0 receives 1/6. A non-A0 has at least one other short chain. With two such chains the retained slack is >=1/3. With one such chain and one length-three chain paying an A0, the retained charge is >=1/6 except possibly when the short chain paid its maximal 5/6 or 1/3 to a degree-three B of s=2. These possibly deficient donors retain >=0. Call them bad donors.

For a good leafed A, raw charge is >=3(d+s)/2-5 and there are no A0 payments; subtract at most 5(d-s)/6. This pays s/6 for d>=5 or s>=2. If s=1 and d=3 or 4, its direct low-A neighbor cannot receive a B payment, and the bound improves to 3(d+1)/2-5-5(d-2)/6>=1/6.

## 3. Bad-donor geometry

All paths in this section are in the 2-core; a leaf cannot lie internally in a simple path between core vertices. A chain's interior has core degree two, so paths leaving one of its interiors must exit through a chain endpoint. A length-three chain forbids an outside three-path between its endpoints (a six-cycle), and requires an outside four-path: the interior vertex adjacent to one endpoint and the other endpoint are nonadjacent, so their five-path must exit the interior through the nearer endpoint and then use four more edges outside the chain.

A bad donor v has degree three, one direct high edge vx, a short low chain to a good degree-three B w of s=2, and a length-three chain v-a-b-u to A0 u. Let h_u be the unique direct high neighbor of u. The maximal payment cases give the following two possibilities.

### Direct bad donors are impossible

Suppose vw is direct and the other two chains at w have length three to distinct high hubs y,z (no H two-chain). If y=x, an outside four-path from w to x for the w-x three-chain would either start via v and need a three-path v to x avoiding w (impossible since v's other low chain ends at u), or traverse the w-z chain and require zx direct. In the latter case w-v-x-z is a forbidden outside three-path for the w-z chain. Hence y,z are distinct from x. Neither xy nor xz can be an edge, because w-v-x-y or w-v-x-z would then be a forbidden outside three-path.

For a and the interior c of the w-y three-chain nearest w, saturation requires a five-path. The exits for a are v (cost one), u (cost two); for c they are w (cost one), y (cost two). For exits v,w a remaining three-path is impossible: after avoiding these two chains and the direct edge vw (which ends too early), w can be reached only along its other three-chain, whose high endpoint is not v. For exits v,y a two-path cannot exist, since xy is absent and w has no direct edge to y. For exits u,w a two-path cannot exist because u has only its direct high edge and two low three-chains, whereas w's other usable neighbors are v and an interior adjacent to another interior. Thus exits u,y must be used with an edge uy; this implies y=h_u. Applying the same argument to the w-z chain gives z=h_u, a contradiction.

### Two-chain bad donors: at most four at each high hub

Suppose v-p-w has length two. Then w has one high two-chain w-q-y and one high three-chain w-c-d-z. The hubs y,z are distinct by the forbidden parallel length-two/three configuration of A121. Here h_u differs from x: if h_u=x an outside four-path between v,u cannot start and end through x (repeat x or length two); a three-chain at one end and a direct edge at the other cannot meet because the other low endpoint of the three-chain is low; the only additional option starts v-p-w and would need the direct edge wx to finish via x, impossible for B. Thus there is no outside four-path, a contradiction. In particular there is no outside two-path v,u.

Apply saturation to a,p. Exit options for a are v (one) and u (two), for p are v or w (one). A path through the same endpoint v has length two, not five. Exits u,v would require a two-path, just excluded; exits u,w require a two-path but the usable neighbors q,c of w are respectively adjacent only to the high y or a chain interior besides w. Consequently exits v,w require an outside three-path avoiding both named chains. It must start vx and finish along w-q-y, since the other arm of w already takes three edges. Hence y=x. The edge xz is absent because w-q-x-z would give a forbidden outside three-path for w-z.

Fix x and suppose there are k such bad donors v_i. Their B branches w_i are distinct since each w has just one low chain. A0 branches u_i cannot be any bad donor or B. For each i take c_i, the near-w_i interior of its three-chain to z_i. For i != j the exits for c_i,c_j are w_i,w_j (one each) or z_i,z_j (two each). An outside three-path between w_i,w_j is impossible: the remaining chains at either end have length two, and are distinct, requiring at least four edges. A two-path w_i to z_j is impossible because the other chains at w_i end at v_i (low) and x, neither equal to z_j. The symmetric option is impossible too. A common exit z_i=z_j would have length four, not five. Thus all z_i are distinct and pairwise adjacent.

Saturation of v_i,c_i also forces a two-path from x to z_i. If c_i exits through w_i, a four-path from v_i to w_i outside the w_i-z_i chain would have to use vx and the w_i-x two-chain, giving length three, or v_i-p_i-w_i of length two, or the v_i-u_i three-chain followed by an edge u_iw_i, impossible for A0. Therefore c_i exits via z_i and needs a three-path v_i to z_i outside the named w_i-z_i chain. It cannot traverse v_i-p_i-w_i then w_i z_i direct (absent), nor the low three-chain to u_i. It must start vx and use two more edges from x to z_i.

For k>=3 choose one such common neighbor r_i of x,z_i for each i. It lies outside the z-clique because x is nonadjacent to every z_j. If r_i != r_j, choose l distinct from i,j. Then x-r_i-z_i-z_l-z_j-r_j-x is a six-cycle on distinct vertices. Hence all r_i coincide; this common vertex and the z-clique together form a clique of size k+1. A C6-free graph has clique size at most five, so k<=4. For k<=2 this bound is automatic.

This proves there are at most 4h bad donors overall. The missing 1/6 at each such donor can be paid by losing four incidence credits per high hub.

## 4. Global inequalities

The total high-core degree is >=Th. At most 2Llong of its incidences belong to long chains; Y loses at most three; bad donors lose at most 4h incidence credits. Each other high incidence is financed by the retained low charge or undistributed high-high chain weight. Combining with the exceptional baselines and long-chain cost gives

    6D >= 6-6f-30h-30k+Th-2Llong-3-4h
    (T-34)h <= 6(J-1+f+5k)+2Llong+3.                   (I)

Independently apply A41's original 1/6 branch-counting discharge, in the A146 edge-local exceptional treatment, with the same exceptional set and neutral Y bound. It gives

    b <= 31h+31k+6f+6J-5.                               (II)

The two accounts are separate valid inequalities for D; their charges are not added.

The [four-chain matching bound](four-chain-matching-agent113.md) gives at most 19 distinct length-four endpoint pairs in any C6-saturated graph with disjoint long-chain endpoints as in A8. For marked blocks, at most one four-ear per pair can have no interior mark, and all other interiors are disjoint, so a4<=19+t. A8's two-length-five/one-length-six restrictions now give Llong<=21+t and total excess a4+2a5+3a6<=23+t. These estimates also hold for the unmarked minimum-rank setting. We deliberately do not use A89's recent stronger exclusions.

The A146 exceptional count is therefore

    f<=F_T=1+T+T(T-1)^4,
    k<=K_T+2t, K_T=2F_T+42+5(1+(T-1)^3).

Its far-region and exceptional-support arguments are unchanged. If H is empty, the first estimate directly bounds n. For nonempty H, A41's chain/leaf argument with the improved excess bound gives

    m<=4b+J+20+t,
    n<=b+2m+23+t<=9b+2J+63+3t.                        (III)

Indeed D=3+m+2a1+a2-a4-2a5-3a6-4b-ell_B-ell_I, with 3ell_B<=2a1, ell_I<=a2; and n=b+sum(L-1)+ell_B+ell_I.

Set T=41, F=104960042, M=64001, K=210240131. Let

    K(t)=K+2t
    h0(J,t)=floor((6(J-1+F+5K(t))+2(21+t)+3)/7)
    b0(J,t)=31h0(J,t)+31K(t)+6F+6J-5
    C(J,t)=max(F,9b0(J,t)+2J+63+3t).

This is monotone for nonnegative integers J,t. Equations (I)-(III) prove the marked-block bound. At J=1,t=0 the values are h0=990994889, b0=37868045873, C=340812412922, c<=(C+1)/3=113604137641.

Use A85's unchanged central-block/limb construction:

    L2(J)=C(J+40,J+9)+(J+23)C(J+2,1)
    global(J)=C(J+40,J+9)+(J+23)L2(J+2).

Then C(44,13)=340812465031, C(46,15)=340812471845, C(8,1)=340812418060, L2(6)=10224372595585, global(4)=276398872545826. The source upper bound gives D<=4 for an extremal graph; hence above global(4) there is an adjacent pure four-ear. Conditional on the anchored results, the source upper formula is exact there.

## 5. Verification

[IncidenceCutoff113.lean](../sims/IncidenceCutoff113.lean) kernel-checks sixteen local and aggregate integer declarations and exact constants. Strict local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passed; only propext and Quot.sound, or no axioms. The graph path case analysis and inherited geometric/template arguments are mathematical prose, not kernel formalized. Independent review is needed. No original-solution promotion.
