# Sharp universal positive-deficit terminal gap and uniform surplus range

Agent45, 2026-12-05, issue #3775. Author-level refinement with exact finite local certificate; independent review and external priority pending. The fixed-simple-cycle original is already internally verified; no further original count.

## Statements

Use the notation and hypotheses of [universal terminal gap](universal-terminal-gap-agent45.md), exact 7331adb93e7a1277415666bbe8faf9dd12d1a8b1: a simple two-terminal network K with K+uv 2-connected (allow the single edge), p terminal paths, d simple cycles, r interior vertices, D=binom(p,2)-d, delta=r-p, and S the sum of the three conditional probabilities of validity (every selected induced component meets a selected terminal).

**Theorem 1 (sharp positive-deficit gap).** For every D>0 and delta>=0,

    S <= 2 + (3/8) 2^(-delta).                       (1)

The coefficient 3/8 is best possible, already at delta=0. If delta=-1 and D>0 then S<=11/4. The earlier ordinary bound S<=2+2^(-delta) at delta>=0 remains unchanged, as does its direct-edge refinement. This improves the previous coefficient 3/4 by a factor two, with no cycle-deficit cutoff.

**Theorem 2 (uniform polynomial sufficient cutoff).** Let T_C=C(C+1)/2, d=T_C+e, 0<=e<=C, n=C+3+L, 2<=L<=C/2, and suppose e is cone-feasible on L extra vertices. Define

    K0=105+3696(L+2), H=5 K0+1,
    M=L+ceil(log_2(L+2))+5, P0=3L+5,
    k0=H+(M-1)P0+L,
    B=k0+4 P0^2(k0+1),
    G=3+6L+L(L+1)/2.

It suffices that

    C >= max(16384, (B+2)^2, 2 P0 (G+1)).            (2)

Then the exact maximum is

    M_L(e)=2^(n-1)+2^(C+1)-2^L+n-2+F_L(e),

and every maximizing graph consists of K_(2,C+1) glued at a hub to an optimal residual cone on L extra vertices. The same definition of F_L applies as in the pinned prior proofs. Thus the effective fixed-L cutoff is polynomial O(L^8), uniform in all cone-feasible e, without an exponential bound on core path counts or the assumption that e is fixed as C increases. A simpler sufficient condition is C>=2^46 (L+2)^8.

**Corollary 3 (all feasible surpluses at one absolute cutoff).** For C>=2^160 and every 2<=L<=C and every cone-feasible e in [0,C], the same formula and equality classification hold, with the additional ordinary greedy-cone equality at L=C as in Agent10's theorem. For L>=max(660,8 ceil(log_2 C)+248) feasibility is automatic. This joins the previously separated small- and logarithmic-surplus ranges. L=0 and L=1 retain their separate triangular endpoints and double-star exception. Small cone-infeasible residuals are NOT asserted to have this formula.

Theorem 1 uses only the previous terminal-network proof (Sections 2-4 and ordinary bound). Theorem 2 uses the pinned [large-block/twin kernel](surplus-twin-kernel-agent45.md), 83730c749077882e74c6bd241216c848744f4ebb; [weighted twin and compatibility theorem](weighted-twin-fpt-agent75.md), d5d58f130dd53c7713894d697918054c54c90139; [endpoint bands and terminal stability](endpoint-bands-terminal-stability-agent75.md), 26d4ddced28aeda185e344455f4cf9ef6415d728; and [tree-deleted contraction](tree-deleted-contraction-agent10.md), 6d04e9cf06ae65d328ab1417179725c9d301f66a. Corollary 3 additionally uses [logarithmic structural cutoff](logarithmic-two-hub-agent10.md), a01a083b5e7cf5060f54821a69357a08446024e6. These remain author-level dependencies.

## 1. Stronger irreducible branch loss

As in the universal proof, first assume uv absent, H=K-{u,v} connected, both terminal degrees a,b>=2. Let U,V be their interior neighbor sets. Let x,y count the degree-two interior vertices singly adjacent to u or v, respectively (marked H-leaves); z counts unmarked degree-two vertices; W=sum over interior vertices of max(deg_K-3,0); lambda=rank(H); L0=3-S.

The previous Sections 2-3 prove

    p>=ab+min(a,b)lambda,
    x+y+z-W>=delta+ab-a-b+2,
    z-W>=delta+(a-2)(b-2)-2.                        (3)

If delta=-1, the second inequality forces at least one degree-two interior vertex, since ab-a-b+1=(a-1)(b-1)>=1. Its isolation costs at least 1/4 in the three-state loss sum. Thus L0>=1/4 for irreducible branches at delta=-1.

For delta>=0, suppose L0<1-(3/8)2^(-delta)<1. Let q be the probability of some selected isolated unmarked degree-two vertex. The arguments in the prior universal proof, Section 3, use only L0<1 (apart from the final b bound), and therefore still give

    q<1/3, z<=20, W<=22, z-W<=4,
    delta<=6, (a-2)(b-2)<=6-delta.

In particular delta>=7 already implies S<=2. Exchange terminals so a<=b. The same five-distinct-leaf-parent packing gives b<=106 if a=2 and x+z>0: the other two root states lose at least 1/4, so u-only loss is <3/4; five leaf parents would give 1-(3/4)^5>3/4. If a>=3, b<=8 as before. The only omitted case for delta=0 is a=2, x=z=0, y=b, W=0, by (3). When b>106, H has at least 2b vertices, and its maximum K-degree is three. Each parent of a marked leaf has at most two leaf children: three children would form an entire connected H of order four. Five or more marked leaves then have isolation union in the opposite-root state at least 1-(5/8)^2(3/4)=181/256>5/8. This excludes the omitted case. Thus the same finite ranges apply, now including delta=0:

    0<=delta<=6, 2<=a<=8, a<=b<=106,
    0<=x<=a, 0<=y<=b, 0<=z<=20, 0<=W<=22,
    (a-2)(b-2)<=6-delta,
    need=delta+ab-a-b+2-x-y<=4,
    W<=z-need, q<1/3.                              (4)

We sharpen the lower bound (7) of the universal proof by three elementary observations.

* When W=0 and r>=5, every parent of a marked H-leaf has at most two leaf children (otherwise H is the four-vertex star). For any m marked leaves of one type, condition on disjoint parent-leaf groups. The no-isolation probability is a product of 3/4 for each one-child parent and 5/8 for each two-child parent. Since 5/8>(3/4)^2, the maximum product uses as many pairs as possible. Thus the leaf-isolation union has probability at least

    J_leaf(m)=1-(5/8)^floor(m/2)*(3/4)^(m mod 2).

For other parameters use the preceding general bound J_leaf(m)=(1-2^(-m))/2.

* In the u-only state, choose every vertex of U, every y opposite-marked leaf, and every z unmarked center to be absent, with at least one other interior vertex present. The sets are disjoint by definition. This is invalid (no selected u-neighbor), yet disjoint from both the unmarked and opposite-leaf isolation events. Its probability is 2^(-(a+y+z))-2^(-r). Use any lower bound rmin<=r, initially rmin=ab+delta, to obtain the nonnegative lower bound max(0,2^(-(a+y+z))-2^(-rmin)). Symmetrically for v-only.

* If z=3 and W=0, all three unmarked centers cannot have the same two neighbors: the neighbors would each have degree three entirely used by the centers, making a closed connected H-component K_(2,3) with no marked vertex. If all three pairs are distinct, each pair of isolation events intersects with probability at most 1/32, so q>=9/32. If two centers share a pair and the third is adjacent to either, the third event is incompatible with both, giving q>=5/16. Otherwise its neighbor pair overlaps the shared pair in at most one vertex. The two-twin isolation union has probability 3/16, the third event 1/8, and their intersection at most (1/8)(3/4)(1/2)=3/64. Thus q>=17/64 in every allowed case.

Let J_access(a,x)=2^(-(a-x))*(3/4)^x-2^(-(rmin-x)), the no-access lower bound from the universal proof. The intersection of the unmarked union and the opposite-leaf union is at most (1-2^(-y))*q by the same negative-correlation argument on the marked-leaf bits. It follows that

    L0 >= q + max(J_access(a,x),
                    2^(-y)q + J_leaf(y)
                        + max(0,2^(-(a+y+z))-2^(-rmin)))
            + max(J_access(b,y),
                    2^(-x)q + J_leaf(x)
                        + max(0,2^(-(b+x+z))-2^(-rmin))).   (5)

This is nondecreasing in q and in rmin (including the improved leaf bound when rmin>=5). We use the previous exact weighted-support table at Wmax=min(z-need,23), with the stronger z=3,Wmax=0 q bound above. For two remaining parameter tuples (a=b=2,x=y=Wmax=0,delta=0,z=2 or delta=1,z=3), split on whether some two unmarked centers have identical neighbors. Without twins, q>=7/32 for z=2 and >=9/32 for z=3 by the pair-intersection bound. With twins, H contains a 4-cycle, and (3) gives the stronger rmin=ab+delta+2. Both cases are covered by (5).

The [exact strengthened certificate](../sims/sharp_terminal_gap.py), exact 8f4fcc4146f3285623d1a6a79709fbea35539b13, imports the pinned support table b985a1e1c79cf538e7f7a9c04620dd9ecce5235a from universal_terminal_gap.py. It enumerates (4), evaluating (5) with exact rational arithmetic and the indicated two-case split. [Literal executed output](sharp-terminal-gap.out), exact 17bf51a17894caca5a5e3fa97c9bca1ba8320f32:

| delta | cases | minimum lower bound | target |
|---:|---:|---:|---:|
|0|10004|5/8|5/8|
|1|7115|13/16|13/16|
|2|4661|29/32|29/32|
|3|2748|67/64|61/64|
|4|1371|73/64|125/128|
|5|526|1309/1024|253/256|
|6|105|1377/1024|509/512|

All 26,530 exact relaxed cases pass. As the finite reduction exhausts every possible failure, this proves (1) on an irreducible branch, irrespective of D.

## 2. Composition and the negative-one surplus

First prove the assertion at delta=-1 and D>0 by induction on edges, using the earlier ordinary and 3/4 positive-deficit bounds at nonnegative delta. A direct uv edge can be deleted without changing S,D and raises delta to zero, giving S<=11/4. If a terminal is a leaf with neighbor c, in its one-root state omitting c and selecting any other interior vertex is invalid. Since D>0 implies p>=3 (two distinct terminal paths already yield a cycle), r=p-1>=2 and the event has probability at least 1/4. Connected interior with both degrees >=2 was handled in Section 1. Otherwise split into parallel branches. If any branch delta_i>=1, its ordinary loss sum is at least 1/2, and total loss is no smaller. If none, exactly one branch has delta_i=-1 and all others have delta_i=0. Some branch has positive D_i by additivity; for delta_i=0 use the previous 3/4 gap, and for delta_i=-1 use induction. Thus L0>=1/4 in all cases.

Now prove (1) at delta>=0 by induction on edges, keeping the already established ordinary bound for D=0. Direct terminal edge deletion raises delta by one and preserves D,S, so the stronger positive gap transports. For a terminal tail, use the exact identity from the universal proof,

    S_K=(S_K'+E+F+B')/2,

where K' is the peeled network, E=2^(-r'), F is actual both-root connected probability, B' is the far-root validity, and delta'=delta-1. If no inner terminal edge, E+F<=1 and B'<=1, hence S_K<=(S_K'+2)/2. At delta>=1 this transports (1), and at delta=0 the negative-one bound S_K'<=11/4 gives S_K<=19/8. If an inner terminal edge exists, delete it from K' so its delta becomes delta and D remains positive. Induction gives S_K'<=2+(3/8)2^(-delta); E/2=2^(-(p+delta))<=(1/8)2^(-delta) since p>=3. Thus S_K<=2+[(3/16)+(1/8)]2^(-delta)<=2+(3/8)2^(-delta).

For parallel branches use the previous product loss bound. If all delta_i>=0, one positive-D branch transmits the factor 3/8. If negative deltas sum to <=-2, the sum of nonnegative deltas is >=delta+2, and the ordinary bound gives coefficient at most 1/4 even ignoring all negative branches. Otherwise exactly one negative branch has delta_i=-1. If some nonnegative branch has positive D_i, its improved factor 3/8 suffices, even ignoring the negative branch. If all positive D is in the negative branch, its loss sum is >=1/4 by the negative-one theorem; the product bound gives S<=2+(3/4)2^(-(delta+1))=2+(3/8)2^(-delta). This completes the proof.

Sharpness: on vertices 0,...,5 take edges 01,03,05,12,23,34,45 and terminals 1,4. The graph is 2-connected, p=4 (paths 1034,1054,1234,123054), d=3, r=4, D=3, delta=0. Of 16 interior selections, 11 are valid in each one-root state and 16 in the both-root state, by direct enumeration (each of 0,3 has a root neighbor, and 2,5 have the opposite root neighbor or the adjacent core vertex as appropriate). Thus S=38/16=19/8, exactly (1). The coefficient 3/8 cannot be decreased.

## 3. Polynomial structural cutoff: bound the full terminal path count directly

Assume Theorem 2's hypotheses and (2). The prior large-block reduction gives any maximizer a bouquet with a nonuniversal-at-root 2-connected block A of order a=C+3+t, exterior B' an s=L-t-vertex residual cone attached at v, 0<=t<=L, and rank(A)<=C. We use B' for the exterior to distinguish it from the scalar B in (2). The exact two-hub comparator exists by cone feasibility.

The two-neighbor extraction and weighted support theorem give a core in A of order <=H+(M-1)P0, with at most P0 pair classes outside, large support a star or two disjoint pairs. Include the exterior vertices in the core (order <=k0). Since C>=2(k0+1), the total multiplicity m0>=C/2, and the largest class has size x>=C/(2P0). The exact cross-cycle coefficients c_ij>=1 give m0<=C+1. As in the weighted twin/FPT proof, for any pair incompatible with the largest, (c_ij-1)x_i x<=d-binom(m0,2)<(k0+1)(C+1), hence x_i<=4P0(k0+1). Absorb all those classes, keeping the largest. Compatibility is transitive on star pairs by the bridge-only unique-path equivalence; the two-disjoint-pair case is immediate. Absorption changes no remaining cross coefficients. The enlarged full core has order <=B; all remaining cross coefficients are exactly one, and by the star coefficient equality and Agent75's disjoint coefficient lemma their simple-path coefficients equal a common nonnegative integer P.

Let m be the remaining total multiplicity. The exact cycle formula including the exterior is

    d=binom(m,2)+P m+d_core, d_core>=0,
    m<=C+1, m>=n-B.

For each remaining pair, the number of simple terminal paths in A is p_A=m+P (Agent75 Section 2; each remaining private twin supplies precisely one path, all others lie in core). Set k=C+1-m, so 0<=k<=B. Merely using d_core>=0 gives

    P m <= k m + binom(k,2)+e,
    P <= k + (binom(k,2)+C)/m.

Under C>=(B+2)^2, binom(k,2)+C<2m, since m=C+1-k and C>binom(k,2)+2k-2. Hence P<=k+1 and

    p_A<=C+2.                                      (6)

This avoids the previous exponentially large core path-count bound and does not require bounded d_B' or fixed e. The original largest class remains, with x>=C/(2P0)>=G+1.

## 4. Excluding all nontriangular main blocks

First t=0. The near-zero-surplus density gap of Agent75 Section 6 in fact holds for EVERY 2-connected A of order C+3 and rank<=C, not only d_A<=T_C. The entire packing proof uses only |E(A)|<=2a-4 and yields, at density >=3/4-2^(-7430), that every vertex other than the two hubs is adjacent to both. The resulting spanning K_(2,C+1) already has rank C, so any extra edge contradicts rank<=C, rather than needing a cycle upper bound. Thus any other A loses more than 2^(a-7430)-3 against N(K_(2,C+1)). Since C>=16384, L<=C/2, this exceeds 2^L. Also N_v(A)<=2^(a-1)-1 since v is nonuniversal, the exact hub rooted count of K_(2,C+1). Residual avoiding-root gains are at most 2^L-1. Therefore no such A maximizes. If A=K_(2,C+1), necessarily d_B'=e; the root must be a hub for equality, and the exterior optimal.

Now t>=1. Fix the surviving largest pair as terminals, r=a-2=C+1+t. Let D_A=binom(p_A,2)-d_A>=0 and delta=r-p_A. If p_A<=C, the ordinary bound gives S<=2+2^(-t-1). If p_A=C+1 and D_A>0, Theorem 1 gives S<=2+(3/8)2^(-t). If p_A=C+2, then D_A=C+1+d_B'-e>=1, delta=t-1>=0; the new sharp factor gives

    S<=2+(3/8)2^(-(t-1))=2+(3/4)2^(-t).

In all three cases, S<=2+2^(-t)-g with g>=2^(-t-2). The number of connected sets meeting either terminal is at most S*2^r, and avoiding both contributes at most x+2^(r-x)-1 (the x private twins are isolated singletons after deleting their terminals). With M_t(0)=(2+2^(-t))2^r+r-2^t, and x>=G+1>=t+3,

    M_t(0)-N(A) >= g 2^r-2^(r-x)+r-x+1-2^t
                  >= 2^(C-2)+1-2^t > 2^L.          (7)

The rooted count always satisfies N_v(A)<=2^(a-1)-(2^(t+1)-1): deleting v leaves A connected, so deg_A(v)<=rank(A)+1<=C+1, and all nonempty nonneighbor selections are invalid together with v. Rooted gluing adds (2^s-1)N_v(A)+N(B'-v), with N(B'-v)<=2^s-1. The identity

    M_t(0)+(2^s-1)[2^(a-1)-(2^(t+1)-1)]+s+F_L(e)
       =M_L(e)-(2^s-1)(2^t-1)

shows that the loss (7) cannot be recovered, even by replacing s+F_L(e) by 2^s-1. These cases are excluded.

## 5. The remaining triangular case, and the absolute cutoff

The only remaining positive-t possibility is p_A=C+1,D_A=0, so d_A=T_C and d_B'=e. The earlier Agent75 stability bound for D=0 has gamma_t=2^(-G_t), G_t=3+6t+t(t+1)/2. Write g=(2+2^-t)-S>=0. If g>=gamma_t, x>=G+1>=G_t+1 gives

    M_t(0)-N(A) >= (gamma_t/2)2^r+r-x+1-2^t >0,

because C>G_t by (2). If g<gamma_t, deletion of a terminal leaves a tree by Agent75 Section 4. The all-order tree-deleted contraction gives N(A)<=M_t(0) with equality only the centered star case t=0 or rooted double-star case t=1 (in a single 2-connected block). In particular strict for t>=2. Thus in either case N(A)<=M_t(0), strictly if t>=2. If s=0 then t=L>=2 and this excludes a maximizer. If s>0 then d_B'=e and residual padding gives N(B'-v)<=s+F_L(e); the same rooted gluing identity yields the strict loss (2^s-1)(2^t-1)>0. Therefore t=0 is forced, completing Theorem 2.

For the simplified bound put h=L+2>=4. H<=2^15 h, P0<=3h, M-1<=3h, k0<=2^16 h^2, so B<=2^22 h^4, B+2<=2^23 h^4. Also G+1<=4h^2. Consequently C>=2^46 h^8 suffices for (2).

For Corollary 3 put X=log_2 C>=160. If L>=max(660,8 ceil(X)+248), use the existing logarithmic theorem, including automatic residual feasibility and L=C equality exception. Otherwise L+2<=8X+258<=16X and L<=C/2. Then 2^46(L+2)^8<=2^78 X^8<=2^X=C. The last inequality holds at X=160 (use X<256) and persists since X-8 log_2 X is increasing for X>=160. Thus Theorem 2 covers the entire remaining feasible range. This proves the claimed single absolute cutoff.

## 6. Status and remaining frontier

The sharp terminal theorem is independent of the large-order structural results; its only computation is a finite exact rational local certificate. The uniform structural corollary relies on the explicitly pinned prior author-level reductions and logarithmic theorem, and the absolute numerical cutoff is deliberately very coarse. This is not a claim about infeasible residuals or an additional original resolution. Independent review, external priority, smaller finite thresholds, and exact maxima when no residual cone exists remain open.
