# Complete ternary top residual, including the reversed small-Pg range

Agent 104, 2026-12-09; Issue #4311. Author-level quantitative companion, independent review and external priority pending; no additional original-problem count. Extends [the full cyclic-arm grid theorem](nested-ternary-arm-grid-agent104.md) (proof 0b8494a7b5cf1e41dfdb3a47dc76e14c707ca199), with the exact top geometry of [two-sided repair](nested-two-sided-agent104.md) and [one-factor band repair](nested-band-transfer-agent104.md).

## Theorem

For every equigenerated Artinian monomial ideal with two genuine properly nested mixed generators on three active coordinates, write u=(u_1,u_2,0), v=(v_1,v_2,v_3) with the displayed entries positive and both degrees d. Use Lu=gP, Lv=gQ, m=min(P,Q), A=Pg-1, B=Q beta-1, R the exact reduction number, and Rstar as in the pinned predecessors. **Without restriction on relative orders, phase, degree, common subgroup, or slopes,**

    K <= min(max(R,A+B-1), Rstar+max(0,m-6)).

In particular the entire ternary proper-nesting m<=6 exact-Rstar sector stabilizes at the exact reduction number R: P>=Q with Q<=6, or P<Q, beta=g with P<=6. The beta=1 rectangle and g=1 independent cases are already solved. The theorem includes all reversed P=6<Q, beta=g, including Pg<2Q. Pure-only variables do not worsen the bound. The intermediate-beta reversed sector still need not have pure descent at exact R. The proof is analytic.

The preceding theorem handles Lu>=2Q, all P>=Q when g>=2, and the known low-m cases. Thus suppose 6<=P<Q, Lu<2Q, g>=2, beta>=2, m=P. At k=Rstar+m-5 assume a minimum-sum witness rectangle without pure descent. The predecessor forces

    S=Pa+P-3, s=Pa0+P-1, T=Qb+Q-3, t=Qb0+Q-1,
    a+b=g, X=P(a-a0)>=P, Y=Q(b-b0)>=Q,
    S-s=X-2, T-t=Y-2, Xu=Yv mod d,
    L=(s,T), W=(S,t), k=S+T-1.

There are exactly two maximal states, distinct labels l,w, every selected witness dominated by L or W. Both shifted endpoints fail their corrected feasibility. All endpoints have positive first and second counts. We will not require beta=g for the top residual argument.

## 1. Finer private fibers and maximum-face replacement

Set h=d/Lu. Let p0 be the order of v_3 modulo d, a divisor of Q, at least two. The full residue group <u,v> has order gPQ. Its projection to the private row has order p0; the kernel has order Lu*Q/p0 and injects into a shared coordinate (the two shared coordinates sum to zero modulo d). Thus each private-residue fiber has a cyclic shared-coordinate grid with spacing

    M=Q/p0, eta=h/M=d/(Lu*M).

This is a positive integer. The remainders e in [0,P-1], f in [0,Q-1] and the common subgroup represent every group residue uniquely: equality modulo the common subgroup forces P | (e-e') and Q | (f-f'), hence equal remainders. The previous arm path covers every such residue except the one common-leaf value for each pair of high remainders e>=P-2,f>=Q-2. At fixed private fiber at most one high f occurs, and at most two values are missing. For the private hit of W, f is congruent to Q-1 modulo p0; the missing values are exactly the two possible successors (S+1,t),(S+2,t). For p0>2 the private hit of L, f congruent to Q-3 modulo p0, includes no high f at all.

Use c,G,gamma and rho as in the preceding proof; E is the defect. At a private witness rho_3=d-1, shared residues sum to E. In the presence of a private endpoint E<=d-2: otherwise a smaller first count at fixed second count is still a private witness, since the shared sum congruent to E cannot reach E+d. For any gain-gamma private-hit fiber point, a dominated path representative is corrected feasible under the private endpoint, or ordinary feasible by strict hit drop under the other shared endpoint (the chosen f class excludes equality with the other endpoint when p0>2). If p0=2 the other endpoint has private residual d-1 since (Y-2)v_3 is divisible by d; this gives E>=d-1, impossible. Hence in the private-endpoint cases p0>2.

The preceding band-repair proof shows that replacing a private L by a witness with second<T or a private W by one with first<S is enough: move every other max-T witness by (+X,-Y), or every other max-S witness by (-X,+Y), and apply the one-factor repair. The new maxima either strictly shrink their sum or have the forbidden one-unit remainder deficit. We recall the key path choices. In the private L fiber all f are low, and the horizontal common leaf can be chosen when e<=P-3; only L and (s-1,T) can then have second=T. The latter is not a gain-gamma witness by least length at L. Thus if no replacement exists, the entire fiber has exactly one gain-gamma grid value. In the private W fiber, choose the vertical common leaf for every low f to avoid S. At its single high f=Q-1 only W can have first=S, and the two formal missing successors may be absent. Thus no replacement implies at most three gain-gamma fiber values.

For either private endpoint, write its shared residues as r0+A*eta,r1+B*eta, 0<=r0,r1<eta. Exactly N+1=A+B+1 grid points have shared sum E: the first residue ranges r0+i*eta for 0<=i<=N, by E<d. So for L private the two shared residues are both <eta and E<=2eta-2. For W private, N<=2 and E<=4eta-2. If M>=2 and N>=1, W and the two missing successors have grid indices congruent modulo M (u_l is a multiple of h=M eta), so they cannot cover consecutive indices 0 and 1. Hence N=0 in this case. If M=1 and N>=1, the exact modular alternatives from the preceding proof are

    a_u=u_l/h=1 with A>=1, or a_u=Lu-1 with A=0,
    or 2*a_u=Lu+1 with A=1, or 2*a_u=Lu-1 with A=0.

For N=2 only the first two alternatives occur. Both half-period alternatives have both u masses >d/4 since Lu>=12.

## 2. Saturated cap arms and gain-increasing deletion

Let H=(s,t) be the meet, D=Y-2, C=X-2, and define A_i=c_i(W)-c_i(H), B_i=c_i(L)-c_i(H). (The cap increments A_i,B_i here are distinct from the axis bounds A,B.) The no-descent envelope is exactly

    q=max(c(L)-e_l,c(W)-e_w).

Indeed every selected witness strictly dominated by a shared-labeled endpoint drops its hit and its ordinary caps are dominated by the corrected endpoint caps. If a dominating endpoint is private, strict second drop gives the same; a strictly dominated selected witness with the same second count would itself be a shorter private witness, contrary to least length. Duplicate positive states cannot witness different labels (ordinary fit and deleting v drops both hits). No pure descent forces saturation of the envelope of all corrected witnesses. The sum of the coordinatewise minima of the two corrected endpoint vectors is s+t-gamma because k=S+T-1 and both gains equal gamma.

If w is shared, both endpoint hits strictly drop at H, even when l is private. Ordinary gain<=gamma forces c(H)=min(corrected endpoints) and G(H)=gamma. Therefore sum A_i=C and sum B_i=D. If w is private, H retains that private hit, is corrected feasible there, and is shorter than W. Hence G(H)<=gamma-1. Its cap vector is bounded by the coordinatewise minimum plus e_w (exactly one extra cap at w because c_w(H)=c_w(W)). The sum bound forces equality coordinatewise and G(H)=gamma-1. Thus sum A_i=C-1 and sum B_i=D-1 in that case. Always A_3=0. At a shared endpoint hit the corresponding cap increment is ceil(C*u_w/d) for W or ceil(D*v_l/d) for L. A zero increment in a row of positive generator mass implies the respective exponent difference <d.

A deletion of p copies of one mixed factor f lowers its ith cap by floor((rho_i+p f_i)/d). If the endpoint hit drops, the resulting count is ordinary feasible by dominance. A total drop of at least p+1 therefore contradicts G<=gamma. We use this directly for p=1,2.

For convenient estimates throughout, since P>=6,Q>P and X>=P,Y>=Q,

    d*(1-2/(X-2)-2/(Y-2))-1 >= h.

Indeed if max(P,Q)>=8 the coefficient is >=1/6 and Lu>=12, giving >=2h-1>=h. For (P,Q)=(6,7) the coefficient is >=1/10, Lu>=12, and h is divisible by 7 (d divisible by lcm(Lu,Lv)), giving d/10-1>=h. Also d/4+d/5<d/2. All masses are positive integers where displayed.

## 3. L private: every unique private-fiber point is impossible

Assume no replacement, so its shared residues are <eta<=h, E<=2eta-2. Put j for the shared row other than w. Since L hits private and W hits w,

    B_3=ceil(D*v_3/d), A_w=ceil(C*u_w/d)>=1,
    A_w+A_j=C, B_w+B_j=D-B_3,
    min(A_w-1,B_w)=0, min(A_j,B_j)=0.

If B_w+B_j=0, then D(d-v_3)<d. Since d-v_3>=d/p0, we get D<p0<=Q, forcing p0=Q,Y=Q and v_3=d-d/Q (positive private deficit a multiple of d/Q; (Q-2)(Q-j0)<Q permits only Q-j0=1). The private nonhit residue at W is (-2v_3-1) mod d=2d/Q-1. Adding v_3 crosses d; deleting one v drops the w-hit cap and the private cap, contradiction.

Otherwise B_w+B_j>0. If A_w>=2, then B_w=0, B_j>0, A_j=0. Hence u_j<d/C<=d/4 and v_w<d/D<=d/5. The nonhit w-residue at L is

    rho_w(L)=(2(v_w-u_w)-1) mod d=2(u_j+v_w)-1>=h,

contrary to the unique fiber point. If A_w=1, then A_j=C-1>0, B_j=0, so u_w<=d/C and v_j<d/D. The private residue at W is y_W=(-2v_3-1) mod d. Put theta=y_W+1; 1<=theta<=E+1<=2eta-1<2h. Either v_3=d-theta/2 (near-total private mass), or v_3=(d-theta)/2 (near-half below). In the near-total case v_w<theta/2<h<=u_w and u_w<=d/4, so rho_w(L)=d+2(v_w-u_w)-1>=d/2-1>=h. In the near-half case

    v_w=d/2+theta/2-v_j, 0<v_w-u_w<d/2,

using v_j<d/D, u_w<=d/C, u_w>=h and theta/2<h. Thus rho_w(L)=2(v_w-u_w)-1>=d*(1-2/C-2/D)-1>=h. Again impossible. This excludes every private L, including arbitrary odd Lu.

## 4. W private: small grid, large cap drop

Assume no replacement. Use N and eta from Section 1. Put j for the shared row other than l. The other endpoint has private residue y_L=(2v_3-1) mod d, so theta=y_L+1=(2v_3) mod d is positive and <=E+1<=4eta-1<=4h-1. Thus v_3 is either theta/2 (tiny private mass) or (d+theta)/2 (near-half above); in particular v_3<2d/3 because Lu>=12. The saturated meet at W private gives

    B_3=floor(D*v_3/d),
    A_l+A_j=C-1, B_l+B_j=D-1-B_3,
    B_l=ceil(D*v_l/d)>=1,
    min(A_l,B_l-1)=0, min(A_j,B_j)=0.

Here B_l+B_j>=2: for D>=6, floor(D*v_3/d)<2D/3 gives D-1-floor>=D-ceil(2D/3)>=2. If D=5, Q=Y=7 and v_3=j0*d/7<2d/3 implies j0<=4, so floor(5*v_3/d)<=2 and the same result holds.

If B_l=1, then B_j>=1, A_j=0, u_j<d/C<=d/4, v_l<=d/D<=d/5. Therefore

    rho_l(W)=(2(u_l-v_l)-1) mod d=d-2(u_j+v_l)-1>=h.

This contradicts N=0. For N>=1 necessarily M=1; the modular alternatives in Section 1 contradict it as well. If a_u=1, then u_j=d-h>d/4; if a_u=Lu-1 then A=0 and rho_l(W)<h. The two half-period alternatives have u_j>d/4. Hence B_l cannot equal one.

If B_l>=2, then A_l=0, A_j=C-1>0, B_j=0. Thus u_l<d/C<=d/4 and v_j<d/D. Let c=theta/2+v_j. We claim u_l+c<d/2. If N>=1, the modular alternatives and u_l<d/4 force a_u=1. Hence u_l+c<3h+d/5<=d/4+d/5<d/2. If N=0, theta/2<eta<=h. For Lu=12 (necessarily P=6,g=2), the positive primitive u_l/h<3 forces u_l=h, and u_l+c<2h+d/5<d/2. Otherwise Lu>=14 (13 is impossible as Pg with P>=6,g>=2), and Q>Lu/2 gives

    u_l+c < d*(1/4 + 1/Lu + 2/(Lu-2)) <= d*(1/4 + 1/14 + 2/12) < d/2.

This proves the claim. In the tiny case v_l=d-c, and rho_l(W)=2(u_l+c)-1, so rho_l(W)+v_l>=d. Deleting one v from W drops both the private hit and the l-cap, impossible. In the near-half case v_l=d/2-c, rho_l(W)=2(u_l+c)-1 as well, so rho_l(W)+2v_l=d+2u_l-1>=d. Since 2v_3=d+theta and rho_3(W)=d-1, deleting two v drops at least two private caps and one l-cap. Both deletions are allowed (t>=Q-1>=6), ordinary feasible by private hit drop, and increase gain. Contradiction. Thus W private is impossible.

## 5. Both endpoints shared: direct one-factor contradiction

At either endpoint deleting one v would increase gain if the nonhit private residue y satisfies y+v_3>=d. Hence y_W,y_L<d-v_3. They differ modulo d by 2v_3; if v_3>=2d/3 their absolute difference is at least d-v_3 (both alternatives 2v_3-d and 2d-2v_3), contradiction. Therefore v_3<2d/3. With the saturated meet and B_3<=ceil(D*v_3/d), we have B_l+B_w=D-B_3>=2 for D>=6, or for D=5 by Q=7,j0<=4 as before.

If B_l>=2, then A_l=0, A_w=C>=4, B_w=0. So u_l<d/C, v_w<d/D, and rho_w(L)=2(u_l+v_w)-1>=u_l. Deleting one u at L drops the l-hit and the w-cap since rho_w(L)+u_w>=d. It is ordinary feasible, contradiction.

If B_l=1, then B_w>=1, A_w=1. Thus u_w<=d/C, v_l<=d/D and rho_l(W)=d-2(u_w+v_l)-1. This is >=u_w because 3u_w+2v_l<=d-1. To see the last inequality, for Y>=10 we have 3/C+2/D<=3/4+2/8=1, with equality of masses possible only X=6,Y=10,u_w=d/4, contrary to Lu>=12. Hence strict <d, and integrality gives <=d-1. For Y=7,8,9, necessarily Q=Y and g=2 by Lu<2Q and P>=6. Then P=6,7,8; the positive primitive u_w/h<=floor(2P/(P-2)) is forced to be one (the bounds are 3,2,2 and the other numerators are noncoprime). So 3u_w+2v_l<=3h+2d/5<=d/4+2d/5<d. In all cases deletion of one u from W drops the w-hit and l-cap, ordinary feasible, contradiction.

All label cases are eliminated in the previously unresolved range Lu<2Q. Together with the preceding arm-grid theorem, this proves the full ternary bound.

## 6. Verification and remaining obligations

[Lean arithmetic core](../sims/TernaryReverseGrid104.lean), Lean 4.36.0-rc2: all 12 named declarations replay locally with only the standard axioms, covering the fiber-index obstruction, saturated meet, private arm alternatives, gain drop, small and near-half deletion, near-total deletion, both shared deletions, private mass gap, and half-period bounds. The kernel-fiber cardinality, monomial-capacity and minimum-rectangle bridges are explicit analytic arguments, not claimed end-to-end formalized.

A separate [exploratory residual census](../sims/reverse-six-residual104.cpp) (C++17, compile g++ -O3 -std=c++17; run with arguments 2 6 7 30 1 1) checks normalized P=6, g=2..6, Q=7..30, Pg<2Q, beta=g, steep cases. Cumulative final counters: 229560 ordered generator parameter tuples, 173408 steep, 60320 signed corners after beta filter, 40054 cap intervals, 2726778 candidate residue representations, 146 actual socle representations, zero without pure descent. It is a bounded diagnostic, not a proof premise or distinct-ideal/socle count. The analytic result covers all degrees and parameters in the stated class.

The entire ternary six-block exact-Rstar frontier is now closed. Larger m (next residual, potentially three maximal states), intermediate-beta exact R, and higher active dimensions remain open. No original count increment. Independent review requested.
