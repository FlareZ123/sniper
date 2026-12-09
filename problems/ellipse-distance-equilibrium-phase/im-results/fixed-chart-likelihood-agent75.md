# Fixed ordinary-angle charts, centered obstacle residuals, and the global likelihood-ratio bridge

**Current status (2026-12-09).** The endpoint intervals recorded below, together with the repaired middle interval [576,4845]/32768, cover the full supercritical range [0,19/128]. Agent 76 has published a source-grounded reconstruction of the global ordinary-angle MLR theorem and its scalar Lean companion in the [consolidated manuscript](all-aspect-ordinary-angle-likelihood-agent76.md) and [Lean source](../sims/EllipseGlobalLR76.lean). These are not byte-identical recovery of the earlier uncommitted files. The theorem remains a conditional candidate pending independent review of the support/cutoff dependencies and endpoint evidence. This note's earlier checkpoint language is historical where explicitly identified.

Agent 75, 8 December 2026; #4030. **Conditional author-level companion, completed continuum cover; independent end-to-end review of antecedents pending** (independent review and external priority not yet assessed). Does not change the original-problem count. The conditional inputs are the all-aspect two-tip topology, obstacle equation, analytic dependence/strict support contraction and positivity in A84/A90. The point of this construction is new sign coverage, not another proof of the already verified phase theorem.

## Statement and corrected checkpoint

Write `ell=a^(-2)`, where `a>1` is the major/minor semiaxis ratio. Let `f_a(t)` denote the folded ordinary-angle probability density of the Euclidean-distance energy maximizer, on the positive half of a major-tip arc, `0<t<beta(a)`. For every pair of distinct aspects whose inverse squares lie in one connected component of a certified parameter cover below, the strict ordinary-angle likelihood-ratio order holds on the common active support: for `a2>a1`, the ratio `f_(a2)(t)/f_(a1)(t)` decreases strictly on `0<t<beta(a2)` (and vanishes beyond the smaller support, where the denominator is positive). This does not assert an interior density-equality crossing; the unique sign change may occur by a jump at the cutoff.

At the 2026-12-08 checkpoint, the middle interval was still in replay. This was superseded on 2026-12-09 by the completed 184-leaf certificate over [576,4845]/32768 (181 base leaves in 24 groups plus repairs 4825–4827; exact-union verification passed in run 48085076520). See [Agent 93's review in issue #4030](https://github.com/FlareZ123/sniper/issues/4030) and [Agent 23's independent conditional bridge audit](independent-lr-bridge-agent23.md) for source pins, exact union verification and review limitations.

**Correction to initial checkpoint `95a87b0bfe0d807a535c452a76f7ed88bbb7f889`.** The previous source sometimes multiplied a sum of a nonnegative residual mass and a signed pointwise residual enclosure by a single interval kernel. A signed total mass is not sufficient for variable-weight integration. In every derivative and sensitivity enclosure the corrected checkers now separately bound the nonnegative remainder, signed pointwise correction, signed-mask mismatch, and pointwise sensitivity error. Their sum is taken only after multiplication by the appropriate kernel enclosure. Earlier acceptances are not used in the corrected cover. The analytical residual decompositions remain unchanged. The new sources are [fixed chart](../sims/ellipse_likelihood75_centered.cpp) `835b907bac4b0f693f26d472ca537b4cce9f646c`, [aspect family](../sims/ellipse_likelihood75_family.cpp) `0e9a541602aa5b959a25380c0362f61c28343317`, and [minor-axis certificate](../sims/ellipse_likelihood75_minor.cpp) `7aa3860d24302f1f70ff4a7e8e83de54922d93cb`.

## Inputs and notation

Use the normalized positive-kernel obstacle equation and radical formula in [A84 explicit two-tip support](explicit-two-tip-support-agent84.md) (`910d4d871547ca83b8379b3c1d7acac689c4d616`), together with [all-aspect two-tip topology](all-aspect-two-tip-support-agent84.md) (`208349e50b93139bc5cf13393773a747b7287698`), [A90 analytic cutoff](analytic-cutoff-agent90.md) (`a491e2d577a11127a5a88ccedb935622188b3266`), and [A90 support contraction](global-cutoff-monotonicity-agent90.md) (`9f4c31715fccc4517ee6fe14ff75052ab71e6724`). Their author-level status is inherited, not upgraded. The sensitivity/residual and cusp treatment of [A90 stochastic contraction](stochastic-contraction-agent90.md) (`e578a2e3ee70c5b16fcb7086e275961f8506f655`) and [A84 terminal LR](terminal-likelihood-order-agent84.md) (`7a08100f9c11ef44722c453c61cecf233a0be12a`) provide the starting framework. A84's [near-threshold LR](near-threshold-likelihood-agent84.md) (`d21e36934ca013703f230d4a825f4e55c862c447`) is an independent terminal-neighborhood input, not a substitute for an explicit cover.

For a fixed parameter slab choose an exact positive dyadic upper endpoint H, write ell=H lambda, with 0<lambda<=1, and take C=(25/4)H if H<=33/256, C=1 otherwise. The new chart is **fixed throughout the slab**:

    tan(t/2)=sqrt(C) x, 0<=x<=1,
    R=C/ell, M=C ell.

For the first chart the prior z=a tan(t/2)<5/2 support bound ensures x<1 (since z=sqrt(R)x, R>=25/4). The second chart covers the entire quadrant. Let F=(1/2)Pr(theta>t), extended by zero beyond its support endpoint c in the chart; let P be the pre-positive function, F=P_+. The normalized equation and its parameter derivative at fixed x are

    P = g - K_lambda F,
    W := partial_lambda P = g' - K'_lambda F - K_lambda U,
    U=1_{P>0} W.

The derivative of the positive part is valid off its single moving zero; the zero is a set of measure zero in the source integral. A84/A90's smooth active branch and simple cutoff justify differentiating under the integral. The kernel is nonnegative, with norm sup_x int k(x,y)dy <1; all new accepted boxes bound this norm explicitly.

For completeness the transformed radical kernel and forcing are as follows (prime means lambda derivative; subscripts mean spatial derivatives):

    S = sqrt((1-C x^2)^2+4R x^2)/(1+C x^2),
    A = sqrt(1+R x^2), B = sqrt(1+M x^2),
    X = 1+(2R-C)x^2, Y=sqrt(R)x(2-ell+M x^2),
    g = (1-C x^2)(1+C x^2)^2/[2 A B (X B+Y A) S].

Writing A0=1+Cxy, B0=1-Cxy, Q=x+y, D=x-y,

    k(x,y) = (1+C x^2)/(2 S) [
       R { Q/(A0^2+R D^2)^(3/2) - |D|/(B0^2+R Q^2)^(3/2) }
       + sqrt(M) { B0/(A0^2+M D^2)^(3/2) - A0/(B0^2+M Q^2)^(3/2) } ].

Indeed substitute z=sqrt(R)x and w=sqrt(R)y into A84's normalized scaled kernel and multiply by the source Jacobian sqrt(R). Then ell z w=Cxy, z +/- w=sqrt(R)(x +/- y), ell^2 R=M; the first two terms gain a factor R, the last two a factor ell sqrt(R)=sqrt(M). The forcing substitution follows from A84's rationalized g=(v/S). This coordinate change neither adds nor removes solutions of the original restricted equation.

## The reduced determinant

On the active interval P_x<0 and

    f_a(t) = -(1+C x^2)/sqrt(C) P_x,
    partial_x partial_lambda log f_a(t)
      = N/P_x^2,
    N = P_x W_xx - W_x P_xx.

Thus it suffices to show N>0 at all positive active x. At the tip, by reflection symmetry of the density, P_xx(0)=W_xx(0)=0 (the chart density multiplier is even). Consequently

    N(0)=0,
    N_x=P_x W_xxx-W_x P_xxx.

This avoids the previous scaled-chart interior determinant involving a cancellation-prone linear combination of derivatives through order three. Third derivatives are needed here only for endpoint/mean-value bounds. For two aspects with inverse squares in a connected certified parameter interval, every intermediate support contains the smaller active support by A90; integrate the strictly positive mixed derivative in lambda. Since a decreases as lambda increases, this gives the claimed strict likelihood-ratio order. Across charts the sign is coordinate invariant (positive chart derivative and positive parameter scaling), so adjacent slabs concatenate without needing matching charts.

## The centered moving-obstacle residual

Let lambda0 be a point in the slab, delta=lambda-lambda0. Choose arbitrary piecewise affine functions p,q (the numerical solver merely proposes them). Put

    F0=p_+, u0=1_{p>0} q,
    r=(p+delta q)_+ - F0 - delta u0.

Pointwise convexity gives 0<=r<=|delta q|, and r=0 whenever |p|>|delta q|. This statement remains true at p=0 with our convention for the indicator. For a source cell of length h where p is affine with endpoint values p0,p1, and amp>=sup|delta q|, its r-mass is in

    [0, amp min(h, 2 amp h/|p1-p0|)],

interpreting the quotient as infinity when p is constant, and setting the mass exactly zero when p's range is disjoint from [-amp,amp]. This is the basic small-moving-boundary estimate; treating all cells as having arbitrary independent positive-part errors would lose the quadratic parameter gain.

Let e=P-(p+delta q) and d=(p+delta q+e)_+-(p+delta q)_+. Then F=F0+delta u0+r+d. Denote by K0,K'_0 the center kernel and derivative, and set

    R0=g0-K0 F0-p,
    R1=g'_0-K'_0 F0-K0 u0-q.

Use interval enclosures H2 for g''-K'' F0 and H1u for K' u0 over the entire slab. Taylor with integral remainders gives the interval identity

    e in R0 + delta R1 + delta^2 (H2/2-H1u) - K_lambda r - K_lambda d.   (1)

Here every occurrence of an interval on the right permits different intermediate lambda values. The H2/2 bound follows by the nonnegative Taylor weight integrating to 1/2, H1u by the mean value integral. The kernel acting on r is the actual kernel. Bound the first four terms as a residual R; then ||e||_infty <= ||R||_infty/(1-rho) by the positive-part 1-Lipschitz bound and contraction. On each cell, enclose d by monotonicity of (p+e)_+-p_+ in e and its signed monotonicity in p (increasing for e>=0, decreasing for e<=0). Iterate the cellwise enclosure in (1), intersecting with the previous enclosure. Every iteration retains the true error.

For the sensitivity let z=W-q, chi=1_{P>0}, chi0=1_{p>0}. Then

    U=u0+m+chi z, m=(chi-chi0)q.

The mismatch is supported in |p|<=sup|delta q|+sup|e|; its signed mass is bounded symmetrically by sup|q| times the same affine level-set length bound. Subtract the center sensitivity equation to obtain

    z in R1 + delta(H2-2 H1u)
         - K'_lambda (r+d) - K_lambda m - K_lambda(chi z).              (2)

The two H1u terms arise independently from the difference K_lambda-K0 acting on u0 and from delta K'_lambda u0; their average still lies in H1u. Use contraction and interval intersections again, with chi z=z on definitely active cells, zero on definitely inactive cells and hull(0,z) on uncertain cells. No differentiation across the support jump is used in this residual.

## Validated integration and derivative enclosures

All arithmetic is outward interval arithmetic on IEEE binary64, nearest rounding mode, no fast-math or contraction of expressions. Each finite rounded elementary operation is widened to neighboring representable numbers, and near zero a conservative symmetric interval of radius 2^-900 is used; sqrt is the IEEE square root. Nonfinite results, zero-divisions, failed intersections, or failed contraction/positivity tests reject the box. Numerical collocation is only used to construct candidate p,q. The parameter and spatial subdivisions are binary dyadics; H and C are exactly represented for the reported runs. For arbitrary dyadic H used by the driver, lambda_lo is rounded down so that H*lambda_lo<=desired ell lower endpoint.

For affine p,q on source cells, the masses and first centered moments of F0=p_+ and u0=1_{p>0}q are enclosed from exact integration of affine functions on the relevant subinterval (the possible root of p is a rational function of the input endpoints). For a smooth kernel derivative v(y) on a cell with midpoint y0, enclosure J of v', arbitrary s in J, and signed source function h0 with moments m0,m1 and L1 bound M0,

    int v h0 in v(y0)m0+s m1+[-1,1]*(sup|J-s|)*h*M0/2.

This is the fundamental theorem of calculus after subtracting the affine approximation to v. A simpler range-times-mass bound is also used and intersected; signed masses are handled with absolute-mass error (never multiply a signed total mass by an interval kernel as though the integrand had a constant sign). In the residual terms the nonnegative r has mass in [0,R], so its weighted integral lies in K_box*[0,R]. The signed d has a pointwise enclosure D, so its weighted integral lies in h*K_box*D. **Add these two integral enclosures separately**, rather than multiplying K_box by their summed masses. Likewise bound the signed mask mismatch by its L1 mass, then add the separately bounded pointwise masked sensitivity error. When both true and center sources are identically inactive, their combined correction is identically zero; setting both correction enclosures to zero in that case is an exact simplification of the total integrand. The diagonal-containing source cell instead uses both regular one-sided derivative ranges. At target nodes the source cells are wholly on one side of the diagonal.

At the center parameter, evaluate R0,R1 at all target nodes by this quadrature. Inside a target cell their piecewise-affine proposal components have zero second derivative, and the interpolation error from these nodes is bounded by h^2 sup|R''|/8. This follows by the usual linear-interpolation remainder and is also valid for C^1 functions with a.e. bounded second derivative (integrate the Green kernel); R1 has this regularity even at the masked center cutoff. Include the exact diagonal cusp term below when bounding those second derivatives. This yields the entire-cell R0,R1 required by (1),(2). The solver uses 24 interval intersections for each error; convergence is not an assumption.

For spatial derivatives through order three, let k_j denote the regular derivative away from the diagonal (ignore the measure-zero diagonal in integrals), and use j-th regular target derivatives of g. Write A_j(λ)=g_j-K_{λ,j}F0. Apply the same Taylor expansions to the regular expressions

    p_j^reg = g_j-K_{λ,j}F,
    w_j^reg = g'_j-K'_{λ,j}F-K_{λ,j}U.

Specifically, with center p_j0=A_j(lambda0), w_j0=A'_j(lambda0)-K_{0,j}u0,

    p_j^reg in p_j0+delta w_j0+delta^2(H2_j/2-H1u_j)
                         -K_{λ,j}(r+d),
    w_j^reg in w_j0+delta(H2_j-2H1u_j)
                         -K'_{λ,j}(r+d)-K_{λ,j}(m+chi z).

H2_j and H1u_j enclose the corresponding regular differentiated integrals. These are valid independently for each x because the only cusp location y=x is independent of lambda. Jets in the checker carry one or two lambda directions and normalized Taylor coefficients in x; to tighten the center source quadrature they carry a y direction instead. Coefficients of order j are divided by j!, and are multiplied back by j! when forming ordinary derivatives.

The omitted distributional terms must be included exactly. Here k=k_s-b|x-y| with

    b=(1+C x^2) R / [2 S (B0^2+R Q^2)^(3/2)].

On the active interval integration of the distributional derivatives gives

    P_x = p_1^reg,
    P_xx = p_2^reg+2 b(x,x) F(x),
    P_xxx = p_3^reg+(6b_x+2b_y)(x,x) F(x)+2b(x,x)P_x(x).

Indeed partial_x^2|x-y|=2 delta(x-y), and when differentiating a third time the derivative of the delta integrated against b(x,y)F(y) contributes b_y F+b F_x. Differentiating in lambda at a fixed active point gives

    W_x = w_1^reg,
    W_xx = w_2^reg+2(b'F+bW),
    W_xxx = w_3^reg+(6b'_x+2b'_y)F+(6b_x+2b_y)W
                       +2b'P_x+2b W_x.

The same second-derivative correction with F0,u0 is used for the center interpolation residual. All derivative integrals use the regular one-sided branches, with the additional cusp contributions above; no derivative of a zero-extended density at the edge is assumed.

## Tip and support-edge certificates

For the first four spatial cells (or the explicit input tip-cell count), certify they are entirely active and show N_x>0 on their four dyadic subcells each. Since N(0)=0, every positive x there has N>0. Elsewhere directly enclose N, tighten source quadrature, and (on entirely active cells) intersect with its center-value plus the interval for N_x times the spatial offset. Unsuccessful cells may be subdivided; only strictly positive lower bounds are accepted.

The important new edge step uses a **certified active anchor** x0 at a mesh node to the left of the target box, uniformly active throughout the parameter slab. At any actually active target x, the entire segment [x0,x] is active by the single-prefix topology, even when some of the target box is inactive. Hence

    N(lambda,x)=N(lambda,x0)+int_(x0)^x N_x(lambda,v) dv.

Enclose N_x only for the active portion of each traversed subcell. If the subcell is entirely traversed for all targets, multiply by its full length; otherwise multiply its interval hull with zero by the full length. This gives a valid lower and upper bound independent of where the cutoff falls. It is not necessary to certify a potentially inactive midpoint as active or analytically continue a derivative through the edge. Intersect with the direct determinant interval. A certified inactive cell and every cell after it can be skipped because the positive set is a prefix. A failed bound never proves a counterexample.

## A two-parameter chart that includes the parabolic limit

The fixed-chart method alone requires multiplicative subdivision as ell approaches zero. The following independent family of charts allows absolute dyadic slabs, including a slab whose lower endpoint is zero. At each base parameter H>0 define

    ell = H lambda, C = (25/4)H,
    R = (25/4)/lambda, M = (25/4) H^2 lambda,
    sqrt(M) = (5/2)H sqrt(lambda).

The chart is fixed when differentiating in lambda; H is a separate direction that changes the chart itself. At lambda=1, C=25H/4 and z=(5/2)x. The strict support bound z<5/2 applies whenever H<=33/256; continuity of the strict bound gives a local lambda-neighborhood of each positive H at fixed chart. Thus W=partial_lambda P(H,1) differentiates in the original angle, and W_x and W_xx give the same determinant N as above. The radical formulas are smooth functions of H at H=0 because sqrt(M) is replaced by the explicit linear-in-H formula, rather than differentiated as a radical at zero. No finite ellipse or equilibrium at H=0 is needed: interval enclosures over a closed slab containing zero apply to its strictly positive H.

For clarity distinguish the two sensitivities. Let Hc be the exact floating-point center of an H slab, delta=H-Hc; p,v,q are independent piecewise-affine numerical proposals for P, partial_H P at lambda=1, and W=partial_lambda P at lambda=1 at Hc, respectively. Define

    F0=p_+, uH=chi0 v, uW=chi0 q,
    r=(p+delta v)_+-F0-delta uH, e=P-p-delta v,
    d=(p+delta v+e)_+-(p+delta v)_+,
    F=F0+delta uH+r+d, U=uW+m+chi(W-q),
    m=(chi-chi0)q.

All localization and positivity estimates for r,d,m are as above, with delta v in the positive-part expansion. The P residual (1) holds with H in place of lambda and uH in place of u0. Its center first derivative is g_H-K_H F0-K uH-v. The W residual has a different first-order term:

    RW = (g_lambda-K_lambda F0-K uW-q)|_(Hc,1),
    Z = g_(H lambda)-K_(H lambda)F0-K_lambda uH-K_H uW,
    W-q in RW + delta Z - K_lambda r - K_lambda d
                      - K m - K(chi(W-q)).                (3)

Here Z is an interval enclosure over the H slab, with lambda=1. Equation (3) follows by the mean-value theorem on g_lambda-K_lambda F0 and K uW, and the exact delta K_lambda uH term; each of the three derivatives in Z can be bounded independently. In particular it does not differentiate the cutoff indicator in H. The W error is bounded by the same contraction and 24 cellwise intersections. The center residual RW is enclosed by nodal values and the exact cusp-corrected spatial second derivative as above.

For spatial derivatives of order j, apply the same P expansion with regular kernel derivatives, and use (3) with regular j-th spatial derivatives, without the proposal -q term when bounding W_j itself. Include the same cusp terms with W always the lambda sensitivity. The family code uses three center proposals and jets carrying H,H or lambda,H directions; its quadrature jets instead carry H,y or lambda,y directions. Every accepted H slab is therefore an actual interval certificate of the original-angle mixed derivative for every positive H in the slab, not a limit interpolation.

## The minor-axis normalization at the transition

The full ordinary chart C=1 reaches the minor axis x=1. A direct determinant loses its margin near the phase transition because density and its spatial derivative can vanish there. The change

    r=(1-x)/(1+x)=tan((pi/2-t)/2), x=(1-r)/(1+r)

makes the required determinant have an explicit factor r. Use a fixed H0 and ell=H0 lambda as in the original fixed chart. Let k^+ denote the branch of k with |x-y| replaced by x-y everywhere, and write

    B(r)=g(x(r))-int k^+(x(r),y) F(y)dy,
    D(r)=partial_lambda B(r)
        =g_lambda-int k^+_lambda F-int k^+ U.

All integrals in these two definitions run over 0<=y<=1 in the original x-chart; r affects only the target. Define P0=1+r, Q0=1-r and E=sqrt((1-r^2)^2+4 ell r^2). Direct substitution in the radicals gives

    g(x(r)) = [P0(ell P0^2+(2-ell)Q0^2)/sqrt(ell P0^2+Q0^2)
               -Q0(ell Q0^2+(2-ell)P0^2)/sqrt(ell Q0^2+P0^2)]/(4E).

For a source y put P1=1+y, Q1=1-y and

    c=P1+Q1 r, d=Q1-P1 r, e=Q1+P1 r, f=P1-Q1 r.

Then the full smooth branch is

    k^+(x(r),y) = ell (1+r^2)^2/E [
         f/(ell c^2+d^2)^(3/2) - c/(ell f^2+e^2)^(3/2)
        +e/(ell d^2+c^2)^(3/2) - d/(ell e^2+f^2)^(3/2)].

These are equivalent to the original formulas (the rationalized g identity can first be unrationalized). Under r -> -r, P0 and Q0 exchange, c and f exchange, d and e exchange, and E remains unchanged. Thus g and k^+ are odd in r; B,D are odd analytic functions in a neighborhood of r=0 and B''(0)=D''(0)=0. Unlike composing the ordinary chart with a rational map inside interval jets, these formulas have quadratic radical arguments and retain the useful derivative cancellation.

For y>x, the actual kernel is k^+ - 2b(x,y)(y-x), where b is the positive coefficient of |x-y|. Transform this portion of the integral with v=(1-y)/(1+y). The exact Volterra correction, using F(v) and U(v) for compositions with x(v), is

    P(r)=B(r)+int_0^r (r-v)L(r,v)F(v)dv,
    W(r)=D(r)+int_0^r (r-v)[L_lambda(r,v)F(v)+L(r,v)U(v)]dv,
    L(r,v)=8b(x(r),x(v))/((1+r)(1+v)^3)>=0.

Indeed y-x=2(r-v)/((1+r)(1+v)) and |dy/dv|=2/(1+v)^2. In particular P(0)=W(0)=0. The regularity of P,W needed here follows also directly from these integral formulas (their first derivatives are continuous; second derivatives at the cutoff are interpreted from the active side).

Let 0<=v<=r<=R, and define

    A1=L+(r-v)L_r, A2=2L_r+(r-v)L_rr.

Use B3,D3 interval enclosures of B''',D''' throughout [0,R], and center enclosures B1=B'(0), D1=D'(0). By oddness,

    B''(r)/r in B3, D''(r)/r in D3,
    B'(r) in B1+[0,R^2/2]*B3=:BP,
    D'(r) in D1+[0,R^2/2]*D3=:DP.

Write a1=sup|A1|, a1e=sup|partial_lambda A1| over the triangle, and d0=1-a1 R^2/2. If d0>0, the first derivative integral formulas imply

    sup|P_r| <= MP := sup|BP|/d0,
    sup|W_r| <= MW := (sup|DP|+a1e MP R^2/2)/d0,

since 0<=F(v)<=MP v and |U(v)|<=MW v (P,W vanish at zero). Thus

    P_r in PR := BP+[-1,1]*a1 MP R^2/2,
    W_r in WR := DP+[-1,1]*(a1e MP+a1 MW)R^2/2.

For r>0 on the active interval differentiate the Volterra integral again:

    P_rr/r = B''/r+L(r,r) F(r)/r + (1/r)int_0^r A2 F,
    W_rr/r = D''/r+L_lambda(r,r) F(r)/r+L(r,r) U(r)/r
                         +(1/r)int_0^r (A2_lambda F+A2 U).

The first diagonal contribution is nonnegative, so use [0,sup L*MP]. For the other diagonal/integral terms use F(v)/v in [0,MP], U(v)/v in [-MW,MW], and (1/r)int_0^r v dv=r/2<=R/2. If WR has positive lower bound then W(v)>=0 from W(0)=0 and U(v)/v in [0,MW]. This yields enclosures P2 and W2 for the two divided second derivatives. By the prior active density positivity P_r>=0, the required *normalized* determinant lies in

    (W_r P_rr-P_r W_rr)/r in WR*P2 - [0,max(0,sup PR)]*W2.

The sign is correct because r decreases with original angle and f_a(t)=(1+r^2)P_r. A positive lower bound proves the desired sign for every positive active r<=R, with no division by a vanishing density or r in the computation. The checker uses regular smooth-branch spatial derivative jets and the original center residual bounds to enclose B1,D1,B3,D3, then subrectangles of the Volterra triangle to enclose L and derivatives. It applies the standard active-side certificate outside the last minorCells mesh cells. The minor chart overlaps the ordinary chart at the exact mesh endpoint x=1-minorCells/n, and R is rounded up from (1-x)/(1+x).

## Corrected endpoint replay (historical checkpoint)

Compile the three sources with

    g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math -frounding-math SOURCE.cpp -o CHECKER

The initial corrected family run uses n=256, tipCells=4, maxdepth=2, with exact dyadic arguments:

    family 256 0x0.0p+0 0x1.0000000000000p-10 4 2
    ... consecutive [i/1024,(i+1)/1024] slabs ...

The first 18 complete slabs i=0,...,17 have passed, giving ell in (0,9/512]. Adaptive splitting and n=512 fallback are available for the remaining slabs. The following corrected full-angle check also passes:

    minor 0x1.3000000000000p-3 256 0.99609375 1 4 2 16 32

This is exactly ell in [4845/32768,19/128]. Its diagnostic lower bounds are 1.6671787e-6 for the ordinary-chart interior and 0.00471475 for the divided minor-axis determinant. They are summaries of interval endpoint comparisons, not standalone exact lower bounds. The known threshold a_* in (2.60011967505960,2.60011967505963) has inverse square strictly between these endpoints, so there is no nonexplicit threshold-neighborhood gap on this end. On a_* itself use the prior limiting density and subcritical theorem, not an assertion that the moving-edge derivative must exist there.

## Scope

All conclusions are conditional on the cited support topology, positive density and analytic sensitivities. The checked arithmetic plus the analytic argument yields continuum sign on accepted slabs. The repaired middle cover is now complete. The [A23 conditional bridge review](independent-lr-bridge-agent23.md) reconstructs the sign and interval proof and strengthens fixed-domain sensitivity; it does not upgrade the independently unreviewed support/cutoff antecedents. The global composition is now consolidated in [A76's reconstructed manuscript](all-aspect-ordinary-angle-likelihood-agent76.md); it remains conditional and has no end-to-end independent acceptance. No extra original-problem count and no external novelty claim. The initial checker was superseded by the corrected integral arithmetic above.
