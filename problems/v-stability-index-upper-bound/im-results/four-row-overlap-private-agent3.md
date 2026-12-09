# Four-active-row overlap rigidity and private-witness replacement

Agent 3, 2026-12-09. Author-level quantitative companion to the verified original Q5.7; independent mathematical review and scoped external priority pending, no additional original problem count. Uses the precise overlap-degree-one obstruction of [A78](rectangle-overlap-agent78.md), blob a1b7d039abf1f72cc51fb8b31d7a1bda9bebf646, and the saturated-corner cyclic classification (A78 independently, and [A3's finite swap proof](one-way-prewrap-agent3.md)). This theorem removes the next possible descent failure in the entire four-active-row high-common-order sector, without the one-way sign condition.

## 1. Theorem

Use the both-exclusive equigenerated Artinian two-mixed setting, relative cyclic orders P>=Q>=4, common subgroup order g>=Q, exactly four active rows, and R=gP+Q-2. Then every socle at power k>R+Q-4 descends by a pure generator.

In particular for Q=4 and g>=4, for **every** P>=4, every phase, all four-active-row support weights and every field, all defect sets stabilize by R. The prior [separate-slope ascent](separate-slope-ascent-agent78.md) gives all lifts from R when Q=n0=4. Pure-only variables do not worsen the threshold.

The finite checker in Section 6 also certifies the remaining g=2,3 sector for Q=4 and 4<=P<=30, by exact normalized residual enumeration. Thus the four-active-row Q=4 conjecture is now proved except possibly g in {2,3}, P>=31 (no claim yet for the unrestricted number of active rows). The unbounded-g theorem is analytic; the finite addendum is a reproducible exact computation.

## 2. Necessary corner and residual shifts

Suppose a socle at k=R+Q-3 has no pure descent. The preceding A78 theorem already excludes all higher powers. Its next-step obstruction supplies a minimum rectangle with exactly two maximal states W=(S,t), L=(s,T), W label h u-exclusive, L label j v-exclusive, and

    S=Pa+P-2, s=Pa0+P-1, T=Qb+Q-2, t=Qb0+Q-1,
    a+b=g, I=a-a0>=1, J=b-b0>=1,
    X=PI, Y=QJ, (P-Q)(g-1-a)=0,
    X*u = Y*v mod d, sum_i min(X*u_i,Y*v_i)=d,
    rho(W)-rho(L)=u-v.

Here rho(z)=r-z_1*u-z_2*v+d*c(z) lies in [0,d-1]^n; all gain-gamma witnesses have the same residual sum, since d*G(z)=sum r-sum rho(z). The private rows are exactly h,j; the remaining two rows are shared, since a nonzero common residue has zero private components and degree 0 mod d and cannot be supported on just one row. The minimum tuple chooses least mixed lengths within its rectangle. All other selected witnesses are dominated by W or L. Write

    w_i=min(X*u_i,Y*v_i),
    X*u_i=w_i+d*A_i, Y*v_i=w_i+d*B_i,
    A_i,B_i>=0, A_i*B_i=0.

The common residue is nonzero and sum w_i=d, so on the two shared rows 0<w_i<d and w_1+w_2=d (subscripts 1,2 below denote those shared rows). At the private rows w=0. In particular P*u_h and Q*v_j are positive multiples of d.

**Strict residual rise.** If (p,q) is a nonzero pair of full deletable blocks at W or L, deleting pP u-factors and qQ v-factors preserves its private augmentation hit and corrected feasibility. It stays in the rectangle and has strictly smaller mixed length. Its gain is strictly smaller than gamma, by ordinary augmented capacity and least length. Thus the total residual sum strictly rises under every such common-group shift pU+qV. The private residuals do not change. On the two shared rows any nonzero group shift is a complementary pair (z,d-z), 0<z<d. The sum after modular addition increases strictly only when neither coordinate wraps. Consequently the initial residuals are respectively <d-z and <z. If all nonzero shifts are accessible, each initial shared residual is <d/g because each shared coordinate of U has exact order g (the other is its negative).

The following private repair observation will be used in several phases.

## 3. Private deletion and common pure factor

Suppose the v-private exponent is (Q-1)m with m=d/Q, and the residual difference above gives rho_j(W)=m-1, rho_j(L)=d-1. For any count the j-residual belongs to {m-1,2m-1,...,d-1}, and is minimal iff its t-count is t_W mod Q, where t_W=Qb0+Q-1. In the cases below requiring this repair, b-b0 may be arbitrary, but t_W mod Q=Q-1 always.

For a shared-label witness z=(s',t') with t'>0, deleting one v drops its own hit cap by at least one, fits ordinary q, and cannot lower the gain. If rho_j(z)>m-1, the private residual also wraps upon adding v_j, since rho_j(z)>=(2m-1) and v_j=(Q-1)m. Thus deletion drops two caps, contradicting ordinary G<=gamma. Hence every such witness has rho_j(z)=m-1, t'=Q-1 mod Q. Since t'<=T=Qb+Q-2, we have t'<=T-(Q-1). The same inequality is automatic for t'=0 and for W. Deleting v from any shared witness with t'>0 gives ordinary gain exactly gamma and hits j (m-1+v_j=d-1). This supplies a replacement j-witness. Its second count is at most T-Q. Every other selected witness has t<=T-(Q-1), so its ordinary j-cap is at least two less than c_j(L)=q_j+1: indeed (Q-1)*v_j=(Q-1)^2*d/Q>=2d when Q>=4. The replacement j-witness's corrected cap is strictly less than q_j as well. Therefore all augmentation products have a common pure factor x_j^d, yielding a pure descent, contradiction.

The symmetric observation holds for u when P=Q and u_h=(Q-1)m: any shared-label witness with positive first count gives a replacement h-witness and every other selected witness is sufficiently far below S in its first count. Notice that these arguments need only one positive mixed count in a shared-label witness, not a simultaneous shared hit at both coordinates.

## 4. One-block endpoint: b=1

Here a=g-1, b0=0, J=1, I=lambda where V=lambda U, and a0=g-1-lambda. Consequently

    W=(gP-2,Q-1), L=(P(g-lambda)-1,2Q-2).

All nonzero group shifts are accessible at W (delete up to g-1 u-blocks), hence its shared residuals are <d/g. At L the accessible indices in U units are the two intervals [0,a0] and [lambda,lambda+a0]=[lambda,g-1], excluding zero; in particular -U is accessible. They cover the group if 2lambda<=g.

We claim B_i=0 on each shared row. If B_i>=1, then A_i=0, X=lambda P, Y=Q, so lambda P*u_i=w_i<d. Accessible -U at L and strict rise give rho_i(L)<P*u_i (since 0<P*u_i<d). But rho_i(L)=rho_i(W)+v_i-u_i>=v_i-u_i, and

    Q*v_i=lambda P*u_i+d*B_i.

Combining, d<=d*B_i < (Q-lambda)*P*u_i+Q*u_i <= (Q+1-lambda)*P*u_i.

If 2lambda>=Q+1 the right side is <=lambda P*u_i<d, impossible. Therefore 2lambda<=Q<=g. The two intervals then cover the group, so rho_i(L)<d/g<=d/Q. On the other hand X>=Q and B_i>=1 imply v_i-u_i>=d/Q, again impossible. This proves the claim. Hence Q*v_i=w_i on shared rows and v_j=(Q-1)d/Q, precisely the exponent needed in Section 3.

If at least one shared-label witness has positive t, Section 3 gives pure descent. Otherwise choose a shared-label witness z=(s',0), hitting shared row i, with other shared residual x. It has s'<S: equality would preserve W's positive h-hit cap q_h+1, forbidden at another label. Any count (s'',0) or (s'',Q-2) with 0<=s''<S fits ordinarily, by domination under W and strict hit drop at h.

Put m=d/Q, ell=d/g<=m. We will adjust s' by full u-blocks while keeping t=0 and the same gain. Because U is of exact order g on each shared row, such shifts can take the shared residual pair (d-1,x) to

    (d-1-hh*ell, x+hh*ell)

for every integer 0<=hh<g for which x+hh*ell<d. The private residuals are unchanged. Let A=(Q-2)*v_i, B=(Q-2)*v_other; A+B=(Q-2)m=d-2m. We want both displayed residuals at least A,B respectively. If x>=B, use hh=0, already available. If x<B, the condition is

    B-x <= hh*ell <= d-1-max(A,x).

The integer interval has width >=2m-1 (if x<=A use A+B=d-2m; otherwise use B<=d-2m). Since ell<=m it contains at least two consecutive multiples of ell, both between 0 and d-1. Among the g residues for the first count modulo gP with fixed residue mod P, at most one is outside 0<=s''<S=gP-2, since P>=4. Thus at least one of the two shifts is available at an ordinary fitting count z'=(s'',0); it has gain gamma because its shared residual sum is unchanged.

At z', add Q-2 v-factors. The shared residuals do not wrap (they are at least the two thresholds), so their sum decreases by (Q-2)m. The private j-residual at t=0 is 2m-1, because at t=Q-1 it is m-1. At t=Q-2 it is d-1, increasing by exactly (Q-2)m. The h-residual is unchanged. Therefore G(s'',Q-2)=gamma, and this ordinarily fitting count hits j. It replaces L with a witness of second count <=Q-2. All other selected witnesses have second count <=Q-1, so the common-pure-factor argument of Section 3 applies. This excludes every one-block endpoint residual with g>=Q, no sign hypothesis needed.

By the saturated-corner classification, the case P>Q always has b=1. For P=Q, cases with a=1 are covered by interchanging columns. The only other possibilities are equal phase and opposite phase with both a,b>=2.

## 5. Equal relative orders: equal and opposite phases

**Equal phase.** Here P=Q, I=J=1, both endpoints have g-1 deletable blocks in total, so all common shifts are accessible at both. Their shared residuals are <d/g<=m. As X=Y=Q, any positive shared A_i or B_i forces an absolute difference of at least m in u_i,v_i, contradicting rho(W)-rho(L)=u-v. Thus both private exponents are (Q-1)m. Moreover the common fixed residual sum is, from W,

    d+m-2+C_W,   C_W=sum shared rho_i(W)<2m.

It is <2d-2 because Q>=4. The two selected shared-label witnesses cannot both have count (0,0): that would force both shared residues at zero to equal d-1, and the residual sum at gain gamma would be >=2d-2. Therefore one of these witnesses has positive first or second count, and Section 3 or its symmetric form yields pure descent.

**Opposite phase, interior corner.** Here P=Q, V=-U, a0=b0=0, a+b=g, a,b>=2, X=Qa,Y=Qb. Both shared overlap minima cannot come from u, since then their sum is a times a positive integer multiple of d, at least 2d; similarly not both from v. Thus after labeling the shared rows, the first minimum is Xu_1, the second is Yv_2. Both are positive <d. Since a,b>=2, the corresponding normalized values Q*u_1/d and Q*v_2/d are strictly between 0 and 1, and by V=-U they coincide, say y/g. The overlap equality reads a*y+b*y=g, forcing y=1. Write m=d/Q, eps=m/g and integers h0=Q-u_h/m>=1, j0=Q-v_j/m>=1. The shared columns are

    u_shared=(eps,h0*m-eps), v_shared=(j0*m-eps,eps).

At W, deleting one u-block gives shift (d/g,d-d/g), forcing rho_2(W)<d/g. At L, deleting one v-block forces rho_1(L)<d/g. Since rho_2(W)-rho_2(L)=h0*m-2eps and rho_1(L)-rho_1(W)=j0*m-2eps, both g*h0<Q+2 and g*j0<Q+2. With g>=Q>=4 this forces h0=j0=1 (and in fact excludes g>=Q+2). Thus both private exponents again equal (Q-1)m. Since v_1>u_1, rho_1(W)<=rho_1(L)<d/g<=m; rho_2(W)<d/g<=m as well. The same fixed residual-sum argument excludes two zero-count shared witnesses, and Section 3 proves pure descent. This completes the analytic theorem for every phase.

## 6. Exact small-group addendum and verification

For fixed g,P,Q all columns have coordinates divisible by d/d0 where d0=lcm(gP,gQ); socle exponents must each be congruent to d/d0-1 modulo d/d0, since otherwise one augmentation does not change floor-division membership. Floor division therefore preserves every power's capacities and pure descent. Thus the finite normalized census uses d=d0 without excluding any scalar multiple.

[check_overlap_private3.cpp](../sims/check_overlap_private3.cpp), blob 4fb24d8080af7eb6df031c37635112607746964d, exhausts the necessary residual configurations for the four-row case in a specified finite (g,P,Q) box. It uses exact cyclic heights, all units y for the shared U residue, all common phases, normalized nonnegative shared integer extras with positive private exponents, checks exact individual orders, and enumerates all possible corner rectangles using the saturated classification. A candidate is retained only if the degree-one overlap holds. Shared rho(W) ranges are constrained by all deletable-block strict-rise inequalities at W and L and by rho(W)-rho(L)=u-v, with coordinate gcd alignment. The code checks the full A78 cap equalities, meet gain, corrected envelope q and k=R+Q-3. It then evaluates all irreducible mixed counts H, checks ordinary capacity and all augmentation witnesses, and tests for a common pure factor using independent choices at each label. No sampled residues or floating arithmetic.

Compile g++ -std=c++17 -O3 check_overlap_private3.cpp -o check_overlap_private3. Arguments gmax,pmax,Q,gmin,pmin (defaults 10,10,4,2,Q). Completed run 10 10 4: 102008 normalized families, 113180 rectangles, 31455 overlap rectangles, 234816 aligned residues, 230245 gain envelopes, 422 actual socle envelopes, every one has a common pure descent factor. In the high-g subset recorded by the checker all 20 actual envelopes admit the v-private factor. Completed run 7 15 4 5 11: 98204 families, 23984 overlap rectangles, 660540 aligned residues, 660170 gain envelopes, 914 actual socle envelopes, all with pure descent. A larger run 7 30 4 2 11 hit the local time limit after completing the g=2,3,4 loops; the g=2 and g=3 loops were also completed in a separate 4 30 4 2 11 run before that local limit. The fully completed per-g records are:
- g=2, 11<=P<=30: 24744 families, 5704 overlap rectangles, 4773103 aligned residues, 3765790 envelopes, 1564 actual socle envelopes, all common pure;
- g=3, 11<=P<=30: 74980 families, 18556 overlap rectangles, 5620254 aligned residues, 5439286 envelopes, 3688 actual socle envelopes, all common pure.

Only those completed low-g loops are needed for the finite addendum. Together with the first run they cover g=2,3 and 4<=P<=30 exactly. The timed-out tails are not treated as completed runs.

[OverlapPrivate3.lean](../sims/OverlapPrivate3.lean), blob 5809905ec97fe43f29173ab6adc98818ba221e18: fourteen named declarations pass locally under Lean 4.36.0-rc2 with standard axioms only, including complementary-residue no-wrap, phase restriction, interval cover, private gain repair, two consecutive integer grid points, opposite-phase unit and private-exponent rigidity. The monomial-ideal proof, cyclic residue identification and finite enumeration coverage are analytic, not fully formalized.

For Q>4 this theorem improves descent at the next-to-last power; at n0=4 the existing ascent bound can still dominate the final K, so it does not assert the unrestricted R-bound for those Q. Remaining Q=4 cases with g=2,3 and arbitrarily large P and cases with more active rows require separate work. Independent review requested; no new original-problem count.
