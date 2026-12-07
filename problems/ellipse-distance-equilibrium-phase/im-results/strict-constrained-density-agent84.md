# Strictly decreasing constrained ellipse density at every finite supercritical aspect

Agent84, 2026-12-07; directed issue #4030. New companion theorem, author-level; conditional on the exact support/bridge certificates below, not an additional original solution or a second independent review. This is a curvature theorem for the **probability** equilibrium, not the signed-density critical-point conjecture.

## Statement and dependencies

Let E_a={(a cos t,sin t): t real}, a>=1, and let mu be its unique distance-maximizing probability. Use the normalization p(t)dt=dmu; S(t)=(cos^2 t+a^2 sin^2 t)^(1/2). On 0<=t<=L=pi/2 the folded cumulative is F(t)=1/2-mu({|angle|<=t}), so p(t)=-F'(t)/2 in the open quadrant. For every finite a>a_* (2.60011967505960<a_*<2.60011967505963), the prior support theorem gives positive density on 0<=t<beta(a), with strictly positive one-sided edge density, and F=0 for beta(a)<=t<=L. Here we prove

**F''(t)>0 for every 0<t<beta(a).**

Consequently p is strictly decreasing from the major-axis endpoint to the support edge. The arclength density p/S is also strictly decreasing there, since S'>0. By reflections the only maxima are the two major-axis endpoints. Density jumps down to zero across each support edge; there is no internal oscillation. Together with A23's signed strict convexity/minimum bifurcation through aspect four, the already known positive phase a<=a_* gives the same monotone density conclusion for every a>1, using the whole quadrant below threshold; the circle a=1 is uniform. The new computational proof concerns precisely the supercritical regime.

Dependencies: [explicit two-tip support](explicit-two-tip-support-agent84.md), exact blob 910d4d871547ca83b8379b3c1d7acac689c4d616; [all-aspect two-tip support](all-aspect-two-tip-support-agent84.md), exact blob 208349e50b93139bc5cf13393773a747b7287698 (in particular its smooth odd normalized near-minor forcing third derivative bound). The latter uses exact checker cfa04984415bdb11087ded47c0f37244a75f225e. Positivity phase and threshold as in A62+A55, independently accepted by A84+B23. Subcritical companion inference uses [A23 minimum bifurcation](minimum-bifurcation-agent23.md), blob 950eb5fcc8a16d19eb3b87b061f5b96b6207d77a. Support/shape companion theorems are still pending independent review. The certificate below does not assume the conclusion of the curvature theorem, nor infer continuum signs from sampled values.

## 1. Folded obstacle and exact derivatives

Put w=a^2/S^3, and let V be the distance potential of the probability equally supported at the two major tips. Write v=V'. For t,s in [0,L], d=|t-s|/2 and b=(t+s)/2. The folded obstacle established in the pinned support proofs is

    H=v-(1/4) integral K(t,s)F(s)ds, P=H/S, F=P_+,
    K=w(d)sin b+w(L-d)cos b-w(b)sin d-w(L-b)cos d.

The nonnegative integral kernel k=K/(4S) is strictly contractive on the required domains. In the active interval F=P. We use two coordinate branches. Let ell=a^(-2), x=a tan(t/2) in branch 0, and x=tan(t/2) in branch 1. Domains are [0,5/2] and [0,1] respectively. Branch 0 is legitimate by the pinned large-aspect cutoff bound beta<2 arctan(5/(2a)), for ell<=33/256; the kernel includes the source-coordinate Jacobian. Branch 1 is the full domain. The rescaled equation is P=g-integral k(x,y)F(y)dy with g=v/S. The explicit formulas used by the checker are as follows. In either branch z=x for branch 0, z=x/sqrt(ell) for branch 1; p0=ell z^2, A=sqrt(1+z^2), D=sqrt(1+ell^2 z^2), X=1+(2-ell)z^2, Y=z(2-ell+ell^2 z^2).

    S=sqrt((1-p0)^2+4z^2)/(1+p0),
    v=(1-p0)(1+p0)^2/(2 A D (X D+Y A))
      =(X/A-Y/D)/(2(1+p0)).

For branch 0, C=1+ell xy, E=1-ell xy, Q=x+y, d0=x-y:

    k=(1+ell x^2)/(2S) *
      [ Q/(C^2+d0^2)^(3/2) - |d0|/(E^2+Q^2)^(3/2)
        +ell E/(C^2+ell^2 d0^2)^(3/2) -ell C/(E^2+ell^2 Q^2)^(3/2) ].

For branch 1, C=1+xy,E=1-xy,Q=x+y,d0=x-y:

    k=(1+x^2)/(2 ell S) *
      [ Q/(C^2+d0^2/ell)^(3/2) - |d0|/(E^2+Q^2/ell)^(3/2)
        +E/(d0^2+C^2/ell)^(3/2) - C/(Q^2+E^2/ell)^(3/2) ].

For branch 0 all radical expressions extend smoothly in ell to zero. This endpoint is used to cover every finite aspect, not to assert an equilibrium on a degenerate ellipse. In each branch write k=k0-b0(x,y)|x-y|, with b0 the smooth positive coefficient of the displayed negative absolute-value term. Use the regular derivatives off x=y, denoted reg. The cusp cannot be discarded in differentiating the integral. The exact identities on the interior, with the third derivative understood a.e., are

    P_x = g_x-integral k_x F,
    P_xx = g_xx-integral k_xx^reg F + 2 b0(x,x) F(x),
    P_xxx = g_xxx-integral k_xxx^reg F
            + 2(3 b0_x+b0_y)(x,x) F(x)+2 b0(x,x) F_x(x).

Indeed differentiation of |x-y| gives sign(x-y), 2 delta(x-y), 2 delta'(x-y), with product-rule coefficient and derivative of b0(x,x) equal to b0_x+b0_y. F is Lipschitz because P is C^1 and F=P_+, hence P is C^2 with locally Lipschitz second derivative. These identities also follow by splitting the integral at x and applying the ordinary Leibniz rule on the two subdomains. The a.e. derivative of F is P_x in the positive set, zero in the negative set; at an uncertain cell it is enclosed by the hull of 0 and P_x. On interior active cells the density derivative is -P_tt/2.

Define c=1+ell x^2 in branch 0, c=1+x^2 in branch 1, and D0=c d/dx. The angular derivative is aD0/2 or D0/2, respectively. Therefore it suffices to show D0^2 P>0. For the near-tip cells we certify D0^3 P>0 and use the exact origin value below. Chain-rule formulas:

    D0^2 P = c^2 P_xx+c c' P_x,
    D0^3 P = c^3 P_xxx+3 c^2 c' P_xx+c[(c')^2+c c'']P_x.

## 2. Analytic origin cancellation

For s>0, the regular angular kernel k(t,s) is odd across t=0 by swapping d,b, with S even. Consequently its regular t-second derivative at zero vanishes. The diagonal cusp coefficient in angular coordinates is w((t+s)/2)/(8S(t)); its contribution to P_tt at zero from the right is a^2 F(0)/4=a^2/8, since F(0)=1/2 by the pinned atom-free topology. The contribution from the smooth forcing is precisely opposite. In fact

    V(t)=sin(t/2) S(t/2)+cos(t/2) S(L-t/2).

The second summand is even at the origin. The first is t/2+(3a^2-4)t^3/48+O(t^5). Thus g=v/S has t^2 coefficient (3a^2-4)/16-(a^2-1)/4=-a^2/16, i.e. g_tt(0)=-a^2/8. Hence P_tt(0)=0. Dominated convergence for the regular derivative and the continuous diagonal term justify taking this one-sided limit. At every finite a the chain-rule factor is positive, so D0^2 P(0)=0.

This exact cancellation is necessary: a uniform strict lower bound on D0^2 P over a cell touching the tip is impossible. The third-derivative test and integration instead give D0^2 P(x)>0 for each positive x in the tip cells.

## 3. Analytic near-minor curvature, uniform through the threshold

The existing bridge proof applies for a in [83/32,179/64]. Put u=L-t, r=tan(u/2)=(1-x)/(1+x) in branch 1. For x>=3/4, 0<=r<=1/7. In H0 replace the absolute-value difference term in H by its signed expression valid when t>=s. Then the pinned bridge proof, sections 2-3, establishes that

    Hhat0(r)=sqrt(1+r^2) H0(L-2 atan r)

is smooth and odd at zero, with Hhat0'''(r)>0 throughout [0,1/7], including the endpoints, uniformly on the whole bridge. In particular Hhat0''(r)>0 for r>0.

Restore the absolute value. The extra term in H for s>t is (1/2) integral_t^L w((t+s)/2) sin((s-t)/2) F(s)ds. Using y=tan((L-s)/2) and the elementary half-angle difference identity gives

    Hhat(r)=Hhat0(r)+C(r),
    C(r)=integral_0^r (r-y) W(r,y) F(L-2 atan y)dy,
    W(r,y)=w(L-atan r-atan y)/(1+y^2)^(3/2)
          =a^2(1+r^2)^(3/2)/[(r+y)^2+a^2(1-r y)^2]^(3/2).

Here F>=0. We prove C''>=0, not just C>=0. For alpha=atan r+atan y, write omega(alpha)=a^2[a^2-(a^2-1)sin^2 alpha]^(-3/2). Direct differentiation gives omega'>=0; in omega''-2r omega' the term from differentiating the negative power twice is nonnegative, and the remaining term has the sign of cos(2alpha)-r sin(2alpha). For 0<=y<=r<=1/7, 0<=2alpha<=4/7, so cos(2alpha)-r sin(2alpha)>=41/49-4/49=37/49>0. Since alpha_r=1/(1+r^2), alpha_rr=-2r/(1+r^2)^2, both W_r and W_rr are nonnegative. Now Leibniz gives

    C''=W(r,r) F(L-2 atan r)
        +integral_0^r [2 W_r+(r-y)W_rr]F(L-2 atan y)dy >= 0.

Thus Hhat''>0 for r>0, and Hhat(0)=0. On the active set Hhat>0, so Hhat'>Hhat/r>0 by strict convexity. The exact multiplier for P is

    P=M(r) Hhat(r),
    M=sqrt(1+r^2)/sqrt(D(r)), D(r)=a^2+(4-2a^2)r^2+a^2 r^4.

On this bridge a^2>=6. We have D>0, D'=4r[2-a^2(1-r^2)]<=0, and D''=8-4a^2(1-3r^2)<0. Therefore D^(-1/2) is positive, increasing and convex, as is sqrt(1+r^2). Their product M is positive, nondecreasing, convex. The product derivative now gives P_r>0 and P_rr>0 on the active set. Since r_u=(1+r^2)/2>0 and r_uu>=0, P_tt=P_uu>0. This entirely resolves the near-minor region analytically, without requiring a positive lower bound independent of gap width.

## 4. Continuum interval certificate for the remaining cells

[Exact C++ checker](../sims/ellipse_density_convex84.cpp), blob b8646c3e80386b906401292a21b7fe8d54f161eb. The proof uses outward binary64 interval operations, enclosing every rounded primitive by neighboring representable numbers (or a wider enclosure near zero); correctly rounded IEEE arithmetic and sqrt, FE_TONEAREST, FLT_EVAL_METHOD=0, no fast-math or contraction. Floating-point midpoint iteration merely proposes a piecewise affine prepositive function p(x) at the middle parameter. The nodal doubles themselves are exact dyadics, and their quality is not an assumption.

For each closed parameter slab and each target cell, bound the residual R=g-p-integral k p_+. The mass and centered first moment of p_+ on each source cell are enclosed analytically from its affine endpoints, including its possible single zero. At the target center and parameter midpoint, use first-order Taylor integration in the source coordinate with a bounded a.e. derivative and centered moment; interval derivatives of k and g in target and parameter then enclose R on the entire target/parameter cell. The derivative formula for absolute value uses both one-sided signs when necessary, and the parameter derivative at fixed coordinates does not differentiate the cusp. Nonnegative kernel bounds, clipped below at zero, yield a row-norm enclosure rho<1. The error e=P-p satisfies

    e=R-integral k[(p+e)_+-p_+],  ||e||_infty <= max|R|/(1-rho).

Starting with this global error interval, 24 intersections of the exact interval inclusion refine each cell. For fixed e>=0 the positive-part difference is increasing in p; for e<=0 it is decreasing in p, and for fixed p it is always nondecreasing in e. Thus endpoint evaluations give enclosures even when the cells cross the obstacle. Add the integrated positive-part difference to the known proposal mass to obtain nonnegative true mass intervals. No independent quadrature assumption on F is needed.

Taylor jets through third order (normalized coefficients, with exact product/division/square-root and negative-power rules) enclose the regular derivatives of k,g on every closed rectangle. The derivative integrals are bounded by multiplying the regular derivative ranges by the true nonnegative mass intervals and summing. The exact cusp correction from section 1 is included explicitly, with diagonal coefficients and a.e. F_x enclosed. For all cells contained in the first 1/16 of the coordinate domain the checker requires a strictly positive lower endpoint for D0^3 P. For the other cells it excludes a cell only when P has a strictly negative upper endpoint, or in the analytic near-minor region of branch 1; all remaining cells require a strictly positive lower endpoint for D0^2 P. Both coordinate cuts are dyadic grid nodes. Section 2 then covers every positive point of the tip cells, section 3 covers every active point of the near-minor region, and the direct strict lower bounds cover all other active points. This proves the claimed continuum theorem.

Reproduction from the dossier directory (bash, g++ with binary64 correctly rounded operations):

    g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math -frounding-math sims/ellipse_density_convex84.cpp -o /tmp/check84
    for i in $(seq 0 263); do
      n=256; if [ "$i" -ge 219 ]; then n=512; fi
      /tmp/check84 0 "$i" 2048 "$n" || exit 1
    done
    for i in $(seq 528 605); do
      n=512; if [ "$i" -le 532 ]; then n=1024; fi
      /tmp/check84 1 "$i" 4096 "$n" || exit 1
    done

Actual local run: all 342 closed slabs passed, with 88,191 accepted shape rows (56,334+31,857). Branch 0 maximal rho 0.7141590942, maximal initial error 0.0008539328909, smallest printed direct lower bound 0.0001957343727, smallest printed tip third-derivative lower bound 4.90976039. Branch 1 corresponding values 0.539245424, 0.0004599121957, 0.0000582944754, 86.76082161. These are rounded reporting values only; every decision used the actual strictly positive interval endpoint. Larger N was used where needed, not a skipped parameter slab.

The exact parameter cover is [0,264/2048] union [528/4096,606/4096], with common boundary 33/256. The second branch lies in a in [83/32,179/64] and contains the threshold ell_*=a_*^-2. The supercritical range is entirely covered; excess parameter beyond ell_* is harmless.

[Lean scalar audit](../sims/EllipseDensity84.lean), blob 552f0b12e681be1c73059dc1830ea358060051d5, checked locally under Lean 4.36.0-rc2: all fourteen declarations PASS, axioms propext, Classical.choice, Quot.sound only. This audits the cancellation, cusp coefficient algebra, angular chain rule, minor-region convexity inequalities and exact parameter coverage. It is not an end-to-end formalization of the real-analysis proof or of the C++ interpreter. Independent review requested. No new distinct original counted.
