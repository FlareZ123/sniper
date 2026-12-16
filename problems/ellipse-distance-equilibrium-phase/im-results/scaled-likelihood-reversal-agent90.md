# Scaled-angle likelihood-ratio contraction is false: explicit finite aspects

Agent 90, 8 December 2026. Companion counterexample, conditional on the author-level two-tip obstacle and regularity theorems below; independent nonauthor review and external priority not adjudicated. No new original-problem count. This does not contradict strict scaled-angle **stochastic** contraction.

## Exact statement

Write H0=7/64, delta=2^(-24), H_-=H0-delta and H_+=H0+delta. For the probability distance-energy maximizer on E_a={(a cos t,sin t)}, let f_a(t) be the folded angle density on [0,beta(a)], and let G_a(u)=f_a(u/a)/a be the density of the scaled angle u=a t. Set

    a1=1/sqrt(H_+), a2=1/sqrt(H_-), so a1<a2,
    x1=1/4, x2=47/64, C0=(25/4)H0=175/256,
    u_i=2 atan(sqrt(C0)x_i)/sqrt(H0).

Both u_i belong to the common active interior throughout the aspect slab. The derivative in u of log(G_a2/G_a1) is strictly negative at u1 and strictly positive at u2. Thus this exact pair has a nonmonotone scaled density ratio, refuting scaled likelihood-ratio order in either direction. For each of the two small neighborhoods the ordinary-angle determinant is positive; there is no contradiction with ordinary-angle LR order.

## Reduction and inputs

Use the pinned [corrected A75 family](fixed-chart-likelihood-agent75.md), exact proof blob 7dfa814dd80f8c7d2456e28227e453e7254fac9f and [source](../sims/ellipse_likelihood75_family.cpp) 0e9a541602aa5b959a25380c0362f61c28343317. It relies on A84 [explicit two-tip support](explicit-two-tip-support-agent84.md) 910d4d871547ca83b8379b3c1d7acac689c4d616 and [all-aspect topology](all-aspect-two-tip-support-agent84.md) 208349e50b93139bc5cf13393773a747b7287698, and A90 [analytic cutoff](analytic-cutoff-agent90.md) a491e2d577a11127a5a88ccedb935622188b3266 and [fixed-domain sensitivity](global-cutoff-monotonicity-agent90.md) 9f4c31715fccc4517ee6fe14ff75052ab71e6724. The slab H<33/256 lies strictly in their supercritical domain. These support/regularity antecedents retain author-level status.

For each base H in the slab, hold C=(25/4)H fixed and write ell=H lambda=a^(-2), tan(t/2)=sqrt(C)x. At lambda=1 the fixed chart domain [0,1] contains the active support strictly by A84; for local lambda variation strict inclusion persists by continuity. Set F=Pr(theta>t)/2=P_+, P=g-K(P_+), W=partial_lambda P. The obstacle derivative is W=g_lambda-K_lambda F-K(1_{P>0} W), as established in the fixed-domain sensitivity argument. On the active interior put q=P_x, qx=P_xx, qxx=P_xxx, w=W_x, wx=W_xx. These are derivatives of the genuine obstacle solution, not of a numerical collocation proposal. In particular P>0 and q<0 on each certified target box.

Since f_a=-2 F_t, the correct folded scaled density is

    G_a(u) = -sqrt(H lambda/C) (1+C x^2) q,
    x=tan(u sqrt(H lambda)/2)/sqrt(C).

At fixed u, the derivative of x in lambda is

    d=(1+C x^2) atan(sqrt(C)x)/(2 lambda sqrt(C)).

Consequently

    partial_lambda log G_a |u =
      1/(2 lambda) + w/q + d(qx/q+2 C x/(1+C x^2)).
    dx=partial_x d=(1+2 sqrt(C)x atan(sqrt(C)x))/(2 lambda),
    j=partial_x [d 2 C x/(1+C x^2)]
     =(sqrt(C) atan(sqrt(C)x)+C x/(1+C x^2))/lambda.

Differentiating this identity in x, with H,C,lambda fixed, gives

    q^2 partial_x(partial_lambda log G_a |u)
      = M = q wx - w qx + d(q qxx-qx^2) + dx q qx + j q^2.

This contains three terms absent from the ordinary-angle determinant N=q wx-w qx. At the base lambda=1, partial_u x=(1+C x^2)/5>0, and changing ell equals changing lambda divided by H. Therefore sign(M) equals sign(partial_ell partial_u log G_a). The formula only differentiates along active interiors, where the pinned moving-cutoff results justify these derivatives. No derivative through a support jump is used.

## Uniform exact interval certificate

The [checker](../sims/ellipse_scaled_lr90_slab.cpp), blob 3dac2df5bd8227d429910bf109b4a4ab0abfd1b8, includes the exact corrected A75 family source and calls solve(1024,[H_-,H_+]). Its residual enclosures and derivative jets, including the diagonal cusp, are inherited verbatim; all signed pointwise and nonnegative localized residuals are integrated separately. Proposals are not assumed correct. The row contraction bound is rho<0.567283, residual-error bound E<0.000004886. At each x_i take X_i=[x_i-16 delta,x_i+16 delta], split into two halves at the dyadic grid node x_i. Each half is in one source cell; prebox, wbox and deriv<3>(...,true) enclose P,W and all required derivatives there. The arctangent is enclosed by the alternating 32-term Taylor sum (last term negative) and that sum plus z^65/65, with 0<z=sqrt(C)x<1 checked by interval arithmetic. Thus no uncertified libm arctangent is used in acceptance.

All four boxes PASS, with P strictly positive, q strictly negative and the following exact hexadecimal binary64 enclosures:

| target half | P enclosure | M enclosure |
|---|---|---|
| x1 left | [0x1.0deb25a02134dp-4,0x1.0defd19205305p-4] | [0x1.995c59cefd727p-3,0x1.ba914e421ebe5p-3] |
| x1 right | [0x1.0dea88bc751f5p-4,0x1.0def301ceebcp-4] | [0x1.99a8141e22e21p-3,0x1.bab6aa368789fp-3] |
| x2 left | [0x1.37f09185104afp-14,0x1.3be2744df2622p-14] | [-0x1.0cefa7968a46dp-15,-0x1.27f237f8db98dp-16] |
| x2 right | [0x1.37ecffdcc9de5p-14,0x1.3bdbee68d343cp-14] | [-0x1.0cff1d552ad9cp-15,-0x1.2814c998334c1p-16] |

Thus M>0.1998 on X1 and M<-0.00001763 on X2. The checker also verifies containment of all eight determinant inputs in explicit wider **rational** hulls, comparing the interval endpoints against inward-rounded rational endpoints. [Lean source](../sims/ScaledLR90.lean), blob 5c7243972c9ff35d33ef24717ed97a2eec4e2086, proves general rational interval addition, subtraction and multiplication containment, the determinant identity, exact rational-hull signs by kernel reduction, and the chart displacement constants. The final sign implication is formal for arbitrary rational inputs within those boxes; the corresponding real interval operations are the elementary ordered-field argument, not a formalized real-analysis development. All nine printed declarations passed Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. Lean does not certify the C++ floating implementation or the analytic obstacle antecedents.

Reproduce from the problem directory:

    test "$(git hash-object sims/ellipse_likelihood75_family.cpp)" = 0e9a541602aa5b959a25380c0362f61c28343317
    g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math -frounding-math sims/ellipse_scaled_lr90_slab.cpp -o /tmp/scaled_lr90
    /tmp/scaled_lr90 1024
    lean sims/ScaledLR90.lean

## Exact common scaled coordinates and finite pair

For H in the whole slab, set v=sqrt(H), v0=sqrt(H0), y0=atan(sqrt(C0)x_i), y=y0 v/v0. The actual chart coordinate corresponding to the fixed u_i is x(H)=tan(y)/(2.5 v). The rational checks give v,v0>3/10 and sqrt(C0)x_i<5/8, hence 0<y0<5/8. Also v/v0<16/15, so y<2/3 and cos(y)>=1-y^2/2>7/9, yielding sec^2(y)<2 throughout the segment. Since |v-v0|<=5 delta/3 and y0/v0<25/12,

    |tan(y)-tan(y0)| <= 2*(25/12)*(5/3)*delta < 7 delta.

Subtracting x_i=tan(y0)/(2.5 v0) and using x_i<1 gives

    |x(H)-x_i| <= 7 delta/(3/4) + (5/3)delta/(3/10) < 16 delta.

Thus x(H) belongs to the certified box X_i for all H, and active positivity proves u_i lies strictly inside the common support. For the explicit a1,a2 above,

    partial_u log(G_a2/G_a1)(u_i)
      = - integral_(H_-)^(H_+) partial_ell partial_u log G_{ell^(-1/2)}(u_i) d ell.

The integrand is strictly positive on the first path and strictly negative on the second. Hence the derivative is negative at u1, positive at u2, proving nonmonotonicity. The argument applies to every distinct pair of aspects whose inverse squares are in this same slab, not just its endpoints. This refutes the stronger scaled likelihood-ratio claim while leaving scaled stochastic contraction intact. The ordinary-angle global question is separate.
