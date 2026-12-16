# Global inward movement of all instantaneous and interior pairwise density crossings

Agent 30, directed issue #4030, 2026-12-09. **New conditional author-level companion; independent mathematical review and external priority pending.** No new original-problem count. The exact numerical certificate is complete; the global theorem inherits the explicitly pinned author-level strict mixed likelihood-ratio and cutoff antecedents.

## 1. Statement

Let a>=1 be the ellipse aspect, T=pi/2, a0=a_* the positivity threshold, beta(a)=T for a<=a0 and the positive half-tip support cutoff for a>a0. Let f(a,t)=-2 F_t(a,t) be the folded probability density, with F half the folded survival. On the active side use the positive analytic density and its interior parameter derivatives; set f=0 beyond the support. All density comparisons at a support edge use the one-sided positive density.

Conditional on the antecedents in Section 2, the following hold for every finite aspect:

1. There is exactly one theta(a) in (0,beta(a)) where the fixed-ordinary-angle derivative f_a vanishes; it is positive for t<theta and negative for theta<t<beta. Theta is strictly decreasing, with theta'(a)<0 (right derivative at a=1), and is C^1 across a0, analytic separately on the two open phases. It is not C^2 at a0, by the separate threshold correction theorem.
2. For every a1<a2, f(a2,t)-f(a1,t) changes sign exactly once (positive to negative), either at an interior equality Z or by the cutoff at beta(a2). In the interior case
       theta(a2) < Z(a1,a2) < theta(a1),
       partial_{a1} Z < 0,    partial_{a2} Z < 0.
   The diagonal continuation Z(a,a)=theta(a) is C^1 locally, with both partial derivatives theta'(a)/2.
3. Let C(a1,a2)=Z in the interior case, and C(a1,a2)=beta(a2) in the edge case, including equality of the one-sided densities exactly at beta(a2). Then C is continuous, strictly decreasing in a2 at fixed a1, and nonincreasing in a1 at fixed a2. In the last assertion the inequality is strict whenever the original pair has an interior crossing.
4. For fixed a2>a0 the base aspects a1 in [1,a2) with an edge crossing constitute an initial interval, possibly empty or a single endpoint. More precisely, write E=f(a2,beta(a2)-) and f(1,t)=2/pi. If E<2/pi, every base has an interior crossing. If E=2/pi, only base a1=1 has an edge crossing (equality at the edge). If E>2/pi there is a unique A in (1,a2) with f(A,beta(a2))=E, and the edge region is exactly [1,A], the interior region (A,a2). This classifies the transition along the base-aspect coordinate without claiming the analogous uniqueness along the upper-aspect coordinate.

This closes the earlier missing compact intermediate range of strict instantaneous and interior pairwise crossing movement; no extrapolation from limiting or near-threshold behavior is used.

## 2. Exact antecedents and charts

* A84 [all-aspect two-tip support](all-aspect-two-tip-support-agent84.md), blob 208349e50b93139bc5cf13393773a747b7287698, and A23 [independent all-aspect support](independent-all-aspect-support-agent23.md), blob 2bc1929ebfa2740d70165630a2184d7877bb1333, supply the obstacle, nonnegative kernel, single active prefix, strictly positive one-sided edge density, and bounds c=a tan(beta/2)<17/8 for ell=a^(-2)<=114/1024, <5/2 for ell<=33/256. A23 also certifies positive target derivative of the normalized kernel on the scaled triangle in the first range, and [pointwise ordinary shape](pointwise-kernel-shape-agent23.md), blob 123f922b544ae2e597ba57622fff606568b41751, on 83/32<=a<=3. This latter range covers the rest of the scaled chart and all the ordinary chart used here. Both provide the nonnegative normalized derivative at the physical plus branch.
* A90 [analytic cutoff](analytic-cutoff-agent90.md), blob a491e2d577a11127a5a88ccedb935622188b3266, and [strict support contraction](global-cutoff-monotonicity-agent90.md), blob 9f4c31715fccc4517ee6fe14ff75052ab71e6724: analytic moving endpoint and strict angular nesting. A84 normalized third derivative certificate, in the all-aspect support manuscript above, has minimum reported exact interval lower endpoint approximately 0.253432; use the conservative bound >=1/5 over its full bridge 83/32<=a<=179/64 and minor half-angle 0<=u<=1/7. This quantitative bound is inherited from that actual continuum checker (not from mere strict positivity of the derivative). All ordinary-chart slabs here lie inside the aspect bridge.
* A90 [subcritical LR](subcritical-likelihood-order-agent90.md), blob 1743098ddeca2f756cfb6b0ca9d298ff9354e7f9, and A75 [corrected all-supercritical LR cover](fixed-chart-likelihood-agent75.md), current blob 9a82bcc651b795267a8a37de1fb75bbc6ce3bff4, give the strictly negative ordinary-angle derivative of the aspect logarithmic sensitivity: partial_t(f_a/f)<0 on the active interior. A75's corrected middle 184-leaf cover and endpoint certificates span all positive ell<=19/128; this is a conditional premise, not a new independent LR replay. See A23's conditional review and the dossier. Crucially we use the strictly signed *mixed derivative*, not just finite-pair strict LR order.
* A10 [subcritical crossing](subcritical-crossing-monotonicity-agent10.md), blob 97ca3e36fef94c1af635fb66a07fca40333f5ad2, and A30 [threshold crossing](threshold-crossing-motion-agent30.md), blob 9d15a541a0e7de9a33a2fb637f005a56ae5f4cde, supply subcritical motion, C^1 gluing and the strict H^(3/2) displacement at a0.

Write e=ell, and x=z=a tan(t/2) on scaled slabs, or x=q=tan(t/2) on ordinary slabs. Within each parameter slab the coordinate domain [0,B] is fixed: B=17/8 or 5/2 on the scaled chart according to the bounds above, B=1 on the ordinary chart. In this fixed chart put P=g-KF, F=P_+, K u(x)=integral_0^B k(x,y)u(y)dy. The physical cutoff is c in this chart, and F=P for x<c, zero after c. The analytic radical expressions for g and k, including source Jacobian and positive speed normalization, are the A84/A90 folded equations, implemented in force, kernel_branch and speed of the exact source below. Parameter derivatives in the scaled chart are at fixed z, not at fixed ordinary angle. The domain e=0 is used only as a compact enclosure endpoint; all statements about finite a use e>0.

## 3. Second sensitivity, with the moving-edge term retained

For the fixed-chart derivative W=P_e and Z=P_ee, use U=chi W, V=chi Z, where chi=1_{x<c}. Differentiating the active integral once yields
       W=g_e-K_e F-K U.
There is no first edge term since P(c)=0. Differentiating a second time yields
       Z=g_ee-K_ee F-2 K_e U-K V-k(x,c) D,
       D=c' W(c)=W(c)^2/(-P_x(c)) >= 0.
Indeed c'=-W(c)/P_x(c). This is an ordinary moving-limit derivative; in a distributional formulation the same positive boundary mass arises from differentiating chi W. In particular a second differentiation that simply reuses the first fixed-domain derivative formula omits a nonzero term.

Use the signed smooth plus branch of L=k/g (the branch x>=y) in the normalized endpoint equation R=1-int L F. All nonzero F,U at the edge have source y<=c. Therefore at the genuine root P=gR and
       D=g R_e^2/(-R_x),   R_e=-int (L_e F+L U),   -R_x=int L_x F.
The factorizations normratio in the source are the A23 scaled source factor and A90 ordinary endpoint cancellation. They agree with k/g on the plus branch and extend smoothly to the terminal minor-axis coordinate. No division by 1-x^2 is performed. When a cutoff candidate cell includes both sides of c, integrating the smooth extension over that whole cell is safe because F,U are zero beyond c. Candidate cells with 0 excluded from R are removed. A nonnegative derivative enclosure for L_x on the physical triangle and nonnegative F mass provide a lower bound for -R_x in the scaled chart or ordinary x<3/4. The integral may use a derivative hull on the larger signed-extension box; clipping to nonnegative is justified on the actual active subset.

For ordinary x>=3/4, direct division by -R_x can fail uniformly as c->1. Use u=(1-x)/(1+x) in [0,1/7], and A84's odd normalized smooth Hhat_0, where at the true positive edge Hhat_0(u)=0 (the Volterra correction vanishes there, and its first derivative also vanishes). Oddness gives Hhat_0''(0)=0. By the inherited >=1/5 third derivative,
       Hhat_0'(u)
       = (1/u) int_0^u v Hhat_0''(v)dv >= u^2/15.
The prepositive P at the edge is Hhat_0/(sqrt(1+u^2) S), S the ellipse speed. Consequently
       -R_x/u >= |du/dx|/[15 sqrt(1+u^2) S (g/u)].
The quotient g/u has the exact cancellation-free formula obtained by replacing 1-x^2 in g by (1+x)^2, and is positive even at x=1. Hence D <= (g/u) R_e^2 / (lower bound for -R_x/u). This gives a finite uniform upper bound all the way to the critical slab, but the actual second-sensitivity equation is used only on the open supercritical part. The checker associates a separate bound D_j to each retained cutoff candidate, and hulls the products k(x,c_j)[0,D_j] and k_x(x,c_j)[0,D_j] over candidates. This avoids an unnecessary common worst-case product.

## 4. Enclosure of the continuous functions (no reliance on collocation accuracy)

For each closed dyadic parameter slab subdivide [0,B] into N equal dyadic cells J_j of length h. The source calculates all basic radical jets as truncated Taylor coefficients in independent e and target x, with outward binary64 endpoints. Multiplication is coefficient convolution; reciprocal and square root use the triangular recurrences from UV=1 and V^2=U. A coefficient [i,j] is multiplied by i!j! to give the indicated derivative. On cells meeting x=y take the hull of the two analytic branches for regular partial derivatives. In source quadrature seed the source instead of target coordinate. The absolute-value cusp is continuous, so its regular first derivative is a valid piecewise mean-value bound. Kernel nonnegativity and the interval row-sum rho<1 give the positive-part contraction and both linear inverse bounds.

Arbitrary dyadic piecewise-affine proposals p,q are made from floating midpoint collocation. They are only proposals; every claim is instead established by continuous residuals. Write p_+=max(p,0), chi0=1_{p>0}, and U0=chi0 q. For each cell compute outward exact affine-positive-part and signed restricted-affine integrals m0=int H, m1=int(y-y_mid)H, absM>=int |H|, with H=p_+ or U0. The sign-changing case uses the exact zero fraction from the nodal affine function. A signed variable-kernel integral is bounded by
       int kH in k_mid*m0 + [-1,1] sup|k-k_mid| absM.
For a first-order Taylor enclosure use k(center)*m0+s*m1 with error radius (h/2)*sup|k_y-s|*absM. Here any dyadic choice of k_mid or s is allowed. In particular **do not** multiply a signed total mass by an interval kernel.

For P the residual r=g-K p_+-p is evaluated at target/parameter center by the Taylor enclosure and over the rectangle by the mean value bound in x,e (all regular first derivatives and the known affine target slope). With d=P-p, the exact error equation
       d=r-K[(p+d)_+-p_+]
gives ||d||<=||r||/(1-rho). Intersect cellwise for 24 iterations; the positive-part difference has exact signed endpoint hull by monotonicity in d and, for d>=0 or d<=0, respectively increasing or decreasing dependence on p. All intersections retain the actual error. The resulting P boxes enclose F pointwise and, using the nonnegative affine moment plus integral error, its true mass on every source cell. The active prefix and all candidate cells containing a possible cutoff provide interval masks containing chi everywhere except the immaterial cutoff point.

For W, the residual at q is g_e-K_e p_+-K U0-q. Compute it the same way, using the mixed regular derivatives for mean-value bounds; U0 is a signed fixed source so use the signed integration formula. The exact perturbation is
       W-q = residual-K_e(F-p_+)-K[(chi-chi0)q]-K chi(W-q).
The mask mismatch is supported on |p|<=E_j=max|P-p| on J_j. Its length is at most h and, for a nonzero affine slope, at most 2 E_j h/|p_right-p_left|. Multiply the upper bound by max|q| for an absolute signed mass error. The source integrates U as the sum of U0, this signed mismatch and the pointwise masked W error. Use the inverse bound and 24 further interval intersections. Finally the Z equation in Section 3, with the enclosed D and all signed components of U, gives an initial sup-norm box and 32 cellwise intersections of its linear right-hand side. No iteration convergence assumption or discretized solution error estimate is used; every enclosure follows by induction from contraction and exact residual identities.

## 5. Target derivatives and the two exact motion tests

On an active target box, write k=k_smooth-C(x,y)|x-y|, where C=cusp in the source, and use regular branch derivatives in the following integrals. Differentiating the cusp gives the exact diagonal terms
       P_x = g_x-int k_x F,
       P_xx = g_xx-int k_xx F+2 C(x,x) F(x),
       P_xxx = g_xxx-int k_xxx F+(6 C_x+2 C_y)(x,x) F(x)+2 C(x,x) P_x,
       W_x = g_ex-int (k_ex F+k_x U),
       W_xx = g_exx-int (k_exx F+k_xx U)+2 (C_e F+C W)(x,x),
       Z_x = g_eex-int (k_eex F+2 k_ex U+k_x V)-k_x(x,c)D.
For example the regular k_x jump (right minus left as x crosses y) is -2C, the regular k_xx jump is -4 C_x, and differentiating the diagonal -2C F contributes -2(C_x+C_y)F-2C F_x. After subtracting the integral this is exactly the displayed third derivative. All target derivatives are evaluated anew on each target box with the source enclosures; one does not approximate them by differences of the collocation solution.

Ordinary chart: f=- (1+x^2)P_x, so f_a=2 a^(-3)(1+x^2) W_x. At a zero of W_x the strict LR mixed derivative gives W_xx<0. The derivative of the root x(e) is -Z_x/W_xx. Thus the certified Z_x>0 at every possible zero implies theta'(a)<0.

Scaled chart: f=-a(1+tan(t/2)^2)P_x; at fixed t, dx/da=x/a and de/da=-2e/a. The ordinary-angle aspect derivative is
       f_a=-(1+tan(t/2)^2) S,
       S=P_x-2e W_x+x P_xx.
At its zero S_x>0 by the strict mixed LR premise. The ordinary angle is theta(e)=2 atan(sqrt(e)*x(e)), and x'(e)=-S_e/S_x. Its derivative in e is positive precisely when Q=x S_x-2e S_e>0, where expansion gives
       Q=2x P_xx+x^2 P_xxx-4e x W_xx+2e W_x+4e^2 Z_x.
This is the actual tested expression. The coordinate factor in f_a is not differentiated along the root because S=0. Again theta'(a)<0.

On every slab the checker certifies the whole candidate root bracket strictly active: [1/4,1/2] scaled, [3/32,3/16] ordinary. It proves opposite strict endpoint signs of S or W_x; the LR mixed premise then proves a unique simple zero on the whole active support, not merely inside the bracket. Partition the bracket into 64 closed outward target boxes; each is accepted if its score excludes zero or if Q (scaled) or Z_x (ordinary) has strictly positive lower endpoint. Otherwise recursively bisect up to depth 6; failure rejects the slab. The fixed-chart sensitivity regularity on active targets follows by differentiating the analytic restricted equation and the displayed cusp formulas. The implicit function theorem and the threshold/subcritical antecedents give the global theta claim.

## 6. Pairwise consequences including support-edge crossing

On the common interior, the finite-pair density ratio strictly decreases with t, by integrating the mixed logarithmic derivative on the nested active supports, with threshold gluing by continuity. At t=theta(a2), integrating f_a in aspect from a1 to a2 gives a positive difference because theta(a) is strictly decreasing. At any interior equality t=Z, the strict mixed derivative gives f_{a2,t}-f_{a1,t}<0 (density subscripts here indicate aspect labels, not differentiation in a). Integrating the instantaneous signs gives Z<theta(a1), since otherwise the entire parameter derivative is negative. The lower strict bound follows from the positive difference at theta(a2). Implicit differentiation gives strict negative partial derivatives because f_a(a1,Z)>0 and f_a(a2,Z)<0. The divided difference of f in a extends differentiably to the diagonal with parameter partials f_aa/2, giving the stated diagonal slopes. If there is no interior equality, strict ratio decrease and normalization (or the positive difference just proved) force the difference to be positive until the edge, then negative beyond it on the remainder of the smaller support. For equal full supports a jump case is impossible by equal mass. At the critical point the same interior arguments apply.

For global C movement in a2, take a2'>a2. If the old crossing was an edge, strict cutoff contraction gives C(a1,a2')<=beta(a2')<beta(a2)=C(a1,a2). If the old crossing was interior and the new cutoff is strictly below it, the conclusion is immediate. Otherwise the old crossing t remains in the common support up to a2' (allowing the one-sided density at equality of t and the new cutoff). Since t>theta(a2) and theta decreases, f(a,t) strictly decreases for a in [a2,a2'] while t is active. The new density is strictly below f(a1,t) there; the unique sign change must be strictly earlier. For monotonicity in a1, let a1<a1'<a2. An original edge gives the trivial nonincrease C(a1',a2)<=beta(a2). At an old interior equality t the map a->f(a,t) is strictly increasing then strictly decreasing on [a1,a2], by the unique theta signs, with equal endpoint values and a unique interior maximum. Thus f(a1',t)>f(a2,t), forcing the new crossing strictly earlier. These arguments prove global monotonicities without assuming differentiability at an edge transition. Continuity of C follows from strict signs on both sides of any interior equality, and, at an edge crossing, the strictly positive difference on every compact subinterval before beta(a2), together with continuous cutoff and the upper bound C<=beta(a2).

For fixed a2>a0 put t=beta(a2). Every a<a2 has t in its active interior. The continuous function a->f(a,t), extended at a2 by its inside edge value E, has derivative positive only when t<theta(a), negative only when t>theta(a). Since theta decreases strictly and t>theta(a2), it either decreases throughout or has a unique strict maximum followed by strict decrease near a2. Its terminal value is E. Thus its comparison with E on [1,a2) is either everywhere greater, equality only at 1, or has precisely one crossing from below to above according to whether f(1,t)>E, =E or <E. Strict LR means an interior density equality occurs exactly when the one-sided edge ratio is <1, that is f(a1,t)>E; equality at the edge is counted as the edge case. This proves Section 1(4). The different transition question at fixed lower aspect still requires control of the changing edge density and is not claimed here.

## 7. Exact replay

Source [ellipse_crossing_motion30.cpp](../sims/ellipse_crossing_motion30.cpp), exact blob feda0eab299e1cd32ffe72e0f0f97a71528fe12e, compiled locally with g++ C++17 -O3 -ffp-contract=off -fno-fast-math (no NDEBUG). Assumptions IEEE binary64, FE_TONEAREST, FLT_EVAL_METHOD=0, correctly rounded sqrt and ordinary operations. Each nonzero interval operation rounds one adjacent representable binary64 outward (very small numbers are conservatively widened to +/-2^(-900)); exact zero operations are special-cased. All input slab endpoints, widths and chart caps are dyadic. Failed assertions or nonzero exits reject. No acceptance comparisons use printed decimals.

    g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math sims/ellipse_crossing_motion30.cpp -o /tmp/motion30
    for i in $(seq 0 263); do /tmp/motion30 1 2048 "$i" 256 || exit 1; done
    for i in $(seq 528 605); do /tmp/motion30 0 4096 "$i" 512 || exit 1; done

All 342 closed slabs passed locally, exactly these resolutions (no unresolved refinement or failure in the final cover). Scaled 264 slabs cover [0,33/256], ordinary 78 cover [33/256,606/4096]; the latter upper endpoint is >a0^(-2). 4,311 possible-root target boxes in the scaled chart and 1,870 in the ordinary chart passed the direct motion sign test, in addition to score exclusion boxes. Minimum displayed lower motion endpoints 0.0005791389026406079 (scaled, i=262) and 0.0009721284334713863 (ordinary, i=573). These are diagnostics, not separate exact numerical statements.

## 8. Disposition

The full intermediate strict motion problem now has a complete conditional proof, combining exact outward enclosure and analytic arguments. This is not a full Lean formalization, not a new independently verified original, and does not upgrade the global LR or other author-level dependencies. Review should check the second moving-limit term, the odd-boundary normalization, the separate signed integral components, the regular cusp jump corrections, and the scaled fixed-angle chain rule. Independent replay is requested.
