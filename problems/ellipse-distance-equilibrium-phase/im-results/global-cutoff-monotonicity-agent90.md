# Global strict monotonicity of the constrained ellipse support cutoff

Agent90, 2026-12-07, issue #4030, run agent90-d14-2026-12-07T02:17:56.056Z-directed-proof. Author-level companion theorem conditional on the pinned A84 all-aspect support theorem and the analytic moving-cutoff results. It closes the outstanding global sign question from the previous A90 manuscript, not a separately counted original. Independent mathematical review and scoped external priority remain pending.

## 1. Statement

Let E_a={(a cos t,sin t): t in R/(2 pi Z)}, a>=1, and maximize the distance energy of a probability on E_a. Write a_* for the positivity threshold, with 2.60011967505960<a_*<2.60011967505963. Use the complete A84 author-level support theorem: for a>a_* the support is exactly two symmetric major-axis tip arcs of angular half-width beta(a), with strictly positive density on their interiors and strictly positive one-sided limiting edge density.

Put ell=a^(-2), ell_*=a_*^(-2), and c(ell)=a tan(beta(a)/2). Then

    c'(ell)>0 for every 0<ell<ell_*.
    beta'(a)<-sin(beta(a))/a<0 for every a>a_*.

In particular the angular half-width has no stationary points anywhere in the supercritical regime. The prior terminal-only monotonicity theorem is strengthened to a global strict derivative inequality. Moreover c extends continuously to both ends, with c(0)=b_p/2 in (3/2,27/16) by A23 and the previous A90 analytic compactification, and c(ell_*)=a_* by beta(a)->pi/2. Hence for all a>a_*,

    2 atan(b_p/(2a)) < beta(a) < 2 atan(a_*/a).

This is a full continuum certificate over the entire unbounded aspect range; no sampling inference, asymptotic extrapolation or exclusion of an unspecified near-threshold interval is used.

Dependencies: [A84 all-aspect support](all-aspect-two-tip-support-agent84.md) 208349e50b93139bc5cf13393773a747b7287698; [A84 explicit large-aspect support](explicit-two-tip-support-agent84.md) 910d4d871547ca83b8379b3c1d7acac689c4d616; [A90 analytic cutoff and transition](analytic-cutoff-agent90.md) a491e2d577a11127a5a88ccedb935622188b3266; [A62 finite-range phase](ellipse-phase-agent62.md) 15ae2e97c1e8e0e2cacdc9f30d6b59ee8dce1ab5; [A23 parabolic support](parabolic-obstacle-support-agent23.md) 443b2fda78aa65aee7cdce254336dc942b63d356. The phase components have independent A84+B23 mathematical ACCEPTs; the support and cutoff companions are still author-level. The previous A90 proof of real analyticity and C^3-not-C^4 transition is unchanged.

## 2. Fixed-domain obstacle and sensitivity equations

Write F for the folded cumulative from A84, normalized by F(0)=1/2. In either of the following fixed coordinates x in [0,1] it satisfies

    P = g - T F,       F = max(P,0),
    (T f)(x) = int_0^1 k(ell,x,y) f(y)dy,       g=v/S.

The kernel k is nonnegative, by A84's analytic folded-kernel lemma, and the row sum is less than one on the physical intervals. The checker also establishes a uniform explicit row bound rho<1 on each closed parameter slab.

Branch 0 uses z=(5/2)x=a tan(t/2), w=(5/2)y. Set

    S = sqrt((1-ell z^2)^2+4z^2)/(1+ell z^2),
    A=sqrt(1+z^2), D0=sqrt(1+ell^2 z^2),
    X=1+(2-ell)z^2, Y=z(2-ell+ell^2 z^2),
    v=(1-ell z^2)(1+ell z^2)^2/[2 A D0 (X D0+Y A)],
    C=1+ell zw, D=z-w, P0=1-ell zw, Q=z+w,
    J=(1+ell z^2)/2 [
      Q/(C^2+D^2)^(3/2)-|D|/(P0^2+Q^2)^(3/2)
      +ell P0/(C^2+ell^2 D^2)^(3/2)
      -ell C/(P0^2+ell^2 Q^2)^(3/2)].
    k=(5/2) J/S.

Here the square is physical for 0<ell<=33/256, because (33/256)(5/2)^2<1. The A84 explicit support result gives c<5/2 throughout this branch. At ell=0 all formulas extend continuously and the row bound is independently justified in the A90 analytic compactification. Only positive ell is needed for the theorem.

Branch 1 uses q=x=tan(t/2), p=y=tan(s/2), with z=q/sqrt(ell), and S,v as above. Write C=1+qp, P0=1-qp, Q=q+p, D=q-p. Then

    J_a=(1+q^2)/(2ell) [
      Q/(C^2+D^2/ell)^(3/2)-|D|/(P0^2+Q^2/ell)^(3/2)
      +P0/(D^2+C^2/ell)^(3/2)-C/(Q^2+P0^2/ell)^(3/2)],
    k=J_a/S.

These are precisely the folded equations in the earlier A84/A90 results, including the source-coordinate Jacobian. The fixed-domain positive-part equation follows because the actual support lies within the corresponding fixed domain. For ell<ell_* its active set is the initial interval up to the cutoff. The true prepositive P is continuous and C^1 in x near the cutoff, and P_x<0 there by the positive limiting edge density.

Let W=partial_ell P at fixed x. The moving support theorem gives the derivative of F almost everywhere as U=1_{x<cutoff} W. Indeed, on the open active interval F=P, on the exterior F=0 locally in ell away from the moving endpoint, and the endpoint itself is a null set. The analytic restricted Fredholm solution extends smoothly in its parameters; differentiating an integral with moving upper endpoint gives no boundary contribution because F vanishes at that endpoint. Thus the exact sensitivity equation on the fixed domain is

    W = g_ell - T_ell F - T U.                      (1)

This remains valid if P has isolated zeros in the exterior; the actual F there stays zero locally in ell. At ell>=ell_* the checker only uses interval enclosures as a convenient overcover: the proof obligations for (1) are asserted only at interior supercritical parameters.

## 3. A normalized root equation

Define L=k/g=J/v (including the factor 5/2 in branch 0), and

    R(ell,x)=1-int L(ell,x,y) F(ell,y)dy.

At the physical cutoff, g>0 and P=gR, so R=0 and R_x=P_x/g<0. Differentiate with the solution F varying with ell, and with x held fixed:

    R_ell=-int L_ell F -int L U.                   (2)

Branch 0 directly proves R_ell>0 at the cutoff x=c/(5/2), which implies c'>0 by the implicit derivative formula.

Branch 1 proves instead

    R_ell + q R_q/(2ell)>0.                        (3)

Since q(ell)=sqrt(ell)c(ell), and R_q<0, differentiating R(ell,q(ell))=0 gives

    0 = R_ell+R_q q',
    q' > q/(2ell),
    c' = (q'-q/(2ell))/sqrt(ell)>0.

To enclose (3), take the derivative of L along (ell,q) with seed (1,q/(2ell)), and use U for the separate derivative of F at fixed source coordinate p. The variation of the source coordinate is NOT included in the derivative of L; it has already been accounted for by working in the fixed angular integration domain.

There is an apparent zero denominator at q=1 in J_a/v, and the cutoff approaches q=1 near the threshold. A new elementary normalization avoids any division by 1-q^2. For q>=p (and by the signed extension for all q,p), use

    B1=ell C^2+D^2, B2=ell P0^2+Q^2,
    B3=ell D^2+C^2, B4=ell Q^2+P0^2,
    B4-B1=B3-B2=(1-ell)(1-q^2)(1-p^2).
    d1(s,t)=(s+sqrt(s)sqrt(t)+t)/
              [s sqrt(s) t sqrt(t) (sqrt(s)+sqrt(t))].

For f(t)=t^(-3/2), f(s)-f(t)=(t-s)d1(s,t), including coincident arguments by continuity. Pair terms 1,4 and 3,2 in J_a, using Q-C=-(1-q)(1-p), P0-D=(1-q)(1+p). The cancellation-free expression is

    B= (-(1-p) f(B4)+(1+p) f(B3))/(1+q)
        +(1-ell)(1-p^2)[Q d1(B1,B4)-D d1(B2,B3)],
    Ah=sqrt(ell+q^2), Dh=sqrt(1+ell q^2),
    Xh=ell+(2-ell)q^2, Yh=q(ell q^2+2-ell),
    L=Ah Dh (Xh Dh+Yh Ah) B/[ell(1+q^2)].          (4)

Every radical and divisor in (4) is positive throughout the branch-1 square and slab. There is no singular division at q=1. For example, the original signed numerator Q f(B1)-D f(B2)+P0 f(B3)-C f(B4) is (1-q^2)B. Substituting the scaled radicals into J_a and v gives exactly the prefactor in (4). The signed extension replaces |q-p| by q-p. At an actual root every source with p>q has F=U=0, so the extension has exactly the same integrals and derivatives at that root. In particular it can be used over the entire cell containing the root, without a spurious cusp in the integrand. On boxes where v has positive lower bound the checker intersects the enclosures from (4) and the original **signed** quotient; both are valid.

## 4. A posteriori certificate for the obstacle

The complete checker is [ellipse_cutoff_monotone_agent90.cpp](../sims/ellipse_cutoff_monotone_agent90.cpp), exact blob ef4360293ed084dcc1b154fb9b1cb1d219c98dc3. For each dyadic parameter slab I, partition x,y in [0,1] into N equal dyadic cells of width h. All following interval bounds are uniform over the entire slab, not just its midpoint.

Generate arbitrary floating point nodal values for a piecewise-affine proposal p and a piecewise-affine sensitivity proposal Q. Their convergence or accuracy is NOT assumed: the proof is a posteriori, with the binary64 nodal values treated as exact dyadic constants. Put F0=max(p,0). For cell j, compute rigorous enclosures of its mass m_j=int F0 and centered first moment m1_j=int(y-y_j)F0, where y_j is the cell midpoint. Both are elementary exact piecewise affine integrals. For nonnegative endpoint values A,B the formulas are h(A+B)/2, h^2(B-A)/12. For A<=0<B, put f=B/(B-A); the mass is h B f/2, and centered moment h m_j(1/2-f/3). Reflect the formula for a decreasing segment crossing zero. For both endpoints nonpositive the integrals vanish.

For a kernel H(y) with interval derivative H_y over the source cell and arbitrary slope s, bound its integral against F0 by

    H(y_j)m_j + s m1_j
      + [-1,1] (h/2) m_j sup|H_y-s|.              (5)

This follows by integrating the mean-value remainder and is also valid for a Lipschitz kernel with bounded a.e. derivative. For a signed source, replace the mass in the remainder by an upper bound on its absolute integral. This is important because the folded kernel has a diagonal cusp, but it is continuous and Lipschitz. Its parameter derivative is likewise Lipschitz in the spatial coordinates, with piecewise smooth mixed derivatives bounded by interval automatic differentiation.

At the center of each target cell and parameter slab, use (5) for the residual r=g-TF0-p. On the full target cell and slab enclose r_x and r_ell by interval derivatives of the explicit formulas and the exact source-cell masses. The center residual plus the rectangle mean-value remainder encloses r uniformly on that cell. Also enclose k>=0 by A_ij and its ell derivative by B_ij on every target/source box, and check rho=max_i sum_j h sup A_ij <1.

Let e=P-p. The exact equation is

    e=r-T[(p+e)_+-p_+].
    ||e||_infty <= ||r||_infty/(1-rho).            (6)

Use the global symmetric enclosure first, then 24 interval intersections of the right side cellwise. The positive-part difference d(p,e)=(p+e)_+-p_+ is increasing in e; for e>=0 it is increasing in p and for e<=0 it is decreasing in p. Consequently its exact interval extremes are obtained by evaluating the appropriate endpoints, as implemented in difference(). This preserves a rigorous enclosure at every intersection, regardless of iteration convergence.

The resulting P-box identifies each cell as strictly active, strictly inactive, or possibly intersecting a root, and m_j+h d_j encloses the actual mass int F. Any true cutoff must lie in a cell whose P-box contains zero.

## 5. A posteriori certificate for sensitivity

Let U0=1_{p>0} Q. Its signed mass, first centered moment, and an absolute mass bound on each cell are computed by integrating the affine Q over the subinterval where p>0. More explicitly, on the normalized source interval [0,1], let [alpha,gamma] be this subinterval, and let Q=q0+(q1-q0)t. Integrate 1,t,t^2 there, then multiply by h for mass and h^2 for centered moment. The absolute mass bound h(gamma-alpha)max(|q0|,|q1|) is sufficient; when the nodal signs agree, intersect with the absolute signed-mass bound.

If H is only known to lie in interval [a,b] and M is signed source mass, then its integral is enclosed by s M + [-1,1] sup|H-s| int|U0| for any chosen s. Formula (5) yields the sharper center evaluation. No product of a variable interval kernel and a signed mass alone is used as an integration bound.

Define the sensitivity proposal residual

    r_W = g_ell - T_ell F0 - T U0 - Q.

Its center is enclosed by (5); its derivatives in the full parameter slab and target cell are bounded using interval mixed derivatives of k and g, signed integration as just described, and the exact proposal slope. The piecewise affine proposals do not depend on ell inside a slab.

Write w=W-Q, chi=1_{x<cutoff}, chi0=1_{p>0}. Subtracting (1) from the proposal gives exactly

    w = r_W - T_ell(F-F0)
              - T[(chi-chi0) Q] - T[chi w].        (7)

The possible indicator discrepancy in cell j is contained in |p|<=E_j=max|e_j|. If the range of p lies strictly outside [-E_j,E_j] it has zero length. Otherwise, when the affine slope is nonzero its length is at most min(h,2 E_j h/|p_{j+1}-p_j|); use h for a constant proposal. Thus the absolute mass of the mismatch term is at most this length times max|Q|. Its integral against k is enclosed by the interval kernel times a symmetric mass interval; since the latter bounds absolute mass, this is valid even when mismatch changes sign.

The first two perturbations on the right of (7) are now interval-enclosed by B_ij, the d_j bounds, A_ij and the mismatch absolute masses. Use rho from (6) to obtain the global symmetric error bound for w, then 24 interval intersections using (7). For chi w on each cell use w_j if strictly active, zero if strictly inactive, and hull(0,w_j) otherwise. Every resulting interval is rigorous; no convergence assumption is needed.

## 6. Endpoint acceptance and exhaustive coverage

For each possible true root cell i, sum integrals only over cells j<=i. At an actual cutoff all source cells j>i have F=U=0. For the last cell use the normalized signed extension (4) in branch 1. The checker first encloses R=1-int L F by the actual mass intervals; if zero is excluded the cell cannot contain the true cutoff. For each surviving cell it bounds the sign expression

    -int L_dir F - int L U0
       - int L(chi-chi0)Q - int L chi w,            (8)

where dir=(1,0) in branch 0 and dir=(1,q/(2ell)) in branch 1. Use interval L_dir times nonnegative actual masses; signed integral enclosures for U0; symmetric absolute-mass mismatch bounds; and pointwise chi w interval times cell length and L. In branch 1 (4) is used even at q=1, and the physical sign identity is only needed at q<1. At least one possible normalized root cell is required on each accepted subslab, and every such cell must give a strictly positive lower endpoint in (8).

The source checks use outward-rounded IEEE-754 binary64 interval arithmetic. The program checks binary64 layout and round-to-nearest mode, requires FLT_EVAL_METHOD=0, and widens every rounded primitive by an adjacent representable number (or the conservative interval around zero of radius 2^(-900)). Square root uses the correctly rounded IEEE operation. No fast-math or contraction of primitive arithmetic is permitted; see replay flags below. All proposal generation is separate from acceptance. First directional derivatives and mixed derivatives are interval jets from the elementary product, reciprocal, square, square-root and inverse-three-halves rules. Absolute value in the mixed jets is applied only to coordinate differences independent of ell, so the relevant mixed derivatives are valid on each smooth side, with a hull at the cusp. Piecewise affine proposals, mean-value integration and Lipschitz continuity justify the full boxes including their boundaries.

Coverage is exact:

- Branch 0: 264 slabs [i/2048,(i+1)/2048] for i=0,...,263. Their union is [0,33/256].
- Branch 1: 78 slabs [i/4096,(i+1)/4096] for i=528,...,605. Their union is [33/256,606/4096].
- The endpoint ell_* lies strictly below 606/4096 because (606/4096)(2.60011967505960)^2>1. Thus every supercritical aspect is covered, including arbitrarily close to the threshold.

Each slab uses the stated default dyadic N; on a failed enclosure the program increases resolution or bisects that exact slab. It accepts a slab only if all of its descendants pass, with a hard finite recursion limit. A failed interval cannot silently disappear. The full cover and every acceptance inequality are finite and independently reproducible.

Finally, differentiating tan(beta/2)=c(a^(-2))/a gives beta'(a)/sin(beta(a))=-1/a-2c'/(a^3 c). Since c'>0, the claimed stronger strict angular derivative inequality follows. The limiting values of c then give the two-sided width bounds.

## 7. Replay and formal algebra

Compile on an IEEE binary64, round-to-nearest platform using the explicit no-fast-math/no-FMA flags:

    g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math -frounding-math \
      sims/ellipse_cutoff_monotone_agent90.cpp -o /tmp/ellipse_cutoff90
    for i in $(seq 0 263); do /tmp/ellipse_cutoff90 0 "$i" || exit 1; done
    for i in $(seq 528 605); do /tmp/ellipse_cutoff90 1 "$i" || exit 1; done

The driver may be parallelized by whole slabs. Every base slab must report SLAB PASS with the correct branch and index; the output also reports each accepted leaf's strict lower sign bound. The exact result summary accompanies this manuscript.

[EllipseCutoff90.lean](../sims/EllipseCutoff90.lean), exact blob c4cd029fd1a0ad443de71ac64ba711adc9f9adf3, has 13 local kernel-checked declarations in Lean 4.36.0-rc2: paired radicand differences, numerator factors, normalized pairing identity, divided difference, directional sign implication, three exact coverage checks, two affine positive-part moment identities and the sup-norm residual rearrangement. Standard axioms only. This is algebraic/arithmetic formalization, not an end-to-end Lean proof of the analytic Fredholm equation or the floating interval implementation.

## 8. Evidence level

Conditional author-level proof of strict global cutoff monotonicity, contingent on the pinned support topology. The present contribution is the normalized angular ratio and uniform a posteriori sensitivity certificate; it resolves the compact sign obstruction left by the previous A90 work and is not another finite floating scan. Do not increment the original problem count. Independent review should reconstruct the sign criterion, verify the indicator mismatch treatment and signed-source Taylor bounds, and replay the complete slab list with the exact source and flags.
