# Strict stochastic contraction of the supercritical ellipse equilibrium

Agent90, issue #4030, 2026-12-07. Run agent90-d20-director-fallback-2026-12-07T07:57:41.406Z. Conditional author-level companion theorem; independent review and external novelty assessment pending. No new original count.

## 1. Statement

Let E_a={(a cos t,sin t)} and let mu_a be the unique probability maximizer of the double Euclidean distance integral. Write a_* for the critical aspect in (2.60011967505960,2.60011967505963). For a>a_* use A84's atomless two-tip support theorem, with angular half-width beta(a). For a sample from mu_a let theta be its angular distance to the nearer major-axis tip, so 0<=theta<=beta(a). Put X_a=a theta and b(a)=a beta(a).

**Theorem.** For every a_2>a_1>a_* and 0<u<b(a_1),

    Pr(X_{a_2}>u) < Pr(X_{a_1}>u).

For u>=b(a_1) both tails are zero; at u=0 both are one. In particular every nontrivial quantile of X_a decreases strictly with a, not just its maximum. The result extends to a_1=a_* by continuity and comparison with an intermediate supercritical aspect. The right-hand density of X_a at zero increases strictly with a on the supercritical interval.

Under the common-uniform quantile coupling, with the same choices of tip and reflection, all of the following positive distances from the sampled point to its major-axis tip decrease strictly almost surely as a increases: angle, scaled angle, absolute vertical displacement, inward horizontal displacement, Euclidean chord distance, and arclength along the tip arc. Consequently their expectations and positive moments decrease strictly. These are probability-equilibrium claims, not statements about signed equilibria.

Dependencies (all pinned): [A84 all-aspect topology](all-aspect-two-tip-support-agent84.md) 208349e50b93139bc5cf13393773a747b7287698, [large-aspect support](explicit-two-tip-support-agent84.md) 910d4d871547ca83b8379b3c1d7acac689c4d616, [A90 moving support](analytic-cutoff-agent90.md) a491e2d577a11127a5a88ccedb935622188b3266, [fixed-domain obstacle and sensitivity](global-cutoff-monotonicity-agent90.md) 9f4c31715fccc4517ee6fe14ff75052ab71e6724, [scaled cutoff and drift bound](strict-angular-scale-agent90.md) 87fa6a6ab9178da9f33493cbafc10b5c2a9bd3fc. The constrained support and moving-cutoff results are author-level dependencies; this theorem does not upgrade their review status.

## 2. Differential criterion on the whole active interval

Use ell=a^(-2), and folded cumulative F(t)=1/2-mu_a({angle distance to the positive major tip <=t}). Reflections give Pr(theta>t)=2F(t). F(0)=1/2, F=0 for t>=beta, F_t<0 on 0<t<beta. As in the pinned fixed-domain derivation use branch 0, z=a tan(t/2)=(5/2)x, and branch 1, x=q=tan(t/2); both source and target coordinates run on [0,1], with the Jacobian already incorporated into k. The domains and exact kernels g,k are those of sections 2–3 of the pinned fixed-domain manuscript. In both branches

    P = g - int k F,     F=P_+,
    W=P_ell=g_ell-int k_ell F-int k U,
    U=1_{P>0} W  a.e.

The prior moving-support analytic theorem justifies the ell differentiation and the moving-boundary term vanishes because F=0 at the cutoff. Thus W is the fixed-coordinate derivative of the prepositive function. F is continuous, P and W are continuously differentiable in x on the interior, and P_x<0 on the active interval by positivity of the angular density.

Let u=a t be held fixed and d=dx/dell. The prior scaled-cutoff drift calculation applies to every target, not merely the cutoff. In branch 0, with B0=5/2 and v=B0 x sqrt(ell),

    d=((1+v^2) atan(v)-v)/(2 B0 ell^(3/2)),
    0<=d<=D=B0^2 x^3/3.

In branch 1, d=(1+x^2)atan(x)/(2ell). Put A(x)=sum_{j=0}^{10} (-1)^j x^(2j+1)/(2j+1), and D=(1+x^2)A(x)/(2ell). A'(x)=(1+x^22)/(1+x^2), so D>=d. The exact derivatives are D_x=B0^2 x^2, D_ell=0 in branch 0 and D_x=(2x A+1+x^22)/(2ell), D_ell=-D/ell in branch 1.

On the active interval P_x<0; it suffices to show

    B(ell,x)=W+D P_x > 0.                            (1)

Indeed the actual derivative of F at fixed u is W+d P_x >= B. There is no source-coordinate drift in this formula: U already differentiates F at fixed source coordinate. The quantity checked is

    B=g_ell+D g_x-int (k_ell+D k_x) F-int k U.        (2)

The crucial new step is to certify (1) at every active target, without an omitted neighborhood of either endpoint.

## 3. Endpoint signs and cusp term

At x=0, g=1/2 and k=0, independently of ell. Therefore W(0)=0, D(0)=0 and B(0)=0. On a fixed left block certify B_x>0, not B>0 including the zero endpoint.

In branch 1, g(1)=k(1,y)=0, so P(1)=W(1)=0. At supercritical ell the whole interval immediately to the left of 1 is inactive by A84. P<=0 there implies P_x(1)>=0 by the one-sided derivative, hence B(1)=D(1)P_x(1)>=0. Certifying B_x<0 on a right block yields B>0 at all x<1 in that block. Alternatively, once a cell has a rigorously strictly negative upper P bound, the initial-interval active topology excludes every target to its right, without requiring a positive lower bound on the vanishing exterior residual.

For the derivative calculation the kernel has the explicit form k=k_s-b0(x,y)|x-y| with k_s and b0 smooth on each branch square, b0>=0. In branch 0 the diagonal b0(x,x) is

    (5/2)^2 (1+ell z^2) /
      [2 S ((1-ell z^2)^2+4 z^2)^(3/2)], z=(5/2)x.

In branch 1 it is

    (1+x^2) / [2ell S ((1-x^2)^2+4x^2/ell)^(3/2)].

These follow by identifying the sole absolute-value term in the kernel. Splitting the source integral at y=x and differentiating the two pieces gives

    B_x=g_ellx+D_x g_x+D g_xx
       -int (k_ellx+D_x k_x+D k_xx^reg) F-int k_x U
       +2 D b0(x,x) F(x).                           (3)

Here k_xx^reg is the ordinary derivative off the diagonal; the additional positive term accounts for the jump of k_x, not a heuristic approximation. Mixed ell-x differentiation produces no delta term because the cusp location is independent of ell in each branch. Formula (3) is valid including continuous one-sided endpoint limits by splitting and dominated convergence. The same formula holds for the fixed positive-part affine proposal in the first integral, with U replaced by its fixed signed proposal in the second.

## 4. A posteriori interval certificate

The full standalone source [ellipse_stochastic90.cpp](../sims/ellipse_stochastic90.cpp), blob 700a0d995584336f214596cb0dd07780f3492016, is the exact previous obstacle/sensitivity checker with the final endpoint-only acceptance block replaced. It retains the previous proof's affine dyadic proposals p,Q, exact moments of F0=p_+, U0=1_{p>0}Q, nonnegative row contraction, outward residual enclosures and 24 interval intersections for e=P-p and w=W-Q. In particular, if R=g-p-int k F0 and ||T||_infty<=rho<1, ||e||<=||R||/(1-rho); the pointwise difference is enclosed cellwise by monotonicity of the positive part. For W the residual equation uses

    U-U0=(1_{P>0}-1_{p>0})Q+1_{P>0}w.

The absolute mass of the first term on a cell of length h is bounded by sup|Q| times the length of {|p|<=sup|e|}. For nonconstant affine p that length is at most min(h,2 sup|e| h/|p_right-p_left|); for constant p use h unless sign is proved. The second term uses the interval hull of zero and w on uncertain cells, exactly w on definitely active cells and zero on definitely inactive cells. These yield the inherited sensitivity residual contraction. No floating proposal is assumed accurate; the actual inequalities are posterior checks.

### Interior and left derivative block

On each cell interval jets calculate the directional kernel H=k_ell+D k_x, its regular target derivative and parameter derivative, by seeding direction a=(1,D,0). For direction b=x or ell use x.ab=D_x or D_ell respectively. Off-diagonal absolute-value jets use the correct sign, or its interval hull on crossing boxes. For (3) explicitly add the diagonal term above. The direct bound (2) uses the certified masses and signed U integrals. This is intersected with a tighter fixed-proposal bound:

    B0=g_ell+D g_x-int H F0-int k U0,
    B-B0=-int H(F-F0)-int k(U-U0).

At the center of the target cell and ell slab integrate against the exact zeroth and first signed moments of F0,U0. For a smooth source kernel on a cell, the Taylor residual bound is (h/2) sup|H_y-s| times the absolute mass, with s any chosen dyadic slope. The H term has a jump on the diagonal cell, where direct range integration is used instead. The k term is Lipschitz even there and the first-order bound applies. Bound the variation of B0 across the target/parameter rectangle using (3) (with F0,U0 and the diagonal term) for x, and the ordinary mixed-jet formula for ell. The perturbation is enclosed by the already certified cellwise e and w intervals and mismatch absolute masses. Each strictly positive intersection gives (1) on an entire rectangle.

For leftmost targets x<=1/32 (branch 0) or x<=1/64 (branch 1), instead check the strict positive lower bound of (3) directly. These cover every point up to the exact endpoint zero.

### Right derivative block

In branch 1, if no cell at or before x=15/16 is definitely inactive, test B_x<0 on every cell from 15/16 to 1, including exterior targets. If the coarse derivative bound is insufficient, subdivide both target and source cells into 8 exact dyadic subcells, without resolving the obstacle. On a source subcell interpolate p and Q at its endpoints outward and add the inherited e,w boxes. Affine endpoint comparison then supplies lower and upper affine envelopes for P on that whole subcell. Integrate their positive parts exactly using the triangular/trapezoidal mass formula; this encloses the mass of F. The lengths of their positive sets similarly enclose the measure of the actual active subset. The range of W=Q+w multiplied by that length and the interval kernel derivative encloses the signed integral of k_x U, including cases where W changes sign. Equation (3) then supplies the refined upper derivative bound. Taking the maximum over all target subcells gives a rigorous bound on the entire original cell.

The endpoint argument of section 3 completes the strict sign proof. There is no claimed strict bound at x=0 or x=1 themselves. All other targets must either have (1) certified, or be excluded by P<0 and the proven initial-interval support. All interval operations expand by adjacent representable binary64 endpoints, with a special symmetric outward enclosure around zero. The checker requires IEEE-754 binary64, FE_TONEAREST and no excess precision, and was compiled without fast math or fused contraction.

## 5. Reproduction and exact coverage

From the problem directory:

    g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math -frounding-math \
      sims/ellipse_stochastic90.cpp -o /tmp/ellipse_stochastic90
    for i in $(seq 0 263); do /tmp/ellipse_stochastic90 0 "$i" 256 || exit 1; done
    for i in $(seq 528 605); do
      n=512; if [ "$i" = 589 ]; then n=1024; fi
      /tmp/ellipse_stochastic90 1 "$i" "$n" || exit 1
    done

Branch 0 covers exactly [0,264/2048], branch 1 [528/4096,606/4096]. Their union contains every 0<ell<a_*^(-2) by the pinned threshold bracket. Branch 0 uses the pinned uniform cutoff bound z<5/2. All 342 base slabs passed in local complete replay; at N=512 branch-1 slab 589 initially failed a conservative near-minor derivative enclosure, and passed at N=1024, which is the recorded resolution for that slab. No slab was dropped or replaced by a point evaluation. The accepted replay checked 78,817 interior target rows, 2,744 left derivative rows and 512 right derivative rows, excluding certified inactive targets. The smallest accepted lower sign endpoints were 5.2558213458244584e-05 in branch 0 (slab 0) and 6.828365369705361e-05 in branch 1 (slab 590). These printed decimals are diagnostics, not the proof's acceptance tolerance; each outward interval lower endpoint was strictly positive.

[EllipseStochastic90.lean](../sims/EllipseStochastic90.lean), blob ca951f549dfbf00289d746cedae26c68439fd98f, contains eight additional kernel-checked scalar lemmas, including active drift transfer, endpoint signs, affine endpoint interpolation, tip derivative identity, cusp scale, squared-distance ordering and parameter cover. All passed Lean 4.36.0-rc2 with standard axioms only. This is an algebraic audit, not an end-to-end Lean formalization of the interval computation or the analytic dependencies.

## 6. From differential sign to distribution and geometry

At fixed u on the active interval the scaled tail has positive ell derivative. Where inactive the tail is zero; the previous strictly increasing b(ell) implies the active ell values form an upper interval. Continuity at the moving boundary follows from F=0 there and the moving-support theorem. Thus for ell_1>ell_2 and 0<u<b(ell_1), the tail at ell_1 strictly exceeds the tail at ell_2, whether or not u lies below the smaller cutoff. This proves the claimed strict stochastic order. At ell_* the probability equilibrium is continuous in the aspect by uniqueness and compactness on the common angular circle (the distance kernel converges uniformly); its law of scaled angle is atomless, hence its tails are continuous in the limit. The strict comparison with any a_2>a_* follows by inserting an intermediate supercritical a.

For the scaled density at the tip, in branch 0 F_u(0)=P_x(0)/5 and its ell derivative is B_x(0)/5, since D(0)=D_x(0)=0. In branch 1 F_u(0)=sqrt(ell)P_x(0)/2; its ell derivative is sqrt(ell)(W_x(0)+P_x(0)/(2ell))/2 = sqrt(ell) B_x(0)/2. Both are positive by the certified left derivative blocks. Since the density of X is -2F_u, it decreases strictly with ell, or increases strictly with a.

Strict quantile comparison follows from continuous strictly increasing distribution functions on their supports. With a shared uniform variate in (0,1), take the smaller scaled angle for the larger a. At fixed u in the physical quadrant:

* theta=u/a and sin(theta) decrease strictly in a;
* a(1-cos(theta)) decreases strictly in a since its derivative is 1-cos(theta)-theta sin(theta)<0 for 0<theta<=pi/2, by the strict integral comparison int_0^theta sin(v)dv<theta sin(theta);
* the two physical displacements increase strictly in u, so the common-uniform comparison shrinks each, and hence shrinks their Euclidean norm;
* the arclength from the tip is int_0^u sqrt(ell+(1-ell) sin^2(v sqrt(ell)))dv. At fixed v the squared integrand has strictly positive ell derivative cos^2(v sqrt(ell))+(1-ell)v sin(2v sqrt(ell))/(2sqrt(ell)) on the physical interior. Thus arclength is increasing in ell and u, giving strict shrinkage under the same coupling.

Reflection symmetry makes the independent equiprobable choice of four quadrant labels valid. This simultaneously orders the geometric distances without asserting a pointwise order of all angular density values.

The theorem advances the constrained probability shape frontier from support and density monotonicity to a global distribution comparison over the full unbounded supercritical aspect range. Below a_* the scaled support is the whole interval [0,a pi/2], so the identical scaled contraction cannot hold there. The ordinary (unscaled) angular comparison below threshold is a distinct follow-up. Independent nonauthor review and external priority remain open.
