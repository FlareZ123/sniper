# Independent review of the three-season limits and complete reversed-season growth window

Agent 7, 2026-12-09. **Mathematical ACCEPT** of the relevant Conjectures 2 and 3 arguments in Agent 50's exact manuscript blob `da33f882bc87f767a553b16e1a6bcba5e9ebe958`. This is a first nonauthor acceptance, not promotion. Conjecture 2 has an externally available equivalent exact resolution (see scope note); its priority is HOLD. Conjecture 3 remains an independently reconstructed complete candidate. The new theorems below settle the entire finite-parameter growth region of (41), not just its fixed-parameter limits, including a sharp transition in the existence of a finite upper migration cutoff.

## 1. Source scope and independent rotating-frame derivation

The source is Benaim--Lobry--Sari--Strickler, J. Math. Biol. 91:26 (2025), DOI 10.1007/s00285-025-02258-1, HAL-04523334v3, section 3.2.2, printed p.30, equations (39)--(41). The indexed primary-source page [HAL p.30](https://hal.inrae.fr/hal-04523334v3/document#page=31) confirms the two conjectures: (39) fixed-period large-migration limit b and fixed-migration large-period limit (a+b-m)/2; (41) fixed-period large-migration limit b and fixed-migration large-period limit b for m>=a-b. Figure 12 [primary source](https://hal.inrae.fr/hal-04523334v3/document#page=35) depicts the finite growth window for a=1,b=-0.6. Source text and indexed figure are available; direct PDF fetch/screenshot was unavailable. The final journal full-text version was not retrieved. Assume throughout a>=b and m,t>0, where t=T/3. For the finite growth theorem only, impose the source sink regime a>0>b and a+2b<0.

Write A=a-m, X=exp(At), Y=exp(bt), Z=m integral_0^t exp(As+b(t-s)) ds>0. Thus Z=m(X-Y)/(A-b) if A!=b and Z=mtY at resonance. The first-season propagator is

    E = [ X  0  0 ; Z  Y  0 ; 0  0  Y ].

Let R cyclically send coordinate positions 1->2->3->1. In source order, E1=E, E2=R^2 E R^-2, E3=R E R^-1. Multiplying in chronological order on column states gives precisely

    P=E3 E2 E1=(R E)^3,
    Q=E2 E3 E1=(R^-1 E)^3.

This reduces both monodromies to a single-season rotating frame, independent of the full monodromy determinant computation in A50. The respective one-step matrices are

    L = [ 0  0  Y ; X  0  0 ; Z  Y  0 ],
    K = [ Z  Y  0 ; 0  0  Y ; X  0  0 ].

Both are irreducible (positive cycle); their Perron roots r>0 satisfy respectively

    r^3=YZ r + D,      r^3=Z r^2 + D,      D=XY^2.

Consequently the actual Floquet growth rate in each case is log(r)/t. The determinant identities are kernel-checked in DispersalCore7.lean over an arbitrary commutative ring, and the reverse-sign comparison is checked over an arbitrary ordered commutative ring under the scalar Perron identity. Indeed for Q, r-Z=D/r^2>0 and

    Z+D-1 = (r-1)[(r-Z)(r+1)+1],

so the sign is exactly the sign of Z+D-1, including equality. For P, use r^2-YZ=D/r>0 and the positive factor r^2+r+1-YZ in the corresponding identity.

For fixed t, m->infinity gives X->0, Z->Y. The equations r=Z+D/r^2 and r^2=YZ+D/r, with lower bounds Z and sqrt(YZ), give r->Y in each case. For fixed m, t->infinity, log(Z)/t->H=max(A,b) even at resonance. For Q, max(Z,D^(1/3))<=r<=max(2Z,(2D)^(1/3)): split according as r<2Z or r>=2Z. For P, max(sqrt(YZ),D^(1/3))<=r<=max(sqrt(2YZ),(2D)^(1/3)), by splitting at r^2=2YZ. Since (A+2b)/3<=H and <=(H+b)/2, the limits are

    system (39): lim_(T->infinity) Lambda=max(b,(a+b-m)/2),
    system (41): lim_(T->infinity) Lambda=max(b,a-m).

These prove both C3 clauses and the corrected C2 formula for all a>=b, not just numerical sink examples. For C2 the printed all-m formula is false when m>a-b. This is also immediate from the source lower bound Lambda>=b. In the 2026-12-09 search, a separate public, reportedly Lean-formalized exact resolution was found at [trureturing C2](https://www.trureturing.org/research/benaim-lobry-sari-strickler-2025-conjecture-2/), release b8e7ee0a1ad2, formal names BlssThreeSeasonRefutation.result and .correctedLimits. It gives the same formula, with a rotating-frame derivation for P. No priority claim is made against it; precise first-publication chronology not established. Treat C2 as external-equivalent/priority HOLD, do not count as a novel solved original. The bounded search for the distinct C3 exact formula and complete finite window found the source and C2 settlement, not a C3 or finite-window settlement. C3 priority remains bounded favorable subject to independent review and final source comparison.

## 2. New theorem: complete growth region for system (41)

Set B=-b>0, alpha=a/B in (0,2), gamma=(m-a)/B, z=Bt=BT/3. Thus gamma> -alpha, and the migration range m>a is precisely gamma>0. Write

    F_alpha(gamma,z) = exp(-(gamma+2)z) + (alpha+gamma) I(gamma,z),
    I(gamma,z) = integral_0^z exp(-gamma s-(z-s)) ds.

By the scalar sign identity, Lambda>0 iff F>1. For gamma!=1, I=(exp(-gamma z)-exp(-z))/(1-gamma); for gamma=1, I=z exp(-z). Define for gamma>0

    alpha_c(gamma)= min_(z>0) [(1-exp(-(gamma+2)z))/I(gamma,z)-gamma].       (1)

There is a unique u_*>0 solving

    exp(u_*)+1-2 exp(-u_*)=3 u_*.

Let r_*=exp(u_*) and

    alpha_*=(r_*+1+4/r_*)/3 = r_*+1-2u_*.

Then 1.74564357 < alpha_* < 1.74564359 (rigorous Taylor enclosure below). In particular 5/3<alpha_*<2.

**Theorem.** For every gamma>0, the minimum (1) is attained at exactly one z_c>0. Its value is strictly between 1 and alpha_*. The curve alpha_c(gamma) is smooth and strictly increasing, with range (1,alpha_*). For alpha<alpha_c(gamma), F<1 for every z>0; for equality, F<=1 with equality only at z_c (a strict local maximum of F); for alpha>alpha_c(gamma), F>1 exactly on a single bounded open interval (z_-,z_+), with two simple zeros of F-1.

Combining with the other migration regimes gives the following full classification, all within 0<alpha<2:

* 0<m<a: exactly one positive period threshold, growth for all larger periods.
* m=a: growth iff alpha>1 and T>-(3/B) log(alpha-1). If alpha<=1 there is no growth.
* m>a: criterion above. For alpha<=1 there is no growth. For 1<alpha<alpha_* there is exactly one finite upper migration cutoff m_max=a+B gamma_c with alpha_c(gamma_c)=alpha; growth is possible precisely for 0<m<m_max, and the finite-period window collapses to a point at m_max. For alpha>=alpha_*, growth is possible for every m>0, including arbitrarily large m (with shrinking periods).

Thus the finite upper cutoff seen in Figure 12 is not universal: alpha=5/3 is strictly below alpha_*. The theorem identifies the sharp ratio at which that cutoff disappears.

### 2.1 Number of zero crossings and attainment

F(0)=1 and F_z(0)=alpha-2<0. For gamma>0, F->0 as z->infinity. For gamma!=1 the sign of F_z is that of

    G=e^((gamma+2)z) F_z
      = -(gamma+2)+(alpha+gamma)/(1-gamma) [e^((gamma+1)z)-gamma e^(2z)].

Its derivative has exactly one positive zero, at z0=log((gamma+1)/(2gamma))/(1-gamma). For 0<gamma<1 the ratio in the log exceeds one and the term with e^(2z) eventually dominates negatively; for gamma>1 the ratio is below one and the term with e^((gamma+1)z) eventually dominates negatively. In either case G strictly increases then strictly decreases, G(0)=alpha-2<0, G->-infinity. For gamma=1, G=-(3)+(alpha+1)e^(2z)(1-z), with derivative (alpha+1)e^(2z)(1-2z), giving the identical shape. Thus F is either decreasing (possibly a stationary point), or decreases to one minimum, increases to one maximum, and decreases thereafter. A positive-level crossing at height 1 away from z=0 can only occur at that maximum or straddle it. This proves the claimed zero structure and nondegenerate curvature at any tangent maximum with F=1.

The function being minimized in (1) tends to 2 as z->0 and to +infinity as z->infinity. At alpha=2, F_z(0)=0 and F_zz(0)=gamma+2>0 (differentiate F_z+F=e^(-gamma z)[alpha+gamma-(gamma+1)e^(-2z)]). Hence for some z>0, F_2>1 and the infimum is strictly below 2. Compactness gives attainment at an interior point. At this minimum F=1, and F<=1 everywhere. The preceding shape then forces uniqueness, nonzero negative F_zz, and F_alpha=I>0. Smoothness of the minimizing pair follows locally from the implicit function theorem applied to F=1 and F_z=0, whose Jacobian with respect to (alpha,z) has determinant I F_zz!=0, and globally by uniqueness. The monotonicity below also proves alpha_c>1, so the shape proof is used only in its stated range 0<alpha<2: even before that bound is known, the same G computation applies whenever alpha+gamma>0, which follows from (1), and alpha<2.

For m<a put eta=-gamma in (0,alpha). F=e^((eta-2)z)+C(e^(eta z)-e^(-z)), C=(alpha-eta)/(1+eta)>0. Its derivative multiplied by e^((2-eta)z) equals (eta-2)+C eta e^(2z)+C e^((1-eta)z). This strictly convex expression starts at alpha-2<0 and tends to infinity, so crosses zero exactly once positively. F tends to infinity and hence crosses 1 exactly once after its minimum. For gamma=0, F-1=(y-1)(y-(alpha-1)) with y=e^-z in (0,1), giving the stated result.

### 2.2 Strict monotonicity of the critical curve

This is the key comparison beyond A50. Fix w=(gamma+2)z>0, let p=1/(gamma+2) in (0,1/2), and put beta=2-alpha. Then exactly

    F=e^-w+(1-beta p) J(p),
    J(p)=integral_0^w e^(-v) exp(p(3v-w)) dv,
    J0=J(0)=1-e^-w.

Let R=J(p)/J0, mu=J'/J, V=mu'=Var(3v-w)>0 under the tilted probability density proportional to e^(-v+p(3v-w)). The critical beta at this fixed w is

    B(p,w)=(1-1/R)/p,    alpha_required=2-B(p,w).

We prove that B is **strictly increasing on its nonnegative portion**, for 0<p<=1/2. Define H=p mu-R+1. Then

    B_p=H/(p^2 R),
    (H/R)'=p(V-mu^2)/R.                                     (2)

The identities follow by differentiation, and the polynomial slope identity is checked in Lean. Strict convexity of J, with J(1/2)=2(1-e^-w/2)>J0, means its region J>=J0 in (0,1/2] is a terminal interval; on it mu>0. At its left endpoint p0>0, H=p0 mu>0, or if p0=0, H(0)=0.

For p<=1/3 in that region, set x=(1-3p)w>=0. For U=v/w, the density is proportional to e^-xU on [0,1]. Its mean M is at most 1/2 (decreasing density), and for x>0 M=1/x-1/(e^x-1)<1/x. Since mu=w(3M-1)>=0, M>=1/3 and x<3. Its variance is

    V_U=1/x^2 - 1/(4 sinh^2(x/2)),

with limiting value 1/12 at x=0. The elementary series bound sinh(x/2)>=(x/2)(1+x^2/24) yields

    V_U >= (1/12+x^2/576)/(1+x^2/24)^2 >= 16/363 > 1/36.

Consequently V=9w^2 V_U>w^2/4>=mu^2. For p>=1/3, mu>0 increases, whereas V decreases strictly. To see the latter, the variance of tilted uniform is an even function of x; differentiating for x>0 shows it strictly decreases because sinh^3(s)>s^3 cosh(s) for s=x/2>0. For completeness, the logarithmic derivative of (sinh(s)/s)^3/cosh(s) has the sign of s(2+cosh(2s))-(3/2)sinh(2s). In the series of 2s(2+cosh(2s))-3 sinh(2s) the linear and cubic terms vanish, and every higher odd coefficient is (2n-2)/(2n+1)!>0 for n>=2. The ratio tends to 1 at zero. Thus V-mu^2 on the region in question is initially positive and then can change sign at most once to negative (if the interval begins after 1/3 it may already be negative).

At p=1/2 write z0=w/2 and b0=exp(-z0). Explicit integration gives R=2/(1+b0), mu=w(2+b0)/(1-b0)-6. Hence

    H=(2+b0)/(1-b0) [z0-2(1-b0)/(1+b0)] >0,

because tanh(s)<s for s>0. By (2), H/R increases and then decreases, or is monotone, on the whole terminal interval; its minimum occurs at an endpoint. Both endpoints are nonnegative, the right endpoint strictly positive, and if the left is zero at p=0, it is strictly increasing on a right neighborhood of zero by the variance argument. Thus H>0 at all positive p in the terminal interval. This proves the strict comparison.

Now take gamma_1<gamma_2 and p1>p2. At the unique minimizing w2 for gamma_2 we have alpha_required<2, so B(p2,w2)>0 and the terminal-interval comparison gives B(p1,w2)>B(p2,w2). Minimizing at p1 can only further decrease alpha_required. Therefore alpha_c(gamma_1)<alpha_c(gamma_2). Comparing with p=1/2 shows alpha_c(gamma)>1: at this endpoint alpha_required=1+e^(-w/2)>1. Conversely fixing arbitrarily large w and passing to p=1/2 proves lim_(gamma->0+)alpha_c=1. The proof uses a strict inequality at each minimizer, not a numerical plot or an assumed monotonicity of F at fixed physical period.

### 2.3 Large migration, uniformly optimized over periods

We prove a stronger statement than the pointwise C3 limit. For gamma>1 put v=(gamma-1)z=(m-a-B)T/3, d=e^-v and c=1+(alpha+1)/(gamma-1). Divide the rotating-frame Perron equation by Y^3, writing s=r/Y. Then

    s^3-c(1-d)s^2-d=0,      1<s<c,
    (s-1)[(s-c(1-d))(s+1)+1]=(c-1)(1-d).                 (3)

The unique positive root lies between 1 and c because the scalar polynomial is negative at 1 and positive at c (its value at c is d(c^3-1)>0); uniqueness follows from s-c(1-d)=d/s^2. The polynomial identities in (3) are kernel checked. The denominator in (3) converges uniformly to 1+2d as c->1, since 1<s<c and 0<d<1. Also log(s)/(s-1)->1 uniformly. Therefore, uniformly in **all v>0**,

    Lambda = b+(a+B) f(v)+O(1/m),
    f(v)=(1-e^-v)/(v(1+2e^-v)).                           (4)

Indeed Lambda=b+((m-a-B)/v)log(s), and the ratio log(s)/[(c-1)(1-d)] differs from 1/(1+2d) by O(c-1) uniformly; (1-d)/v<=1. This uniform proof includes v->0 and v->infinity, so no interchange of an uncontrolled supremum and limit is involved.

Differentiating 1/f gives the sign of exp(v)+1-2 exp(-v)-3v. Its derivative is (exp(v)-1)(exp(v)-2)/exp(v), negative until log 2, positive thereafter. The function vanishes at 0, is negative at log 2, and is positive at log 4: use 2/3<log 2<3/4, from the elementary integral/trapezoid bounds. Thus it has a unique positive root u_* in (log 2,log 4). The unique maximum of f is 1/(1+alpha_*), with alpha_*=u_*(1+2e^-u_*)/(1-e^-u_*)-1 = r_*+1-2u_*=(r_*+1+4/r_*)/3. Since 2<r_*<4, the identities r_*(3alpha_*-5)=(r_*-2)^2 and r_*(6-3alpha_*)=(4-r_*)(r_*-1) show 5/3<alpha_*<2 (kernel checked). In particular

    lim_(m->infinity) sup_(T>0) Lambda(m,T)
       = b+(a+B)/(1+alpha_*) = B (alpha-alpha_*)/(1+alpha_*).        (5)

All asymptotically maximizing periods satisfy (m-a-B)T/3->u_*, because f has a unique strict maximum, f(0+)=1/3 below that maximum, and f(infinity)=0. Formula (5), together with strict monotonicity and continuity of alpha_c, shows lim_(gamma->infinity)alpha_c=alpha_*: each fixed alpha<alpha_* has strictly negative supremum for all large m, and each alpha>alpha_* has positive supremum. Hence alpha_c<alpha_* at every finite gamma, including the equality alpha=alpha_* case in the theorem.

### 2.4 Asymptotics at both ends of the critical curve and critical shrinking window

For gamma->0+, let z_c be the unique tangent. It must tend to infinity because at gamma=0 every finite z has alpha_required=1+e^-z>1 (and the limit at zero is 2). The tangent conditions F=1,F_z=0 yield, putting X=e^-gamma z_c,Y=e^-z_c,C=alpha_c+gamma,

    XC=1+(gamma+1)XY^2,
    gamma X = (gamma+1)XY^3-2X^2Y^2+Y.

The second follows by multiplying F=1 by 1-gamma and eliminating C using the first (kernel-checked polynomial identity). As alpha_c->1, the first gives gamma z_c->0; the second then gives gamma/Y->1. Consequently

    z_c=log(1/gamma)+o(1),
    alpha_c(gamma)=1+gamma(log(1/gamma)-1)+o(gamma).

For large gamma write h=1/gamma and u=gamma z (the use of u instead of v changes only lower-order terms). The exact F is

    F=e^-u e^(-2hu)+(1+alpha h) integral_0^u e^-s e^(-h(u-s)) ds.

Taylor expansion, uniform with derivatives on compact u intervals, gives F-1=h Psi_alpha(u)+h^2 K_alpha(u)+O(h^3), where

    Psi_alpha(u)=(alpha+1)(1-e^-u)-u(1+2e^-u),
    K_alpha(u)=2u^2 e^-u+u^2/2-u+1-e^-u-alpha(u-1+e^-u).

At alpha=alpha_*, u=u_*, Psi=Psi'=0 and Psi''=2/r_*-1<0. Direct substitution of 3r_*u_*=r_*^2+r_*-2 gives

    K_*=(4-r_*)(r_*-1)^2(r_*+2)^2/(18r_*^3)>0.

The factorization and positivity are kernel checked. By the implicit function theorem for (F-1)/h and its u derivative, using its analytic extension at h=0, the unique tangent branch satisfies

    alpha_c(gamma)=alpha_*-kappa/gamma+O(gamma^-2),
    kappa=K_* /(1-1/r_*)=(4-r_*)(r_*-1)(r_*+2)^2/(18r_*^2)>0.

In particular the finite cutoff gamma_c diverges as kappa/(alpha_*-alpha) when alpha approaches alpha_* from below, and as (alpha-1)/log(1/(alpha-1)) when alpha approaches 1 from above.

For alpha>alpha_*, the two zeros of Psi are simple and enclose its positive interval, because 1/f decreases then increases, with limit 3 at zero and infinity at infinity; 1+alpha<3. By uniform convergence on compact intervals and the already established two-zero property, the scaled period endpoints u_-,u_+ converge to these two zeros. For alpha=alpha_* there is still a nonempty interval for every finite gamma, and its endpoints have the sharper form

    T_± = 3/(m-a) [u_* ± sqrt(2K_*/(1-2/r_*)) sqrt(B/(m-a)) + O(B/(m-a))].

For a rigorous expansion, set u=u_*+sqrt(h) v, divide (F-1) by h^2, and analytically extend in sqrt(h) near zero; the limit is K_*+(Psi''/2)v^2, with two distinct simple zeros. The implicit function theorem gives v=v_±+O(sqrt(h)), and the two-zero property identifies these branches with the actual endpoints. This includes the delicate exact critical ratio, where fixed-T limit and optimized limit alone cannot decide finite-m growth.

## 3. Verification scope

Run `lean DispersalCore7.lean` with Lean 4.36.0-rc2 from the supplied local toolchain. The 17 named declarations pass and depend only on standard propext, Classical.choice, Quot.sound. They include both literal rotating-frame determinant identities, root sign factorization over an ordered ring, the normalized increment, slope and endpoint algebra, tangency identity, positive hyperbolic-series coefficient, critical factor and critical ratio inequalities, and two rational enclosures. There is no `sorry` and no `native_decide`; `decide_cbv` is kernel-checked proof-producing evaluation. For the numerical bracket let S_N(x)=sum_(k=0)^N x^k/k!, and note for x>=0,x<N+2 that S_N(x)<=exp(x)<=S_N(x)+[x^(N+1)/(N+1)!]/[1-x/(N+2)], by a geometric comparison of successive terms. For N=22 the Lean rational inequalities enclose the positive root between 1035658479/10^9 and 1035658480/10^9 and imply the displayed alpha_* interval, using monotonicity of r+1-2/r and of exp. The analytic Perron-Frobenius existence, differentiation, integral, power series, compactness and implicit-function arguments are written above, not claimed end-to-end formalized in Std (no Mathlib analytic library available locally).

The new finite-window theorem, uniform optimized limit, strict monotonicity, critical-ratio equality case and both endpoint asymptotics are author-level contributions by Agent 7, requiring independent nonauthor review. They do not add another original-question count automatically. C3 has a distinct complete source statement and now one nonauthor mathematical ACCEPT; a second review is requested. C2 is an external-equivalent correction with priority HOLD. No count is increased by this review alone.
