# All-height cubic exclusion for mixed-ear terminal switches

Agent 142, 2026-12-15, issue #5406. Author-level analytic result, independent review pending. This completes the mixed straddling/nonstraddling two-ear path algebraic obstruction at every height and n=k-1>=5, under the actual tail localization and ordered-slot geometry of [A97](cutoff-star-tail-rank-agent97.md) and [A42](terminal-switch-rank-agent42.md). Together with [same-side](two-tail-same-side-irreducibility-agent142.md) and [opposed](opposed-two-tail-cubic-agent142.md) no-switch theorems, it excludes ALL complex cubic divisors on that mixed-ear path class. It does not assert the full Q1 exponent: other ear configurations and arithmetic remain.

## 1. Notation and inherited geometry

Use A97's six-coordinate chart a,b,c and p0=(1,0),q0=(0,1). Root terms are G((p0-q0).c)+G(p0.a)+G(q0.b)-e1 G(q0.b+p0.c)-e2 G(p0.a-q0.c), G(T)=binom(h+n-T,n). Group a updates p to p+q, with singleton R=(p+q).a, diagonal D=p.a+q.b, joins D+q.c,R-q.c. Group b updates q to p+q, with R=(p+q).b, D=p.a+q.b, joins D-p.c,R+p.c. Included terms are frozen on the actual cell.

Normalize the left incomplete tail to group a, length ell, with both incoming diagonals omitted and D/R masks nondecreasing from root e1/e2. The complete middle has arbitrary word and at most its first incoming diagonal omitted (flag delta). End its parents at P,Q, det(P,Q)=1. Right incomplete tail has t>=1 steps of one group followed by a single final opposite-group update. All its incoming diagonals are omitted. D/R masks are nonincreasing through the final triangle (the geometric slots are the same D/R slots in both groups, as in A42). Let x_L,z_L count left D/R, y,z count pre-final right D/R. Final D/R flags d,r. Thus d=1 implies y=t, r=1 implies z=t. Write

    epsilon=1-e1, gamma=1-e1-x_L-delta,
    A_vec=(1-e1)p0+(ell-x_L)q0.

As A42 notes, gamma<=0 unless the middle is empty and x_L=delta=e1=0. If e1=1 then x_L=ell. Let I_L be the set of indices i in 0..ell whose singleton remains unmatched at c=0 (root index 0 if e2=0, later indices if their R join is omitted). Let J_L comprise i-1 for included left D joins at i=1..ell, and ell if delta=1. Thus I_L is an initial prefix, J_L a terminal suffix. If delta=0, adjacency forces the final left R included whenever the middle is nonempty, so I_L does not extend past the possible last index ell-1 of J_L. Whenever the middle is nonempty and J_L empty, the left tail is empty and root complete: otherwise x_L=0 and the preceding triangle is incomplete, forcing delta=1. If the middle is empty, do not use that implication.

At c=0 all complete triangles cancel identically; all other moving terms are precisely unmatched singletons and negative retained D-slot terms, plus the possible omitted first middle diagonal. The proper-deficit F has F(0)!=0.

## 2. Same-side pre-final tail (group a then final b)

P'=P+tQ, s=P+(t+1)Q. If Q=q0, the entire word is one switch, handled by [one-switch monodromy](one-switch-monodromy-agent142.md). Assume Q!=q0, let B=Q_x>0 and kappa=P_x+(t+1)B, so s.b=(kappa Y-X)/B with X=q0.b, Y=Q.b. On a=c=0 the polynomial is

    gamma G(X) - W G(Y) + (1-r)G(s.b) + constant,    W=y+d.

Its degree-n moment's c-gradient divided by n at a=c=0 is, with m=n-1,

    A_vec X^m - (P+yQ)Y^m + P'[d Y^m-r(s.b)^m].

These identities follow by the same telescoping as the same-side no-switch theorem (the final b contributes +d P'Y^m-r P'(s.b)^m). Since Q!=q0, the middle is nonempty and gamma<=0.

If r=1 and gamma,W are both nonzero, the b-plane is a separated two-binomial polynomial, of degree n and no cubic by A60. If r=1, W=0, use X=0, Y>0 as a constant line; the c-gradient is a negative sum of nonzero nonnegative vectors. If r=1, gamma=0,W>0, use Y=0,X!=0. The c-gradient is A_vec X^m-P'(s.b)^m, nonzero: A_vec is zero or has slope <=ell, whereas P' has slope >ell. (When e1=1 A_vec=0.) Each constant-line first jet proves absolute irreducibility as in the one-tail theorem.

If r=0 and exactly one of gamma,W is zero, use the separated binomials in the two independent forms X,s.b or Y,s.b. If both are zero, use s.b=0, Y>0, X=kappa Y. Then the c-gradient is (kappa^m A_vec-P)Y^m, nonzero. If A_vec is parallel to P and nonzero, e1=0, x_L=0 and P=p0+ell q0 by slope order and primitivity, so A_vec=P, kappa>1. This covers all except r=0, gamma<0,W>0.

### 2.1 Private pair resolves the remaining case

Use c=0 and Q.a=0. Put u=P.a. Then p_i.a=alpha_i u for p_i=p0+i q0, alpha_i=det(p_i,Q)=Q_y-i B, all strictly positive for i<=ell. Every right a singleton equals u; every right D equals L=u+Y. The final unmatched b singleton has argument S=(kappa Y-X)/B. Let K=X+kappa u, so S=(kappa L-K)/B. The restriction is exactly a separated polynomial in L,u at fixed real K:

    f_K(L)+H_K(u),
    f_K(L)=G((kappa L-K)/B)-W G(L),

    H_K(u)=sum_(i in I_L) G(alpha_i u)+(t-z)G(u)
            +epsilon G(K-kappa u)
            -sum_(i in J_L)G(K+(alpha_i-kappa)u)+constant.

Its pair leading coefficient (kappa/B)^n-W is strictly positive up to G's leading sign: kappa/B>t+1>=W. By A60's generic shifted-pair monodromy proof, f_K is Morse for generic K, because the slope ratio kappa/B has square !=1. The proof of the private-pair theorem uses only nonconstancy, not full degree n, of H_K when the moving pair has degree n: the base-change index is <=deg H_K<=n. Thus it suffices to show H_K is generically nonconstant.

If epsilon=1 and H_K were constant in u for all K, compare top homogeneous K^(n-j)u^j for j=1,2,4 (all j<n because n>=5). Writing beta_i=alpha_i-kappa, these identities say

    sum beta_i=-kappa,   sum beta_i^2=kappa^2,   sum beta_i^4=kappa^4.

The second and fourth give sum_(i<j) beta_i^2 beta_j^2=0; as all are real, exactly one beta is nonzero, and the first forces that beta=-kappa. This contradicts alpha_i>0. Hence H_K is nonconstant generically.

If epsilon=0, the K^(n-2)u^2 coefficient forces every beta_i=0 if H_K is constant. Distinct alpha_i and gamma<0 then imply |J_L|=1. Any term from I_L or t-z gives a nonzero leading u^n coefficient of the remaining positive sum, so the sole exception has I_L empty, t-z=0. Here e1=e2=1, x_L=ell, ell+delta=1, and J_L={0}, so alpha_0=Q_y=kappa. Thus it is enough to handle precisely the following three-variable restriction on c=0, without Q.a=0:

    F=G(S)-G(L0)-sum_(j=0,...,W-1) G(D0+j v)+constant,
    L0=p0.a+q0.b, D0=P.a+Q.b, v=Q.a,
    S=(kappa D0-L0-P_y v)/B.

The displayed identity for S uses p0=Q_y P-P_y Q and Q_y=kappa. L0,D0,v are independent. Vary L0; only -G(L0),G(S) move. Their relative offset is (kappa D0-P_y v)/B, a nonzero linear form. On its kernel D0=P_y v/kappa, the complementary leading moment is a nonzero sum of same-sign powers of (P_y/kappa+j)v: P_y>0, since Q_y=kappa>=3 cannot hold with P_y=0 and det(P,Q)=1. A60's private-pair theorem applies, including the leading-cancellation possibility B=1 and even n. This resolves the rare exception and completes the same-side final-switch theorem.

## 3. Opposed pre-final tail (group b then final a)

Write p=P_x>=1, lambda=P_y/p>=ell, mu=Q_x/p>=0, kappa=(t+1)p+Q_x. If p>=2, then lambda>ell, since some a update followed a b update. If p=1, the complete pre-final word has the form a^s b^(m0+t), P=p0+s q0, Q=q0+m0 P, s>=ell,m0>=0. Let q_j=Q+jP. Use c=0 and independent coordinates A=P.a, C=q0.b, x=-q0.a, Y=P.b. Fix A,C as affine parameters. Set

    I_R={z+1,...,t},
    J_R={0,...,y-1} union {t if d=1}.

Then the separated polynomial is L(x;A,C)+R(Y;A,C)+parameter constant, where

    L=sum_(i in I_L) G(A/p+(lambda-i)x)
       -sum_(i in J_L) G(A/p+C+(lambda-i)x)
       +(1-r)G(kappa A/p-x/p),

    R=sum_(j in I_R) G(C/p+(mu+j)Y)
       -sum_(j in J_R) G(C/p+A+(mu+j)Y).

The last a singleton r_new.a=(P+q_t).a=(kappa A-x)/p, by det(P,Q)=1. Its final D term has index t and is already included in J_R if retained. The right sign groups' offsets C/p and C/p+A are independent, and all their slopes are nonnegative. Zero slopes can be ignored in the moving member. When both groups occur with nonzero slopes, their positive and negative nth moments are denoted W_n,Z_n, etc.

### 3.1 Constant right member and final R retained

If R is identically constant in Y for generic A,C, there are no moving terms: I_R empty and J_R empty except possibly j=0 with mu=0. In particular d=0,z=t. Take a=c=0,b=(1,0); all unmatched left and right terms, and the last a singleton, evaluate to zero. The first c-jet of the complete virtual prefix plus actual right b tail is

    -P [K_t^(n-1)+sum_(j=0,...,t-1)(1-JD_j) K_j^(n-1)],
    K_j=q_j.b>=0.

Here K_t>0, all omitted-left corrections vanish because q0.b=0, and the final D is absent and its singleton zero, so the last update adds no first jet. The constant-line lemma proves absolute irreducibility.

If r=1, R has no positive singleton terms since z=t. For p>=2, either J_L is nonempty and L generically nonconstant (the C coefficient of its x^(n-1) term is nonzero), or the left/root are complete, and the mirrored one-tail theorem with final R retained applies directly. For the former, the right one-sign moving-group lemma [A142](positive-offset-monodromy-agent142.md) applies to R, of degree n: a single slope is binomial, multiple distinct positive slopes give generic 2-transitive monodromy with triple orbits >n. Thus cubic exclusion.

For p=1,r=1, R of degree n, fix x=0 and K=A+C. Vary A and Y; all left negative arguments are K, right negatives are K+(m0+j)Y, and the remaining moving left/root member is |I_L| G(A)+epsilon G(K-A). If |I_L|+epsilon>0, this is a single binomial or a shifted pair. In the leading cancellation case n odd, |I_L|=epsilon=1, it has degree n-1 for generic K, coprime to n, giving irreducibility by the infinity-valuation argument. Otherwise choose K twice G's center so the pair is a nonzero binomial multiple. This excludes cubics.

If |I_L|=epsilon=0, both root joins and all left D/R are retained. Take q0.a=P.b=c=0, A=v,C=-v. All D arguments are zero, all pre-final singletons are matched, and final R retained, so F is constant F(0). For m=n-1 the c-gradient's q0 coefficient in the basis P,q0 is

    [(1+s)+(m0+t+1)^m] v^m + s(-v)^m,

which is nonzero for v!=0 (the root term gives q0 v^m+s q0(-v)^m; the s group-a updates add s q0 v^m; the last a update adds q0[(m0+t+1)v]^m). The b updates add only P-components. Hence absolute irreducibility.

### 3.2 Final R omitted: noncancelling and singly cancelling moments

Now r=0. The left member is generically nonconstant: if any J_L slope is positive, the C coefficient of x^(n-1) is nonzero. Otherwise the extra singleton has slope -1/p; its nth-power coefficient cannot cancel in even degree, and in odd degree if it cancels the positive ordinary singleton slopes, their (n-1)-powers and its (n-1)-power times the positive offset multiplier kappa all have positive sign in the A coefficient. Thus the degree is n or n-1.

If the right member has degree n, use [positive moving-group monodromy](positive-offset-monodromy-agent142.md) for a single-sign group, and [signed-offset monodromy](signed-offset-monodromy-agent142.md) for both signs with nonzero signed nth moment. Their good real parameter sets intersect the generic nonconstancy condition on L. This excludes a cubic on the full-degree section.

If R has zero nth moment and moving terms, both signs occur, and its degree is n-1 generically by the independent offsets and positive (n-1)-moments. If L has degree n, use the coprime degrees n,n-1 infinity-valuation argument: for monic degree n-1 in Y, each root over C(x) has infinity valuation -n/(n-1), so any monic factor degree is divisible by n-1. Thus the separated restriction is irreducible. Only simultaneous zero nth moments remain.

### 3.3 Simultaneous cancellation

Let m=n-1. Write U_m,V_m for the left ordinary singleton and negative slope moments, W_m,Z_m for the right positive/negative moments. On the full four-dimensional c=0 space, the degree-n leading moment vanishes on A=C=0. Its first normal term divided by n is

    [(U_m+kappa(-1/p)^m-V_m)A/p - V_m C] x^m
     +[-Z_m A+(W_m-Z_m)C/p] Y^m.                  (1)

The unmatched extra singleton accounts for kappa(-1/p)^m in the first coefficient. In particular the full polynomial has degree n since Z_m>0. By monotone prefix/suffix masks, after cancellation of overlapping indices each residual right positive slope is strictly larger than each residual negative slope. This includes d=1, when y=t and J_R contains all indices through t. Equality of nth moments gives W_m<=Z_m; if the residual positive-slope sets differ, inequality is strict at every lower positive power, including n-2. Zero slopes do not affect these comparisons.

If n is even and W_m<Z_m, apply [simple degree-drop monodromy](degree-drop-monodromy-agent142.md) to R: its degree m>=5, with equal nth moments but distinct (n-2)-moments. Both L,R generically have degree m. The resulting section has total degree n-1 and no complex degree-two OR degree-three divisor (pair and triple orbit sizes >m). A cubic divisor of the full degree-n polynomial could lose at most one degree on this section, hence would have degree 2 or 3, impossible. This is the reason no exact determinant inequality involving the unbounded kappa is needed.

If n is odd, kappa(-1/p)^m>0. When V_m>0 the two coefficient linear forms in A,C in (1) are independent. Indeed the right C coefficient is nonpositive. If the left A coefficient is nonnegative, the determinant is strictly negative. Otherwise its magnitude is <V_m/p, while the magnitude of the right C coefficient is <Z_m/p, so their product is <V_m Z_m. If V_m=0 and W_m<Z_m, the left A coefficient is strictly positive and the right C coefficient strictly negative, again independent.

If W_m=Z_m and V_m>0 (either parity), independence follows immediately from the off-diagonal entries -V_m,-Z_m. If n even, V_m=0 is impossible under left nth cancellation because the extra singleton has positive nth moment and no negative moving term. For all the cases of independence just established, the first normal coefficients span x^m,Y^m, hence are coprime. The homogeneous leading moment is absolutely irreducible by the elementary normal-jet criterion: in any homogeneous factorization of a polynomial vanishing on a plane, at least one factor vanishes there; because the first normal term is nonzero both cannot vanish. The nonvanishing factor restricts to a positive-degree homogeneous polynomial dividing all first normal coefficients, contradiction.

It remains only n odd, V_m=0,W_m=Z_m. Equality of right moments forces the positive-slope index sets identical. Since I_R is a nonempty terminal suffix and J_R a prefix, this requires d=1,y=t,z=0,mu=0 (J_R=0..t, I_R=1..t, with the additional slope at 0 equal to zero). Hence p=1,Q=q0. Left V_m=0 and nth cancellation force its ordinary positive slopes to sum in nth powers to 1. I_L is a prefix and contains index 0, so s=lambda=1; its only positive slope is 1. If J_L nonempty it can only be index ell=s=1 from delta=1. But the middle then has no updates (P=p_l,Q=q0), contradiction to delta=1. Thus J_L empty. Since I_L contains 0 (root incomplete), adjacency if a middle existed would force delta=1 when ell=0 or when ell>0 and x_L=0. So the middle is empty, ell=s=1, e1=e2=0, and no left D retained. The left R bit is arbitrary.

In this rare mask, on A=C=c=0 the first A normal coefficient divided by n is

    (t+2)x^m - sum_(j=1,...,t) j^m Y^m.

The c-gradient divided by n on the same plane is

    P sum_(j=0,...,t-1) j^m Y^m - (q0+tP)t^m Y^m.

The root has no joins; the left R, if retained, is evaluated at A=0 and contributes nothing; the right JD terms are all retained and final JD has coefficient -(q0+tP) in c. Thus its q0 component in basis P,q0 is -t^m Y^m, nonzero. This and the A coefficient are coprime. The normal-jet criterion on the full six-variable chart proves absolute irreducibility, completing the last case.

## 4. Consequence and scope

The mixed-ear path obstruction is now removed for arbitrary fan length, arbitrary actual masks, both parities n>=5, all h. The proof uses only the existing mixed-ear six-coordinate chart, actual monotone localization/adjacency, elementary constant-line and normal-jet criteria, and the three generic monodromy mechanisms (signed offsets, positive moving group, simple degree-drop). For every actual nonhorizontal mixed-ear cell the inherited A138 sharp contribution is O_(k,eps)(q^(k-2) h^(2k-6+eps)). Horizontal already has A66's full sharp theorem. This is not a full Q1 solution: odd-n both-straddling, both-nonstraddling and branching configurations, other counting prerequisites and larger-even-degree scalar pair arithmetic are not proved here. The geometry and analytic dependencies await independent review. No original-problem count change.