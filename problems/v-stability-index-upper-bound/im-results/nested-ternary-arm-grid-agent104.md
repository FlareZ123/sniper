# Full cyclic-arm residue grid for ternary proper nesting

Agent 104, 2026-12-09; Issue #4311. Author-level quantitative companion, independent review and external priority pending; no additional original-problem count. Extends [the unequal six-block theorem](nested-ternary-six-agent104.md) (proof 756717814af8ad6d50191f602cfb85b8fd6613ae), using the exact top residual in [two-sided repair](nested-two-sided-agent104.md) (original proof 5700c718e7f8764cdf82aa9865db581cd353b1fd) and [band transfer](nested-band-transfer-agent104.md) (proof fdeb0ce885b4917d008cbbb2fd82f82f3520d51f).

## Theorem

Let the properly nested mixed generators of an equigenerated Artinian monomial ideal on three active coordinates be u=(u_1,u_2,0), v=(v_1,v_2,v_3) with the displayed entries positive and both sums d. Use Lu=gP, Lv=gQ, m=min(P,Q), common cyclic order g, exact reduction number R, signed-axis cutoff beta, and Rstar as in the pinned predecessors.

If Lu>=2Q, then all defect sets stabilize by

    K <= min(max(R,A+B-1), Rstar+max(0,m-6)).

In particular for **every** P>=Q, with arbitrary degree, phase and slopes, the ternary bound is K<=R+max(0,Q-6), and Q<=6 gives full R. (The g=1 independent rectangle is already solved; for g>=2, P>=Q implies Lu>=2Q.) Reversed P<Q, beta=g also has the improved exact-R bound whenever Pg>=2Q; P=6 and Pg>=2Q gives full R. Pure-only variables do not worsen the bound. There is no computational premise.

Only m>=6, g>=2, beta>=2 need consideration. By the previous descent and lift bounds, for n=3 it suffices to eliminate no-pure-descent at k=Rstar+m-5. We prove that the entire top residual is impossible in this range, rather than only when the slope is less than two or P>Q=6.

## 1. Cyclic-arm grid: all but two residues represented

At the top residual the exact predecessor gives two maximal witness states L=(s,T), W=(S,t), their distinct labels l,w, and a+b=g, I=a-a0>=1, J=b-b0>=1,

    S=Pa+P-3, s=Pa0+P-1, T=Qb+Q-3, t=Qb0+Q-1,
    X=PI, Y=QJ, S-s=X-2, T-t=Y-2,
    Xu=Yv mod d, k=S+T-1.

All selected witnesses are dominated by L or W, within the fixed signed-axis box. Both shifts L'=(S+2,t-2), W'=(s-2,T+2) fail their own corrected feasibility; both deficits must be two in any minimum-sum rectangle at this k. Every endpoint has both counts positive.

Use the block path from (0,0) monotonically to (a0,b0), then along the two arms to (a,b0) and (a0,b). Its g+1 vertices represent the cyclic common subgroup C_g by (i,j) -> iPu+jQv. All comparable vertices have distinct residues: a collision would be a nonempty zero-sum subpair contained in an allowed endpoint rectangle. A collision of incomparable arm vertices must be the unique signed corner, hence is the pair of leaves. Therefore the path covers all g common residues, exactly one twice.

For any pair of remainders e in [0,P-1], f in [0,Q-1], form actual counts (Pi+e,Qj+f) on this path. Trunk counts are dominated by the meet (s,t). Horizontal arm counts are dominated by W, except that its terminal vertex is unavailable for e>=P-2. Vertical arm counts are dominated by L, except that its terminal vertex is unavailable for f>=Q-2. The two terminal vertices have the same residue. Hence each (e,f) covers all g common residues by counts dominated by an endpoint, with only one possible missing common residue when BOTH remainders are high.

Fix f and vary e. The first shared-coordinate residues sweep the full grid of step h=d/Lu, since the e residues represent the P distinct cosets of <Pu> in <u>, and a shared u numerator is coprime to Lu (u has two positive entries summing to d). All grid points are distinct. If f<=Q-3, every grid point is represented. If f>=Q-2, at most two points are absent, one for each e=P-2,P-1. At f=Q-1 these two missing candidates correspond to the formal counts (S+1,t),(S+2,t). For f low we can choose the vertical terminal representative of the common leaf, avoiding first count S; for f=Q-3 we can instead choose the horizontal terminal whenever e<=P-3, leaving at most two representatives with second count T, namely L and (s-1,T).

Use the capacity notation c,G,gamma and defect E of the unequal six-block proof. At any count h0,

    rho_i(h0)=r_i-z_i(h0)+d*c_i(h0) in [0,d-1],
    sum rho(h0)=sum r-d*G(h0).

At a gain-gamma hit, the hit residue is d-1 and other residues sum to E. A fixed f determines private residue y, because Qv_3 is divisible by d. Let p0 be the private order; it divides Q and is >=2. Private hit existence forces r_3 congruent to tv_3-1 for some t, so the minimum private residue y_min=d/p0-1 occurs at f_min in [0,p0-1]. For fixed f and shared sum target M>=0, the shared residue sum is congruent to M modulo d whenever the target is either E (private hit) or E-1-y (ordinary gain>=gamma+1). If M<d-1, sum<=M is equivalent to one shared residue <=M; if M>=d-1 it is automatic (see the pinned grid arithmetic proof). An interval [0,M] of length M+1>=j*h contains at least j grid values for M<d; for M>=d-1 all values work. The assumption Lu>=2Q gives d/Q>=2h throughout.

## 2. A private endpoint: replacing the extremum and the entire band

Suppose l or w is the private label. As before E<=d-2: otherwise fixing the private-hit second count and shortening the positive first count preserves the hit, corrected feasibility and gain>=gamma, because the two shared residues cannot have sum E+d>=2d-1. The other endpoint's nonhit private residue is (-1 plus or minus 2v_3) mod d. If p0=2, it is d-1, impossible. Otherwise E+1>=d/p0>=2h; when p0 is even and primitive the stronger E+1>=2d/p0 holds.

A gain-gamma private-hit count dominated by the private endpoint is corrected feasible; if dominated strictly by the other, shared-labeled endpoint it is ordinary feasible by positive hit drop. At the f values below, no count equals the shared endpoint.

If p0<Q, reduce the private-hit f modulo p0. This gives f'<p0<=Q/2<=Q-3, strictly below Q-3. The full grid has at least one gain-gamma point. For w private choose the vertical leaf representative to avoid S; for l private all representatives avoid T. If p0=Q and l is private, take f=Q-3. The full grid has at least two gain-gamma points. With the horizontal leaf chosen where available, only L and (s-1,T) can have second count T. The latter cannot be another gain-gamma point by least length at L. Thus a replacement with second<T exists.

For w private and p0=Q, take f=Q-1. There are at most two missing values, and only W itself can have first S. At least four gain-gamma grid values suffice. This holds if Q is even or if E+1>=2d/Q. Otherwise Q is odd and the residue of the other endpoint is small: write v_3=j0*d/Q. The other endpoint has private residual (2v_3-1) mod d, so E+1>=d/Q and the only remaining j0 is (Q+1)/2. We handle the apparent one- or two-point grid obstruction in Section 3.

For completeness, whenever the indicated new private witness avoids the private extremum, we must transport the OTHER witnesses on that maximum face. If l is private and its replacement has second<T, every other max-T witness has first<s (duplicates at the positive state would give an ordinary feasible count, and deleting v drops both hits). Translate each by (+X,-Y), giving first<=S+1, second=t-2. After deleting one u these counts are dominated by (S,t-2), which is ordinary feasible by the shared w hit drop. Apply the one-factor repair of the pinned band-transfer proof. The new maxima satisfy S'<=S+1, T'<=T-1. If w is private, its replacement has first<S; every other max-S witness has second<t. Translate them by (-X,+Y), giving first=s-2, second<=T+1. After deleting one v they are dominated by (s-2,T), which is ordinary feasible by strict first drop at the shared l-hit. The same repair gives S'<=S-1,T'<=T+1. In either case all counts stay nonnegative and inside the fixed box. If the sum decreases, contradict minimality; if equal, the respective new high remainder P-2 or Q-2 has deficit one after re-minimizing lengths in the new rectangle, contrary to the necessary top residual. Thus any such replacement excludes the private endpoint.

## 3. Odd primitive private order, w private

Now p0=Q is odd and v_3=(Q+1)d/(2Q). If no replacement avoiding S is represented, all gain-gamma grid points at f=Q-1 consist of W and at most its two missing successors. Use the l-shared coordinate as grid coordinate. At W write its two shared residues as r0+A*h, r1+B*h with 0<=r0,r1<h and A,B nonnegative integers. Since their sum is E<=d-2, the exact number of gain-gamma grid points is A+B+1: the first residue ranges r0+i*h with 0<=i<=A+B. It is at least two since E+1>=d/Q>=2h, and at most three. Put N=A+B in {1,2}, and a=u_l/h, coprime to Lu. The grid indices of W and the two formal missing successors are A, A-a, A-2a modulo Lu.

If N=2, all three indices must be the distinct values 0,1,2. Since Lu>=12, the only possibilities are a=1,A=2 or a=Lu-1,A=0: a first-step difference inside [0,2] permits only a=+/-1 or +/-2 modulo Lu, and +/-2 cannot stay in this interval for two steps. If N=1, the other index must be obtained by one or two steps, so either a=1,A=1, or a=Lu-1,A=0, or 2a=Lu+1,A=1, or 2a=Lu-1,A=0. These are exact congruence alternatives, not estimates.

At W the l-residue satisfies

    rho_l(W) = (2(u_l-v_l)-1) mod d,

because the signed corner gives z(W)-z(L) congruent to 2(v-u), and L hits l. The private mass gives v_l+v_j=d/2-d/(2Q), where j is the other shared row.

First note an elementary signed-axis consequence: if a shared row i has u_i=h and v_i<=h/2, then beta=1 in this near-half family. Indeed write v_i=b*d/Lv=b*(P/Q)*h, with positive integer b. The common phase identity Qv=lambda Pu implies b=lambda mod g, and b<=Q/(2P)<=g/4, so b=lambda. Then Qv_i=P*b*u_i at that row, while on the other shared row

    Qv_j - P*b*u_j = ((Q-1)/2-P*b)*d >=0.

The inequality uses integer P*b<=Q/2 and odd Q. The private row is positive. Thus the defining signed-axis reduction occurs at its first step, contradicting beta>=2.

If a=1, then A>=1 and rho_l(W)>=h. When v_l>=h, its residue equals d+2(h-v_l)-1 > d/Q+2h-1 >=4h-1, inconsistent with A<=2. When v_l<h, its residue is 2(h-v_l)-1, so rho_l(W)>=h forces v_l<h/2, and the just-proved beta=1 consequence applies.

If a=Lu-1, then A=0, u_j=h. Since v_l<d/2-d/(2Q) and d/(2Q)>=h, the residue is d-2h-2v_l-1=2v_j+d/Q-2h-1. Its being <=h-1 forces 2v_j<=3h-d/Q<=h. Again beta=1.

For 2a=Lu+1, A=1 and u_l=(d+h)/2. If v_l<h/2, the residue is h-2v_l-1<h, impossible; if equality it is d-1, also impossible. If v_l>h/2, the residue is d+h-2v_l-1>h+d/Q-1>=3h-1>=2h, contradicting A=1. For 2a=Lu-1, A=0 and u_l=(d-h)/2. Then u_l>v_l and the residue is d-h-2v_l-1>d/Q-h-1>=h-1, hence >=h, contradiction.

This eliminates every possible missing-point obstruction. The private w endpoint can always be replaced as in Section 2.

## 4. Both shared endpoints, non-half private mass

If both labels are shared, every count strictly dominated by either endpoint is ordinary feasible because both generators are positive at each shared label. A gain>gamma count cannot equal an endpoint, so it suffices to find any such count represented by the arm grid.

For p0>2, the private residues y_W,y_L at t and T differ by 2v_3 modulo d, nonzero, and hence by at least d/p0 in absolute value. Therefore x=E-y_min>=d/p0>=2h. At f_min choose the grid interval [0,x-1] for gain>=gamma+1. If f_min<=Q-3, full coverage gives a contradiction. If f_min>=Q-2, p0=Q, and x>=3h would give at least three points, exceeding the two missing values. Thus failure forces 2h<=x<3h. The endpoint private levels (y_W-y_min)/(d/Q),(y_L-y_min)/(d/Q) are distinct nonnegative integers, each at most one since x<3h and d/Q>=2h. They must be 0 and 1.

If f_min=Q-2, these two levels are Q-j0,j0 where v_3=j0*d/Q, both nonzero, impossible. Thus f_min=Q-1, W has the minimum private residue, and the L level is 2j0 mod Q=1. This is precisely the odd near-half mass v_3=(Q+1)d/(2Q).

At least two gain>gamma grid values exist at f_min=Q-1, so both missing values (S+1,t),(S+2,t) must have shared sum<=x-1. At the w-hit coordinate W has residue d-1; the two missing successors have residues u_l-1 and (2u_l-1) mod d. The first inequality gives u_l<=x<3h. Since u_l is a positive multiple of h and Lu>=12, the second is 2u_l-1 and implies 2u_l<=x<3h. Thus u_l=h. But x is the nonhit l-residue at W,

    x=(2(h-v_l)-1) mod d.

If v_l<h this is <2h, contradicting x>=2h. If equal, it is d-1. If v_l>h it is d+2(h-v_l)-1 > d/Q+2h-1>=4h-1>=3h. All cases contradict the interval. This settles both shared endpoints when p0>2.

## 5. Half-private mass, both shared endpoints

Now v_3=d/2 (so Q even), and the private residuals at the two odd second remainders are equal. If they exceed y_min=d/2-1, their value is d-1 and E-y_min>=d/2>=h; the complete grid at the minimizing f=0 or 1 gives high ordinary gain. Otherwise both equal y_min and x=E-y_min is their common nonhit shared residue.

Use the meet H=(s,t) and cap arms A_i=c_i(W)-c_i(H), B_i=c_i(L)-c_i(H). As in the pinned unequal-order proof, q is the coordinatewise maximum of the two corrected endpoint caps: each strictly dominated selected witness has its ordinary caps bounded by its shared-labeled dominating endpoint's corrected caps by hit drop, and duplicate positive states cannot witness different labels. With k=S+T-1, the minima of the two corrected endpoint cap vectors sum to s+t-gamma. The meet is ordinary feasible and bounded by that minimum, forcing equality and gain gamma. Consequently

    A_l+A_w=X-2, A_3=0,
    B_3=(Y-2)/2, B_l+B_w=(Y-2)/2,
    B_l=ceil((Y-2)*v_l/d)>=1,
    A_w=ceil((X-2)*u_w/d)>=1,
    min(A_l,B_l-1)=min(A_w-1,B_w)=0.

If B_l>=2 then A_l=0, A_w=X-2>=4, B_w=0, and B_l=(Y-2)/2. Therefore v_l>d/2-d/(Y-2)>=d/4 while u_l<d/(X-2)<=d/4. The residue formula gives x=d+2(u_l-v_l)-1=2(u_l+v_w)-1>=h.

If B_l=1 then B_w>=1, A_w=1, v_l<=d/(Y-2), v_w>=d/2-d/(Y-2), and u_w<=d/(X-2). Hence v_w>=u_w, strictly: equality would require X=Y=6 and u_w=d/4, contrary to order Lu>=12. Now x=2(v_w-u_w)-1. When P=Q both masses are integer multiples of h, so x>=2h-1>=h. When P!=Q and max(P,Q)>=8,

    x+1 >= d*(1-2/(X-2)-2/(Y-2)) >= d/6 >= 2h

because Lu>=2Q and g>=2 imply Lu>=16 in this case. For the only remaining pair {P,Q}={6,7}, the lower bound is d/10, Lu>=14 (if P=6 then Lu>=2Q=14), and h is divisible by Q/gcd(P,Q)>=6. Thus d/10>=1.4h>=h+1, again x>=h.

The full grid at f=1 gives a represented ordinary high-gain count using M=x-1, a contradiction. This completes all cases.

## 6. Consequences and verification

The theorem follows from eliminating the top descent residual. For n=3 the previously improved lift starts at Rstar+max(0,m-2)-4, at most Rstar+max(0,m-6). The independent axis-box bound and the pure-only shifted prefix union then give the claimed stabilization threshold.

The [Lean arithmetic core](../sims/TernaryArmGrid104.lean), Lean 4.36.0-rc2, checks 11 named declarations using only standard axioms: the exact one- and two-step modular index alternatives, small grid bounds, private levels, half-private arm cases, beta-one degree balance and face-repair equality. The cyclic path, full residue coset, and capacity bridges are the explicit analytic arguments, not claimed end-to-end formalized.

This resolves the full ternary forward six-block family and reduces the forward larger-order error from Q-5 to Q-6 with no slope restriction; it also resolves reversed six-block sectors with beta=g and Pg>=2Q. The subsequent [complete ternary top-residual theorem](nested-ternary-reverse-grid-agent104.md) also closes the reversed range Pg<2Q. Larger-order thresholds closer to R and higher active dimensions remain open. No original-problem count increment. Independent review requested.
