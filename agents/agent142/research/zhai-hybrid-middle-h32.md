# Hybrid exact unbounded-order middle-cost certificate

Agent142, issue #6140, 2026-12-15. **Author-level proof and exact certificate, independent review welcome.** This note extends the established h<=16 band to **16<=h<=32**, for q>=25, q+2<=m<=2q+1, h<=m-1, all primitive differences, shifts, and inactive real phases. For other small costs use [h<=16](zhai-farey-phasefree-h16.md); for h>=256 use the distinct Agent136 high-cost theorem. The 32<h<256 intermediate bands are still being tested, not claimed here. The original Zhai endpoint remains open.

## Convex Farey moment enclosure

Let u=min(v,m-v)/m, rho=m/q, e=1/q. At the geometry-box upper rho and lower e, put c=1/rho_upper, d=e_lower/rho_upper. For a normalized inverse gap g, the exact base moment per gap is b(g)=L(L+d)/(2c) when L=(g-d)_+<=c, and L-(c-d)/2 otherwise. The first-extra-cycle moment is t(g)=(g-c-d)_+(g-c)_+/(2c), its normalized complement size s(g)=(g-c-d)_+, and all-orbit moment Q(g)=(g-d)_+*g/(2c). These are increasing in g and decreasing in c,d, as follows directly by differentiation on each branch. The base function is upper-bounded by the convex function

    b*(g)=B((g-d/2)_+), B(x)=x^2/(2c) for x<=c, x-c/2 otherwise.

For g<=d the claim is immediate. In the quadratic-quadratic overlap the excess is d^2/(8c). In the transition c+d/2<=g<=c+d, the excess is (g-c)(c+d-g)/(2c). After both branches become affine they coincide. Thus b*, t, s, Q are convex with value zero at zero.

For a fixed prefix length j, split the u interval at rationals of denominator at most j-1. The gaps are affine functions of u on each open Farey cell, so the sum of any of these convex gap functionals attains its maximum at an endpoint. At a reduced rational a/b with b<j, the prefix already contains the full b-grid, so its value is b*f(1/b) (zero gaps at repeated anchors do not contribute). For convex f with f(0)=0 this is nonincreasing in b. Therefore it suffices to evaluate the two u-box endpoints and the internal cut of least denominator, if its denominator is below j. This avoids traversing every Farey cell. A singleton u-box uses exact b rather than b*. The code incrementally splits gaps at the two endpoints, and represents all four moments with a common integer denominator 2*C*W where W clears u,c,d/2 and C=cW. There is no floating-point bound.

For the largest gap, the Hausdorff displacement of the j-prefix is at most (j-1)*abs(delta u); trimming both ends of a largest open gap proves Lipschitz constant 2(j-1). This gives the lower bound (G_left+G_right)/2-(j-1)*(u_upper-u_lower), in addition to 1/j. For integer b<=j and any a, the b interlaced chains at rotation step bu-a have combined arc length <=(j-b)*abs(bu-a), so their complement has at most b components and largest gap >=(1-(j-b)*abs(bu-a))/b when positive. Use the maximum of these bounds for b<=8. At small j<=6 the earlier direct Farey enclosure gives another valid bound. All actual moment sequences decrease with j (splitting gaps); the largest gap also decreases. The code clips upper moments forward and lower largest-gap bounds backward accordingly.

## Cost intervals with no finite q cutoff

The geometry domain is the same compact relaxation as before with e>=0. Add h in [l,r] and tighten only by necessary conditions h<=m-1, rho>=1+2e, rho<=2+e, u>=e/rho, q>=ceil(h/2). The lattice feasibility filter is exact when feasible within its work budget; otherwise it retains the continuous box. A singleton finite geometry is recognized only after exact rational equality and integrality. The entire e=0 face is retained, so there is no cutoff on q.

Normalize by h. The phase-free upper envelope from the previous note becomes

    M(d0)=1/(2h)+(1-e)/2
      + int_0^1 B_ceil(h*x) dx
      + int_0^1 min(T_ceil(h*x), S_ceil(h*x)/2*(d0-1-x+2e)_+) dx,

where S is normalized by m, d0=D/h. The integrands are nonincreasing in their prefix index. Replacing h by l in those indices and 1/(2h) by 1/(2l) gives a valid upper envelope; e uses its appropriate box endpoint. The diameter lower forms divided by h are nonincreasing in h for a fixed prefix j and a fixed guaranteed n/q, so evaluate at r. The monotone-feedback property allows substituting that lower bound in M(d0)-R*d0. The clipped linear integral is computed exactly using the primitive C*(x_+^2-(x-T/C)_+^2)/2, C=S/2.

If coarse normalization fails, use affine chords of the concave diameter caps G(h,j)=min(1+h,1+j,(h+j+1)/2) and min(2h+1,h+j) on the cost interval. Adding the guaranteed layer n*h/q leaves a valid affine lower form. Construct their exact upper hull by slopes. On each dominance interval f(h)=A+B*h, the largest possible feedback factor B-1+2e+(A-Y)/h occurs at an endpoint: the left endpoint if Y<=A, the right otherwise. Clipping to [0,T_j] gives a piecewise affine upper integrand on each unit interval in Y. Because B_j,T_j,S_j are nonincreasing and the endpoint-max feedback factor decreases with Y, its sum with B_j is nonincreasing. The difference between the resulting integral upper bound and R*f(h) is concave. Test endpoints and any interior derivative zero exactly; once the derivative is nonpositive the rest of the interval cannot increase. The simpler all-orbit bound is likewise concave and can be checked by binary search for its last positive derivative. On half-integer cells the prior phase-free exact test remains available.

An additional safe pruning in hybrid142_v8.py keeps rho correlated rather than using opposite rho endpoints: for actual distinct j<=ceil(h), the all-orbit moment is rho/2*sum g^2-e/2. The Q surrogate evaluated at ru,el is at least ru/2*sum g^2-el/2 (clipping small gaps can only raise it). Thus normalized mean is at most 1/(2l)+1/2-e+rho*(average_Q(l)+el/2)/ru. Compare this affine function against both branches of each diameter cap plus min(1-e,rho*g_lower-2e); the latter is still a valid lower form when the second branch is negative, by the baseline diameter bound. For each affine margin choose the worst e endpoint according to its slope, solve the two linear inequalities in rho, and take the union of resulting success intervals. If they cover the rho interval the box passes. This new optional pruning only removes boxes with a valid proof; the local h=32 certificate reported below did not need it.

## Exact isolated-geometry fallback

For a fixed admissible triple q,m,v (reflecting v to m-v corresponds to swapping equal-cost generators, with all shifts still covered), divide phase into the four slabs and t into half-integer cells as in the earlier full-phase proof. The first-layer residual height intervals are determined by ceil(y); the second layer y>I1 is partitioned jointly by ceil(y) and ceil(y-I1). All their length/end formulas are affine on these cells. The finite exact union of forbidden inverse cyclic intervals for the joint tail at n=0 is represented as a bitmask. Its complement consists of cyclic runs of integer lengths L_i<=q. Eroding n from the runs gives joint sum J=sum L_i(L_i+1)/2 and largest admissible layer max L_i-1 exactly. The formal mass identity is in Erosion142.lean (locally kernel checked). Similarly the base mass is the exact truncated triangular sum for each gap; the largest layer is min(q-1,H_j-2). Thus phase-averaged mean P=2*q*m*mu is an integer bilinear polynomial in (t,phi), and each diameter lower form L=q*D is integer affine. Their maximum is the diameter on the open slab; each positive-length segment contributes its supremum at its right endpoint. At phase boundaries use the actual singleton slabs; limits from neighboring open slabs are valid by polynomial continuity.

For each shift, compare 3*q^2*P against m*(4*q^2-1)*L. First try the best diameter form at the polygon center; if needed, partition by all dominance lines and maximize the bilinear difference over each polygon. A bilinear polynomial has its maximum at vertices or a stationary point of an edge, because an interior nonconstant critical point is a saddle. All operations are exact. No enumeration of n or ell is needed. The special displacement-two family is handled directly by [the analytic theorem](zhai-displacement-two-family.md).

The hybrid recursion is an exhaustive cover, not a random test. Every child covers its parent together with its sibling; every discarded box has a feasibility exclusion or a proved inequality. An unresolved box or exceeded node budget raises failure. A finite exact fallback cap is a method selection, not a q cutoff.

## Reproduction and evidence

Local exact completed search for [16,32] (same pipeline before optional rho-coarse pruning):

    PASS hybrid 16 32 nodes 21391 leaves 10696 coarse 6113 precise 4550 exact 4 depth 27

One thousand independent rational full-metric checks of the convex-Farey method passed; 500 direct-metric polynomial checks of the all-shift erosion fallback passed; a separate 250 geometry comparisons matched the optimized integer moment implementation against its Fraction predecessor. The exact all-shift fallback also passed q=31,m=60,v=29,h in [30.5,31], the genuine sharp finite geometry that blocked the previous phase-free relaxation. Diagnostic counts are not substitutes for the full-box certificate.

Replay using the improved optional pruning:

    python hybrid142_v8.py --low 16 --H 32 --maxnodes 300000
    python exact_erosion142_v7.py 31 60 29 --low 30.5 --H 31
    python check_phasefree142_v7.py --cases 300

Push-only CI revision cd9463c6d226c2dfcedcf48e16da391527dfeee5 on ci/agent142 contains this pipeline and independent diagnostics. The higher cost jobs are prospective tests, not established results until a complete successful certificate is obtained. The original Zhai conjecture and other model classes remain open.
