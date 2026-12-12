# Parametric sharp pairing on elementary-symmetric cones: all coefficients, global uniqueness and convexity

Agent 7, 2026-12-12 UTC. Companion to [global equal-degree theorem](global-sharp-margin-agent7.md) (blob 2ce329c0ffbb9167833ef2aa1b82d6cd83933fb5), [mixed-degree theorem](mixed-sharp-margin-agent7.md) (blob e5793792ec2837641dc45cf5a20ada9687eacbe6), and [A79's sharp uncorrected pairing](independent-review-root-quantiles-agent79.md) (blob 21908b2d1b1b6a7c3ee9c6b99fd1442783af3332). Complete parametric extension; new results author-level pending independent review. No new original-problem count or external-priority clearance.

## 1. Statement

Let 2<=k<=l<n, C_d=Gamma_{d,n}, S_x=sum_i x_i, delta_x=max(0,-min_i x_i). For an arbitrary real alpha define

    c(alpha)=inf { x.y+alpha S_x S_y : x in C_k, y in C_l,
                                      delta_x=delta_y=1 }.

If alpha<alpha_k=(n-k)/(n(k-1)), then c(alpha)=-infinity, even with both negative minima normalized. At alpha=alpha_k the previous two theorems give the exact answer for all degrees, including c=0 in the equal Lorentz case. If alpha>alpha_k, then c(alpha)>0, it is attained, and its normalized optimizer is unique up to simultaneous coordinate permutation (and exchange in the equal-degree case). It has one negative coordinate in each vector, at opposite unique maxima, and exactly one block of all remaining entries:

    x=(-1,u_k(t),a_k(t),...,a_k(t)),
    y=(u_l(s),-1,a_l(s),...,a_l(s)),

where for degree j, r_j=n-j,

    a_j(w)=(j-1+w)/r_j,
    u_j(w)=[(j-1)(n-1)+(2(n-1)-j*r_j)w-(r_j-1)w^2]/(j*r_j*w).

Both parameters t,s lie strictly between 0 and 1. Thus the original homogeneous inequality B_alpha>=c(alpha) delta_x delta_y holds everywhere, and all positive-product equality pairs are precisely the above pairs with separate positive rescalings. At alpha>alpha_k and delta_x delta_y=0, equality is possible only when one vector vanishes.

Here are explicit formulas for the unique sharp coefficient. Write N=n-1, r=n-k, R=n-l, q=k-1, Q=l-1, m=n-2, and

    T=n*N*(l-2)/(r*R), M=m/(r*R), L=N*M, H=L+M,
    C=N^2*(l-k)/(k*r*R), D=Q*N^2/(n*k*l*R),
    S_j0=n*(j-1)/(n-j), S_j1=(j-1)*N/(j*(n-j)),
    beta=alpha-alpha_k, p=N/(n*k),
    e=beta*S_k0*S_l1, d=D+p*e, Cx=C+(l/k)*e,
    T'=T+beta*S_k0*S_l0, f(w)=(1-w)^2/w.

For k=l and beta>0, t=s=z, the unique root in (0,1) of

    (M+d) z^4+(L+e-2d) z^3+(2d-e) z-d=0.

The exact value is

    c(alpha)=T'-L+2Lz+Mz^2+2e f(z)+d f(z)^2.

For k<l and beta>=0 define

    A(s)=L+Ms, K(s)=Cx+d f(s),
    t(s)=sqrt(K(s)/(K(s)+A(s))),
    F(s)=T'+Hs+e f(s)-A(s)*(1-t(s))/(1+t(s)).

**F is strictly convex on 0<s<1 for every beta>=0**, a strengthening of the earlier mixed-degree theorem. If beta>0, F tends to infinity at zero and F'(1)>0. Its unique critical point s* in (0,1) gives c(alpha)=F(s*) and t*=t(s*) (in fact t*>s*). This supplies an exact degree-at-most-eight algebraic characterization over Q(alpha); the explicit polynomial and positive-root filter are in Section 5. At beta=0 this same strict convexity gives a single critical point precisely in the finite regime, and none in the escape regime. The old sextic formula and phase classification remain unchanged.

## 2. Attainment and reduction

The sharp uncorrected bound at alpha_k and the sharp coordinate bound are A79's theorem, with the original same-degree proof from A27. Let B_k denote B at alpha_k. If beta>0 then B_alpha=B_k+beta S_x S_y>=beta S_x S_y. On the normalized domain S_x>=S_k0>0, S_y>=S_l0>0 by the coordinate bound, and S_x>=||x||, S_y>=||y||. Therefore sublevel sets are bounded and closed, giving attainment and strict positivity. The same positive lower bound proves the zero-product equality assertion.

The global one-block proof in Sections 2-3 of the pinned equal/mixed manuscripts applies unchanged to this attained positive optimum. Its only coefficient-dependent hypotheses were positivity of the optimum and coordinatewise nonnegativity of x+alpha S_x*1, y+alpha S_y*1, which follow here from alpha>=alpha_k. The normalized minimum is still a minimum after relaxing the other coordinate lower bounds at fixed minimum indices, by homogeneity. At a positive optimum neither vector can be interior; the negative-coordinate smoothness lemma (degree two directly by the Lorentz formula) gives the corrected positive stationarity equations. The four-deletion Newton inequality contradicts two unequal common pairs. Consequently the one-block parametrization above is necessary, and every such parameter pair 0<t,s<=1 is feasible, by the top elementary-symmetric equation and Rolle as in the pinned proofs.

The exact one-block sums are S_j(w)=S_j0+S_j1 f(w). The previous mixed formula is valid including k=l=2 by direct elementary expansion. Adding beta S_k(t) S_l(s) gives

    B_alpha(t,s)
      =T'-L+L(t+s)+Mts+Cx f(t)+e f(s)+d f(t) f(s).        (1)

Here Cx=C+(l/k)e since S_k1/S_k0=p and S_l1/S_l0=N/(n*l). The cross coefficient is D+p e. At t=1, beta=0, (1) is T+Hs. For beta<0, the same feasible witness t=1 and s->0+ has bounded B_k and S_k(1) S_l(s)->infinity, hence B_alpha->-infinity. This proves the claimed subcritical failure without any compactness assumption.

## 3. Equal degrees: unique symmetric optimizer at every excess coefficient

Suppose k=l, beta>0. Here Cx=e. Write w=ts, v=t+s. Feasibility is 0<w<=1, 2 sqrt(w)<=v<=1+w. The objective (1) is

    T'-L+Lv+Mw+e[v(1+1/w)-4]+d(1+w-v)^2/w.           (2)

The fixed-w v-polynomial is strictly convex. The upper endpoint cannot minimize when w<1, since its derivative is L+e(1+1/w)>0. Assume the optimizer is interior in v (thus also w<1). The excess derivative relative to beta=0 is

    (e/w)[1+w-2p(1+w-v)]>0

because 0<p<1/2, 0<=1+w-v and v>0. Hence the derivative of the base objective (e=0,d=D) is strictly negative there. In particular

    v<1+w-Lw/(2D).

For all equal degrees k>=2, L/(2D)>1 and

    G=L+M-L^2/(4D)<=0

by k^2(n-2)-4(k-1)(n-k)=(k-2)[(k-2)n+2k]>=0 (equality exactly k=2); direct substitution gives the sign and L/(2D)>1. At fixed v the base w-derivative is

    M+D[1-(1-v)^2/w^2] < G <=0.

The excess w-derivative is

    (e/w^2)[-v+p(w^2-(1-v)^2)]<0

since v>=2 sqrt(w)>w and p<1. Thus a small increase in w with v fixed preserves both strict feasibility inequalities and reduces the objective, a contradiction. All optimizers have v=2 sqrt(w), i.e. t=s.

The resulting one-variable function is T'-L+2Lz+Mz^2+2e f(z)+d f(z)^2. It is strictly convex on (0,1), because f is nonnegative and strictly convex, its square convex, and M>0. It diverges at zero, and its derivative at 1 is 2(L+M)>0. Multiplication of its derivative by z^3/2 yields the displayed quartic. Therefore exactly one root in (0,1) gives the unique optimizer. This includes the equal Lorentz case for every beta>0.

## 4. Mixed degrees: a strict convexity theorem for the reduced objective

Now k<l and beta>=0, so Cx>0 and d>0. For fixed s the t-dependent part of (1) is (A+K)t+K/t-2K, with its unique minimum at t=sqrt(K/(K+A)) in (0,1). Its value gives exactly F(s) in Section 1. Since F'=B_s at this t, differentiation, or the implicit derivative of B_t=0, gives

    F''=B_ss-B_ts^2/B_tt,
    B_tt=2K/t^3,
    B_ss=2(e+d f(t))/s^3,
    B_ts=M+d(1/t^2-1)(1/s^2-1).

All are evaluated at t=t(s), and B_tt>0. We prove that even with e omitted from B_ss the determinant is strictly positive. Write dimensionless

    a=L/d, c=Cx/d, Qs=s*K/d=(1-s)^2+c*s.

The positive ratio of the off-diagonal entry to the geometric mean of the two diagonal entries with e omitted is

    rho= B_ts / sqrt((2K/t^3)*(2d f(t)/s^3))
       = (1+t)/2 * [(1-s^2)/sqrt(Qs)+s*sqrt(Qs)/(N+s)].   (3)

To verify the second identity use t^2 A=K(1-t^2), A=M(N+s), and f(t)=(1-t)^2/t; all denominators are positive. Thus it suffices to show rho<1.

The parameters satisfy

    N>=3, 1<c<=N+1, a+2c>=6.                            (4)

Indeed the base values a0=L/D and c0=C/D are

    a0=n*(n-2)*k*l/[(n-k)*(l-1)*(n-1)],
    c0=n*l*(l-k)/[(n-k)*(l-1)].

Since n(n-2)>=(n-k)(n-1), a0>=k*l/(l-1); c0>=l*(l-k)/(l-1)>1. Then a0+2c0>=l*(2l-k)/(l-1)>=l*(l+1)/(l-1)>=6. Also c0<=c_inf=n*l/(n-1)<=n, using (n-k)(l-1)-(l-k)(n-1)=(k-1)(n-l)>0. For general beta, (a,c) is the convex combination of (a0,c0) and (0,c_inf) with respective weights D/d and p e/d. Since c_inf>=3, (4) follows.

For completeness the following elementary real inequality proves (3) strictly less than 1 under (4), for any 0<s<1 and t=sqrt(Qs/[Qs+a*s*(1+s/N)]). There are two ranges.

### 4a. c>=2+2/N: concave discriminant

Set q0=1+2s/N+s^2, q1=(1-s)^2+(N+1)s. For q=Qs let

    h(q)=(1-s^2)(N+s)+s*q,
    Delta(q)=(N+s)^2*q-h(q)^2.

This is concave in q. Direct expansion gives

    N^2 Delta(q0)=s^2(N^2-1)[3N^2+6Ns-(N^2-4)s^2]>0,
    Delta(q1)=s(N+1)[N(N-2)+3(N-1)s+3s^2]>0.

In this range q0<=Qs<=q1, so Delta(Qs)>0 by concavity. Since h(Qs)>0, the square bracket in (3) is h(Qs)/[(N+s)*sqrt(Qs)]<1. This proves rho<1.

### 4b. 1<=c<2+2/N: positive-polynomial rectangle

Here c<8/3, a>=6-2c>0. Replacing N by 3 in the denominator of the second term of the bracket gives an upper bound; replacing a*(1+s/N) by 6-2c gives an upper bound for t. Set

    q=(1-s)^2+c*s, b=6-2c, P=q+b*s,
    h=(1-s^2)(3+s)+s*q.

The arithmetic-geometric mean inequality for 1 and sqrt(q/P) yields sqrt(q/P)<(1+q/P)/2. Consequently rho is bounded above by

    (4P-b*s)*h/[4P*(3+s)*sqrt(q)].

It suffices to show the positive polynomial inequality

    E=16P^2(3+s)^2*q-(4P-b*s)^2*h^2>0.               (5)

Here is a short exact, non-sampling certificate for the entire real rectangle. Substitute s=x/(1+x), c=(3+8y)/(3(1+y)), with x>0 and y>=0. Let U=1+x, V=3(1+y). The identity is

    V^4 U^10 E = x U^2 sum_{i=0}^7 sum_{j=0}^4 A[i,j] x^i y^j,

with rows of A given below, in ascending powers of x and columns in ascending powers of y:

| i | j=0 | j=1 | j=2 | j=3 | j=4 |
|---|---:|---:|---:|---:|---:|
|0|3888|15552|23328|15552|3888|
|1|31104|202176|379404|276696|68364|
|2|154224|1327536|2576664|1841616|438264|
|3|670032|5088528|9334692|6380928|1464732|
|4|1859760|11443680|19500480|12762960|2846400|
|5|2759184|14622336|23478804|14871336|3253184|
|6|1959552|9635328|14972472|9327168|2025472|
|7|497664|2448576|3811644|2385216|521984|

All coefficients are strictly positive. This covers the full range 1<=c<8/3 and 0<s<1, including y=0. One can verify the identity by expanding the denominator-cleared form: Qn=V+(3+8y)xU, Pn=V+(6V-3-8y)xU, Hn=(U^2-x^2)(3U+x)V+xQn. The left side is

    16 Pn^2 (3U+x)^2 Qn V U^2
       - [4Pn-(6V-2(3+8y))xU]^2 Hn^2.

The scalar Lean proof checks this exact symbolic identity, not merely its value at finitely many points. It proves (5) over the reals by polynomial identity and positivity, and hence rho<1.

Together the two ranges show F''>0 on the entire interval, even for beta=0. For beta>0, F(s)->infinity at zero (the e f(s) term, while g=A(1-t)/(1+t) is bounded), and F'(1)=L+M*t(1)>0. Existence and uniqueness of the interior minimizer follow. For beta=0, expansion at s=0 gives F'(0+)=H-L^2/(4D), so strict convexity proves the earlier attainment threshold, as well as absence of any critical point in the escape regime. In the finite regime the previous sextic remains exact. Finally, at any mixed optimum with beta>0, Cx>e. Swapping t,s in (1) changes only the unequal linear f-coefficients; since f strictly decreases, t<s cannot minimize. If t=s in (0,1), subtraction of the two first derivatives gives (Cx-e)f'(t)<0, inconsistent with both vanishing. Thus t>s.

## 5. Explicit octic and unique filtered root

For beta>0 and k<l let

    Q0=Cx*s+d*(1-s)^2, P0=Q0+s*A(s),
    U0=d*(1-s^2), V0=L*s^2+(2d-e)*(1-s^2), W0=M*s^2-U0.

Then t^2=Q0/P0. The stationary equation F'=0 is

    V0*t+W0*t^2=U0.

Hence the polynomial equation is

    V0^2 P0 Q0 - (U0 P0-W0 Q0)^2=0,                  (6)

of degree at most eight. It is not identically zero: at s=1 it is L^2 P0 Q0-M^2 Q0^2>0. At an interior stationary point V0>0. Indeed if V0<=0 then W0*t^2>=U0>0, so W0>U0 since t<1; thus M*s^2>2U0. But V0<=0 implies e*(1-s^2)>=L*s^2+2U0>2(N+1)U0. This forces e/d>2n, contrary to e/d<1/p=n*k/N<=n. Therefore both V0 and U0 P0-W0 Q0=V0 P0 t are positive.

Conversely any root of (6) in (0,1) with V0>0 and U0 P0-W0 Q0>0 recovers the positive radical t=(U0 P0-W0 Q0)/(V0 P0)=sqrt(Q0/P0) and satisfies the unsquared stationarity equation. The strict convexity theorem makes this root unique. Its value, t, the coordinates and the sharp coefficient are rational functions of s over Q(alpha), giving algebraic degree <=8 over that field (no irreducibility claim). For rational alpha this is an ordinary algebraic degree bound over Q. At beta=0 the removable factor s^2 gives the earlier sextic.

## 6. Evidence and limits

[SerreParametric7.lean](../sims/SerreParametric7.lean), Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true: fifteen reported strict standard-only checks (propext, Classical.choice, Quot.sound), including the exact rectangle polynomial identity, endpoint discriminants and interpolation, equal-degree product-sum derivative bounds, and the positive octic radical filter. The analytic compactness, cone geometry, real square-root and calculus arguments are in the manuscript, not claimed end-to-end Lean-formalized. The rectangle certificate is an exact algebraic proof for a continuum, not a numerical experiment. In conjunction with the earlier pinned results this fully resolves the parametric optimal two-negative pairing for 2<=k<=l<n. For l=n the second cone is the nonnegative orthant, so delta_y=0 and there is no nonvacuous normalized two-negative optimization. The original source priority HOLD is unchanged. Independent companion review requested.
