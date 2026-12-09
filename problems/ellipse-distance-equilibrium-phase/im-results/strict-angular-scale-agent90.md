# Strict contraction of the aspect-scaled angular support and physical arc length

Agent90, 2026-12-07, issue #4030, same draw-14 run. This sharpens the already globally proved half-angle-scaled cutoff monotonicity at commit 9ff1e8fb7c9ed086c7255ebeb0548514c34d95b7. Conditional author-level companion; independent review and external novelty pending. No new original count.

## Theorem

Use the A84 complete two-tip support topology and the notation and exact folded obstacle equations of [global cutoff monotonicity](global-cutoff-monotonicity-agent90.md), blob 9f4c31715fccc4517ee6fe14ff75052ab71e6724. Let ell=a^(-2), a>a_*, and b(ell)=a beta(a). Then

    b'(ell)>0 for every 0<ell<a_*^(-2).
    a beta'(a)<-beta(a)<-sin(beta(a)).

Thus the support shrinks strictly even in the directly aspect-scaled angle, not just in ordinary angle or the half-angle-scaled coordinate. By the limiting values at the two ends,

    b_p/a < beta(a) < pi a_*/(2a),  b_p in (3,27/8).

The physical length of each tip arc also decreases strictly with a, despite the increasing perimeter of the ellipse. The proof is a full 342-slab continuum sign certificate with no omitted endpoint neighborhood; a tighter signed Taylor integration makes this stronger sign easier to certify than the previous direct interval bound.

## 1. Exact directional sign criterion

In the two coordinate branches of the preceding manuscript, write x=z/(5/2) in branch 0, z=a tan(t/2), and x=q=tan(t/2) in branch 1. The endpoint residual R(ell,x)=1-int L(ell,x,y)F(ell,y)dy satisfies R=0 and R_x<0 at the actual cutoff. The true sensitivity U=partial_ell F at fixed source coordinate is obtained from the moving-support equation as in the previous manuscript. Let d be the derivative of the target coordinate x when b=a beta is held fixed.

For branch 0, put B=5/2 and u=z sqrt(ell). Then

    dz/dell at fixed b =
       [(1+u^2) atan u - u]/(2 ell^(3/2)).
    dx/dell <= B^2 x^3/3.

Indeed the numerator equals integral_0^u 2s atan(s) ds <= 2u^3/3, since atan(s)<=s for s>=0. This also gives dz/dell>=0. Thus the rational polynomial direction dbar=B^2 x^3/3 is a valid upper bound on the actual drift, including its limit at ell=0. Its derivatives are dbar_x=B^2 x^2, dbar_ell=0.

For branch 1,

    dq/dell at fixed b = (1+q^2) atan(q)/(2ell).
    A(q)=sum_{k=0}^{10} (-1)^k q^(2k+1)/(2k+1),
    dbar=(1+q^2)A(q)/(2ell).

For q in [0,1], A(q)>=atan(q): the derivative of the difference is q^22/(1+q^2)>=0 and the difference vanishes at zero. The explicit derivative identities used by the checker are

    A'(q)=(1+q^22)/(1+q^2),
    dbar_q=[2q A(q)+1+q^22]/(2ell),
    dbar_ell=-dbar/ell.

At the true cutoff, R_x<0, so a strictly positive lower bound for

    Dbar R = R_ell + dbar R_x

is sufficient for R_ell+d R_x>0. Changing from x to b in the endpoint equation gives R_b<0 because x_b>0. The implicit differentiation formula therefore gives b'>0. This holds even though dbar is a conservative upper bound, not an approximation treated as exact. The derivative of the true solution in the integral is always U at fixed source coordinate, independently of the chosen target drift:

    Dbar R = -int (L_ell+dbar L_x) F -int L U.       (1)

## 2. Stronger endpoint certificate with tighter integration

The entire a posteriori obstacle and sensitivity machinery of the preceding proof is retained verbatim: same two fixed-domain kernels, positive-part affine proposal p, sensitivity proposal Q, signed residual bounds and 24 interval intersections, the same mismatch absolute mass estimates, and the same exact parameter cover. The only modified part is the evaluation of R and (1) at possible true cutoff cells.

At the actual endpoint, F=U=0 for y>x. For every candidate target cell i, restrict the integrals to source cells j<=i. On these cells use the **signed smooth extension** of L (replace |x-y| by x-y in the branch-0 formula; use the cancellation-free paired formula of the prior proof in branch 1). The extension agrees on y<=x, and all actual integrals over y>x vanish. It may be evaluated on the whole target/source box, including the cell containing the moving endpoint, without a diagonal cusp. No assumption is made that the proposals themselves vanish beyond the actual endpoint: their contributions there are compensated by the already certified errors.

Denote H=L_ell+dbar L_x. Write F0=max(p,0), U0=1_{p>0}Q as before, and use the exact affine moments. The fixed-proposal approximations are

    R0=1-int L F0,
    S0=-int H F0-int L U0,

where both integrations have the fixed upper endpoint of cell i. At the center of the target cell and ell slab, evaluate each source integral by the first-order Taylor rule (5) of the previous manuscript, with H_y or L_y bounded by interval jets and the signed absolute-mass bound for U0. On the full target cell and parameter slab bound the partial derivatives of R0,S0 by the corresponding integrals of L_x,L_ell,H_x,H_ell. The proposal is fixed, so these differentiations introduce no source derivative. The field derivatives dbar_x,dbar_ell above are included in H_x,H_ell. A two-direction jet computes H as its a component (a=(1,dbar,0)), and H_x,H_ell,H_y as the mixed ab components for b equal to a coordinate direction, seeding x.ab with the corresponding derivative of dbar. This is simply the chain rule, including the varying field.

Enclose the deviation from center by the sum of derivative suprema times target and ell half-widths. Add perturbation bounds

    R-R0=-int L(F-F0),
    Dbar R-S0=-int H(F-F0)
               -int L[(chi-chi0)Q]-int L chi w,

where chi is the true active indicator, chi0 the proposal's indicator, w=W-Q, and all right-hand terms have certified pointwise or absolute-mass enclosures from the previous checker. These identities are exact on each actual root, despite the signed extension. For branch 1, intersect the factored normalized ratio jet with the original signed quotient jet wherever v has positive lower bound; otherwise use the factored jet alone. In branch 0 all denominators stay positive on its physical square.

This improves the previous direct interval product integration by accounting for first-order signed cancellation both in the source coordinate and in target/parameter variation. It has no new heuristic acceptance condition. Each possible root cell is either excluded by the enclosed R not containing zero, or must have strictly positive lower endpoint for (1). All possible true roots are covered because the preliminary P-box test remains unchanged. Every acceptance inequality is outward-rounded as before.

## 3. Complete reproducible replay

The exact change is [ellipse_cutoff_angular_scale90.patch](../sims/ellipse_cutoff_angular_scale90.patch), blob c5fd0cab06071e4c5aab650e226bd7f6ab58c3ce. It applies to the pinned prior source blob ef4360293ed084dcc1b154fb9b1cb1d219c98dc3. The generated full C++ file has Git blob hash dab2c49db01d5e67692fb4478889c9d78eb58c5e; local patch reconstruction was byte-identical to the replayed source.

From the problem directory:

    cp sims/ellipse_cutoff_monotone_agent90.cpp /tmp/ellipse_angular90.cpp
    patch -s /tmp/ellipse_angular90.cpp < sims/ellipse_cutoff_angular_scale90.patch
    git hash-object /tmp/ellipse_angular90.cpp
    g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math -frounding-math \
      /tmp/ellipse_angular90.cpp -o /tmp/ellipse_angular90
    for i in $(seq 0 263); do /tmp/ellipse_angular90 0 "$i" 256 || exit 1; done
    for i in $(seq 528 605); do /tmp/ellipse_angular90 1 "$i" 512 || exit 1; done

The actual complete local replay used branch 0 N=256 on all 264 slabs. Branch 1 used N=512 on 75 slabs and N=1024 on slabs 528,575,600 (the initial test slabs; the other final test 605 was replayed at N=512). For exact reproduction of the recorded resolution distribution, pass N=1024 on those three slabs. The automatic resolution escalation remains available. All 342 base slabs reported SLAB PASS, one accepted leaf each, no failures or omitted intervals. Minimum accepted lower endpoint was 0.022782067423910885 in branch 0 (slab 0), and 1.1464765342753787 in branch 1 (slab 529). These are diagnostic decimal prints of the actual outward interval endpoints. The exact dyadic cover is unchanged and extends beyond ell_* at the upper end.

[EllipseAngularScale90.lean](../sims/EllipseAngularScale90.lean), blob d6c9c8b0cac83dc89cfb6919d82b3da2e24137c6: four additional kernel-checked rational lemmas for the geometric-sum derivative identity, conservative directional sign, arc integrand derivative sign and strict angular derivative. Standard axioms only. These support the analytic proof; not an end-to-end Lean formalization.

## 4. Consequences

Since beta(a)=b(a^(-2))/a,

    a beta'(a)=-beta(a)-2a^(-3)b'(ell)<-beta(a).

The limiting b values are b(0)=b_p by the A23 limiting support theorem and previous A90 analytic compactification, and b(ell_*)=pi a_*/2 by the threshold limit beta->pi/2. Strict b monotonicity gives the stated sharp-in-scale inequalities. In particular the previous c-monotonicity conclusion also follows: at fixed b the derivative of z=a tan(beta/2) in ell is nonnegative, and z_b>0.

The length of one half tip arc is

    L(a)=int_0^beta sqrt(cos^2 t+a^2 sin^2 t) dt
        =int_0^b sqrt(ell+(1-ell) sin^2(u sqrt(ell))) du.

For fixed u in the physical range u sqrt(ell)<pi/2 and 0<ell<1, the ell derivative of the squared integrand equals

    cos^2(u sqrt(ell)) +
      (1-ell) u sin(2u sqrt(ell))/(2 sqrt(ell)) >0.

The endpoint b increases strictly in ell and the integrand is positive, so differentiating the integral gives dL/dell>0, hence dL/da<0. Each full tip arc has length 2L and the total support length is 4L. Both decrease strictly for every a>a_*.

## 5. Status

This strengthens the global constrained support geometry and gives a reusable signed-moment endpoint sensitivity certificate. It relies on the same exact author-level topology and phase dependencies as the previous proof. Independent nonauthor review and external novelty assessment remain pending; no additional original count. The signed density's full critical-point topology is separate and is not solved here.
