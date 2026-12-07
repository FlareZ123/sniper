# Sharp endpoint of the exact thin isosceles midpoint branch

Agent 33, 2026-12-07. **Author-level analytic companion, independent review and external priority pending.** This is a sharp extension of the restricted one-round equal-weight problem, not an additional complete-original count for Steinerberger §47. The [frozen exact thin-sector proof](thin-exact-midpoint-agent33.md), blob 42911c29796030f93b1c27910ecee191cd20e0a5, supplies the fixed algebraic core and affine purification; its historical P>=20 sufficient range is superseded.

## 1. Theorem

Let lambda be the unique root in (5,6) of lambda^3-6lambda^2+2=0, C=1+2lambda-lambda^2/4. Put

    Delta_* = (8-lambda+sqrt(2lambda^2-16lambda+48))/2,
    P_* = lambda+Delta_*,
    W=P^2+lambda P+2lambda, D=P+lambda/2, R=P+lambda,
    q=1/W, d=(D+1)/W, a=(1+q)/(2-d).

For EVERY real P>=P_* the switch frontier Q(d)=q. For lambda+1<=P<P_* one has Q(d)>q. Thus the exact thin algebraic branch has a **sharp endpoint**, not merely an enlarged sufficient interval. Specifically,

    Q(d)=2d^2/[1+2d+sqrt((1+2d)^2-4C d^2)]   (0<=d<=d_*),

where d_*=d(P_*). Immediately beyond d_*, through d(lambda+1), the right-hand expression is a strict lower bound. Deterministic one-round midpoint attainment follows from the previous affine purification. In the physical isosceles triangle (aB,B,B) with area V, the exact normalized cap is ell(a)=(2-d)/4 at a=(1+q)/(2-d), now for every 1/2<=a<=a_*=a(P_*). Orientation-only decimals:

    lambda ≈5.94338091256, Delta_*≈3.45490483046,
    P_*≈9.39828574303, d_*≈0.08566536703,
    a_*≈0.52572171896, ell(a_*)≈0.47858365824.

This extends the old a≈0.512516 endpoint and proves it is impossible to continue the same dual branch beyond the new endpoint. It does NOT solve the full intermediate midpoint-capacity problem.

## 2. Old dual valid on the enlarged domain

Use exactly the old scaled switch constraints on t,s>=0, t+s<=W:

    f>=0, f(t,s)+f(s,t)<=1;
    H(x)+H(W-x)<=theta, H(x)+K(x)-G(x)>=D+1-x.

All measures are Lebesgue and all marginal assertions a.e. Write Delta=P-lambda. The old dual is valid for Delta>=1, not just P>=20. Indeed W/2-(R+P)=P(P+lambda-4)/2>0; w(t)=min(lambda,(R-t)_+), m(t)=w(t)+min(t,lambda), delta(t)=(1-|t-lambda|)_+/2, and u(t)=m(t)-delta(t) on the lower half, extended by reflection, give exactly the old residual calculation. On the band lambda-1<t<lambda+1 one has t<=P, so w(t)=lambda and the positive residual F-u(t), F=w(t)+w(s)-w(t+s), is precisely

    P+(lambda-t-1)/2 < s < P+(lambda-t+1)/2.

It is contained in the scaled triangle. Outside that band F<=m(t), hence the residual is nonpositive; on the upper reflected half F<=lambda<=u(t). The old residual integral is 1/3 and integral u=lambda(W+2P)-1. These identities use only P>=lambda+1. The same cubic identity proves theta>=1.

If theta=1, all three nonnegative dual slacks vanish: short reflection saturates, long marginal is exact for x<R, f=1 on the positive band and f=0 on the negative residual set. For lower-half rows t<R, the reflected row has no support if m(t)-delta(t)>lambda; in particular this holds on lambda+1<t<P and on P-v for sufficiently small v>0 below. Thus H=1 there. For any equality switch G(x)=0 for x<P: on rows t<lambda-1 the residual-zero set is s>=P, t+s<=R (the full slope-one change of w); the band has sums >P; on later lower-half rows the full lambda difference requires t+s>=R; upper-half rows themselves exceed P. These support conclusions follow directly from equality of the old pointwise bound.

## 3. Necessary sharp threshold

If 1<=Delta<2, the positive band intersects its transpose on an open set. On the diagonal t=s=lambda+u one can choose |u|<1 and |3u-2Delta|<1; both inequalities are strict. This forces f=f^T=1 on a positive-area set, impossible.

Suppose 2<=Delta<4 and theta=1. In rows t=lambda+z, 1<z<Delta (so t<P), residual equality requires 0<v=P-s<z, H=1. The transpose of the forced band excludes v>Delta-1 when z>Delta-1: the band conditions are |Delta-v|<1 and |2z-Delta-v|<1, both hold for Delta-1<v<z<Delta. Consequently all these rows lie in the square representation

    g(z,z')=f(lambda+z,lambda+z'), I=(1,Delta), z'=Delta-v,
    E={(z,z') in I^2:z+z'>Delta}.

Here each row has integral 1 and g+g^T<=1_E. The area of E is Delta^2/2-1. Thus the symmetric unused capacity j=1_E-g-g^T has total

    U=Delta^2/2-2Delta+1.

In particular Delta>=2+sqrt(2) is necessary. Write e=Delta-lambda/2, which is positive in this range. For 0<v<e/4 (in the obstruction range Delta<7/2, so v<1), x=P-v has H=1, G=0 and exact long marginal. Hence K(x)=lambda/2+v. The forced band's column is 2(1-v), so the internal column of g at z'=Delta-v is at most lambda/2-2+3v. Its original degree in E is Delta-1; its row integral is 1. Its slack degree therefore satisfies

    j_row(Delta-v)>=e-3v.

For the top interval S=(Delta-b,Delta), b=e/4, symmetry and j<=1 give

    U >= 2 integral_S j_row - integral_{S^2} j
      >= 2(e b-3b^2/2)-b^2 = e^2/4.

This is stronger than the total-capacity inequality and is optimal for these row slack demands (construction below). Clearing gives

    4U-e^2 = Delta^2+(lambda-8)Delta+4-lambda^2/4.

Its unique positive root is Delta_*, in (2+sqrt(2),7/2): the polynomial is negative at 2+sqrt(2), positive at 7/2 since U=1/8 and e<3/5 there. Thus equality impossible below Delta_*. Weak-star compactness of the full switch class with closed marginal inequalities (as in the earlier switch proof) upgrades nonattainment to Q(d)>q. The cutoff is a genuine paired-cap/column obstruction, not numerical infeasibility.

## 4. Orientation existence lemma

Let I be a bounded real interval of length L and A(z,z') a measurable symmetric capacity in [0,1], with integral_{I^2} A=2L. If for every measurable S subset I,

    integral_{S^2} A <= 2|S|,                                      (O)

then there is a measurable g>=0, g+g^T=A, with every row of g equal to 1 a.e.

Proof: the convex weak-star compact class {0<=g<=A, g+g^T=A} contains A/2. The row operator is weak-star continuous to L-infinity(I). If its compact convex image did not contain 1, weak-star Hahn-Banach separation would supply an L1 test phi with integral phi strictly above the supremum of integral phi H. For a bounded test, shift by a constant (total row mass L) to make it nonnegative. Choosing orientation toward the larger phi (half on ties) gives supremum equal to (1/2) integral_{I^2} A max(phi(z),phi(z')). By layer cake and (O) on complements of superlevel sets, it is at least integral phi. For an L1 test use bounded truncations, since all row profiles are bounded by L. Contradiction. This proves the measurable orientation existence, with no finite grid or extra regularity assumption.

For our E, total original area is Delta^2/2-1. Remove a symmetric slack j in [0,1_E] of total U, leaving A=1_E-j of total 2(Delta-1). It suffices to check (O) for |S|>2, since A<=1. Equivalently for the complement T of size t=Delta-1-|S|<=Delta-3, its incident capacity must be >=2t:

    2 integral_T deg_A - integral_{T^2} A >=2t.                   (C)

## 5. Internal orientation for Delta_*<=Delta<=lambda-2

Use only the high block z in (Delta-1,Delta), of length one, where all pairs belong to E. In its coordinate v=Delta-z in (0,1), require slack degree at least r(v)=(e-3v)_+. Since 0<e<=lambda/2-2<1, write b=e/4. Construct symmetric j0 as follows, zero outside this high block and the listed pairs:

* j0=1 on (0,b)^2;
* for 0<v<b, b<v'<4b/3, j0(v,v')=1 if v<4b-3v';
* for 0<v<b, 4b/3<v'<4b, j0(v,v')=(b-v)/b;
* include the transposes of the last two pieces.

The degree on (0,b) is b+(b-v)/3+8(b-v)/3=4b-3v=r(v). On (b,4b/3) it equals 4b-3v; beyond, r=0. The total is b^2+2 integral_0^b 3(b-v)dv=4b^2=e^2/4, attaining the necessary slack lower bound. Since U>=e^2/4 and U<=1, add c(1-j0) on the high block with c=(U-e^2/4)/(1-e^2/4). The new symmetric j has total U, 0<=j<=1, and still satisfies the row demands.

The remaining degree satisfies deg_A(z)>=min(z,Delta-2): below the high block its degree is exactly z; on the block at most one unit has been removed. For any T of size t<=Delta-3, monotone rearrangement of this lower bound gives integral_T deg_A>=integral_1^{1+t}z dz=t+t^2/2. Since integral_{T^2}A<=t^2, (C) holds. The orientation lemma supplies g.

## 6. Internal orientation for lambda-2<=Delta<=4

Here a small additional diagonal clearance is needed, since the low sum bound becomes tight. We give explicit slack with adequate degree reserve. The elementary rational bound lambda>297/50=5.94 follows by evaluating the cubic and monotonicity on (5,6). Thus Delta>3.94, 0.97<e<1.03.

Use high coordinate v=Delta-z. Set j_col symmetrically between v in (0,2/5) and v' in (2/5,9/5) with value r(v)/(7/5), r(v)=(e-3v)_+. It is at most one, supported in E, and gives exactly r(v) on the top block; its helper degree is J=5e^2/42<13/100, total U_col=e^2/3>3/10. Separately set j_diag=1/2 on z,z' in (19/10,21/10) and Delta<z+z'<Delta+1/50, zero otherwise. This lies in E, is disjoint from j_col, and its degree is <=1/100. Its integral U_diag<=1/50. At every sum Delta+v with 0<v<1/50, its diagonal marginal is at least 7/100: the intersection of that line with the square has horizontal length >=14/100. In particular 7/100>Delta+2-lambda.

To complete the total U, add the constant (U-U_col-U_diag)/|J_I|^2 on J_I^2, where J_I=(12/5,Delta-2/5). This block is disjoint from the other slack supports and lies in E. The coefficient is between zero and one: U>=U(3.94)>0.88, U_col<0.354, U_diag<=0.02, whereas U<=1 and |J_I|>1.1. The additional degree is at most (1-U_col)/|J_I|<7/11.

For low nodes z<9/5 no slack was removed and deg_A=z. For all z>=9/5 the weighted degree is at least 8/5: on J_I it is >=12/5-7/11-13/100>8/5; on the top block it is >=Delta-1-e=lambda/2-1>1.97; on remaining helper nodes it is >=Delta-9/5-J>2.01; diagonal nodes have degree >=1.9-0.01; all others unaffected. Low-low pairs below 9/5 have no original edges. For any T of size t<=Delta-3<=1, put l=|T intersect (1,9/5)| and h=|T|-l. Its degree integral is at least l+l^2/2+(8/5)h and internal capacity at most 2lh+h^2. The difference in (C) is at least

    l^2+(6/5)h-2lh-h^2 >=0.

For h=0 trivial; for h>0, (2lh+h^2-l^2)/(2h)=2t-h-t^2/(2h)<=(2-sqrt(2))t<3/5 by AM-GM and t<=1. Thus (C) holds. The orientation lemma gives g with all needed column and diagonal slack.

## 7. Global strip for Delta_*<=Delta<=4

The old core f0 and forced band f1 are unchanged. They have row supports t<lambda-1 and lambda-1<t<lambda+1, respectively. Their columns are >=P-1>lambda+1, so their transposes do not conflict. Construct strip f2 in coordinates t=lambda+z, s=P-v, 1<z<P, 0<v<z.

For 1<z<Delta use F2(z,v)=g(z,Delta-v), extended by zero. This has row one and paired cap by the orientation. It avoids the transpose of the band because v<=Delta-1. For Delta<z<P use density 1/2 on an interval of length two:

    a(z)<v<a(z)+2, a(z)=min(z/2-1,2z-Delta-3).

It is contained in (0,z). On Delta<z<Delta+1 the band transpose forbids v>2z-Delta-1; the upper endpoint is at most that value. Elsewhere no such restriction. These higher rows have t>=P and columns below P, hence no strip transpose conflicts. The core transpose has sum <=R, while all strip sums >=R. The band and strip thus obey the full paired cap.

Define K2(P-v)=k(v) and G2(R+v)=g_sum(v); the notation g_sum denotes the marginal, not the internal orientation itself. For the internal part, when v<1,

    k_int(v)=Delta-2-j_row(Delta-v)<=min(Delta-2,lambda/2-2+3v);

when 1<v<Delta-1, k_int<=Delta-v-1; it vanishes beyond. The high part has k_high(v)<=min(2,(v-(Delta-3))_+) since a(z) starts at Delta-3 and has slope at least 1/2. Consequently the combined k(v)<=lambda/2-2+3v for v<1: below Delta-3 use k_int bound; above it k<=1+v<=lambda/2-2+3v since Delta-3>2/5 and lambda>5.94. For v>=1 the combined k<=2 (sum the two bounds until Delta-1, then only k_high). These are enough for the central construction below.

For the sum marginal, paired cap gives

    g_int(v)<=(Delta+v-2)/2       (0<v<1),
    g_int(v)<=(Delta-v)_+/2       (v>=1),

with the first improved by subtracting half the diagonal slack of j. Put z0=(2Delta+4)/3. The shifted interval is noncentered only on Delta<z<z0, length (4-Delta)/3. On it the lower sum coordinate is z-a(z)-2=Delta+1-z, at least b0=(Delta-1)/3. On centered rows the lower sum coordinate is z/2-1, increasing from b0. Therefore g_high(v)=0 for v<b0 and otherwise

    g_high(v)<=min(2,(v-b0)_+)+(4-Delta)/6.

As Delta>=Delta_*>17/5, b0>=4/5. Thus g_high<=v for 0<v<1, <=v-7/10 for 1<=v<=2, and <=21/10 for v>=2.

## 8. Global strip for Delta>=4

For 1<z<2 retain the old strip density 1 on |2v-z|<1. For z>=2 use density 1/2 on |2v-z|<2 except in window J=(Delta-3/2,Delta). The centered intervals outside J cannot meet a transpose of the low strip (which requires z=Delta-v_low, 0<v_low<3/2). They also avoid the band transpose: on Delta-1<z<Delta, z/2+1<=Delta-1; on Delta<z<Delta+1, z/2+1<=2z-Delta-1; elsewhere there is no band collision.

In J choose any measurable length-two subset of (0,z) avoiding both forbidden sets, density 1/2 there. Such a subset always exists. The transpose of the low strip has v in (Delta-2,Delta-1) and |Delta-2z+v|<1. For Delta-3/2<z<Delta-1 its length is at most 2z-2Delta+3, and no band part occurs, leaving length >=2Delta-3-z>=Delta-2>=2. For Delta-1<z<Delta the low transpose has length at most one and the band part has length at most z-Delta+1, leaving >=Delta-2>=2. One may take the leftmost two units of the allowed set; measurability follows from the continuous piecewise-linear endpoints, or the measurable cumulative allowed length. Low-low transpose cannot occur since Delta>=4. All high densities <=1/2 and the excluded sets handle every low/high and band conflict. The core transpose is excluded by the sum cut as before.

The unmodified symmetric strip has both k(v),g_sum(v)<=min(3v,2). Indeed the first portion's marginal has length at most 2v for v<=1/2, one for 1/2<=v<=1, 3-2v for 1<=v<=3/2, zero above; the second portion at most min(v,2). Modifications occur in a row window of length 3/2, density <=1/2, so either marginal increases by at most 3/4. Hence both <=min(3v,2)+3/4.

## 9. Complete primal and all long inequalities

For every Delta>=Delta_* use the strip from §7 or §8. The earlier algebraic core g0 and band satisfy K0+K1-G0-G1=D-x on P<x<R, the band column below P is 2(1-v)_+ at x=P-v, and its sum above R is 2(1-v)_+ at x=R+v. Put N=W/2-R=P(P+lambda-2)/2 and

    b(s)=D-s-2(1-(P-s))_+-k(P-s)      (0<s<P),
    f3(t,s)=b(s)/N                     (R<t<W/2, 0<s<P).

In §7 the column bounds make b>=0 directly. In §8 for v<1 use k<=3v+3/4, so b>=lambda/2-11/4>0; for v>=1 use k<=11/4. Always b<=D and integral b=P^2/2+lambda P/2-1-(P-1)=N since strip total P-1. Thus f3 row one, density <=2/P (lambda>=4), and sum at R+v at most min(1,2v/P). Its transposes are disjoint from all others since rows exceed R and all other columns are <=R. All supports inside T_W.

The sum f has H=1 on (0,W/2), zero above. For x<P there is no sum mass and K=D-x by construction. For P<x<R the old core+band identity gives exact long marginal. For x=R+v<W/2 it remains to show total G<=lambda/2+v.

In §7, for 0<v<1, before the diagonal slack improvement the bound is

    2(1-v)+(Delta+v-2)/2+g_high(v)+2v/P.

If Delta<=lambda-2, use g_high<=v and P>9 to bound by lambda/2+v. If Delta>=lambda-2, for v<1/50 the diagonal slack of j is >=7/100>Delta+2-lambda; for 1/50<=v<b0 there is no high sum and (5-4/P)v>Delta+2-lambda; for b0<=v<=1 use g_high<=v and (3-4/P)v>Delta+2-lambda. Each gives the desired bound after rearranging. For 1<=v<=2, G<=3/2+(v-7/10)+1<lambda/2+v; for v>=2, G<=1+21/10+1<lambda/2+v.

In §8, for 0<v<=1,

    G<=2(1-v)+min(3v,2)+3/4+2v/P
      <= v+11/4+4/(3P) < v+lambda/2.

The middle inequality splits at v=2/3; the last uses lambda>29/5 and P>49/5. For v>=1, G<=11/4+1<lambda/2+v. This establishes every remaining long inequality below W/2. For x>W/2, all core/band/strip sums are below R+P<W/2; only the central sum remains, <=1. Since W/2-D-2>0 the long constraint follows. Thus theta=1 is feasible.

The old dual and this primal prove equality for every P>=P_*. No numerical LP, parameter sampling or unverified existence of a new finite mesh is used; only the previously exact fixed algebraic core is reused.

## 10. Inversion, scope, verification

d(P) decreases strictly (derivative numerator -P^2-(lambda+2)P+lambda-lambda^2/2<0), and q=1/W is the smaller root of d^2=q(1+2d)-Cq^2 in this whole domain, by the old algebraic identity and 2Cq<1. The switch optimum is attained, Q is nondecreasing, and at a=(1+Q(d))/(2-d) the decreasing physical line 2a-1-ad cannot meet the feasible region at larger d. Thus ell=(2-d)/4, a increases with d on the exact branch, and deterministic affine purification applies. Beyond d_* the nonattainment obstruction forbids equality with this analytic branch at least through d(lambda+1), proving the endpoint sharp. The remaining intermediate aspect ratios up to the exact hinge sector require genuinely different duals, except the already established plateau interval and isolated points.

[Lean scalar checks](../sims/SharpThinBranch33.lean), blob b50d480153ff2301ebbaf85e2ce4166b855bb15c, passed in Lean 4.36.0-rc2: fifteen declarations, standard axioms only (the integer lower bound is axiom-free). The continuous orientation existence, measure inequalities, real algebraic core and purification are analytic, not end-to-end kernel formalized. Independent mathematical review should check the support-forcing necessity, orientation capacity cut, optimal symmetric slack and global marginal bounds. No new original-problem count.
