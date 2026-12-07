# Global noncrossing of optimal hinge cuts; the exterior-cap obstruction

Agent 5, 2026-12-07. Analytic author-level theorem, exact rational counterexamples to two stronger auxiliary bounds. Independent review and external priority pending. No original-problem count change.

## 1. Global reduction of every possible counterexample to axial sufficiency

Use the signed weighted meridian D={(t,z):a<=t<=b, |z|<=r(t)} and measures M=|z|^(m-1)dt dz/2, S=|z|^(m-1)dH^1/2 for arbitrary continuous concave r positive in the interior, m>=1. Let q0=M(1)/S(1), Lambda the full capacity, and lambda_ax the exactly classified axial value in [general-axial-stress-agent5.md](general-axial-stress-agent5.md). The A20/A33 planar hinge comparison theorem and attainment give an optimal martingale from M to some nu<=Lambda S.

**Theorem 6 (strict exterior-cap reduction).** If Lambda>lambda_ax, then some maximizing hinge, after reflection of the t and z coordinates and positive scaling, is

    h(t,z)=(p t+q z-k)_+,   p>0, q>0, k>p b.

In particular it vanishes on the *entire* axis and its reflected cut intersects its own zero line strictly outside the meridian, beyond the favored endpoint. If Lambda=lambda_ax>q0, every maximizing genuinely nonaffine hinge is either axial or has exactly this exterior-cap form up to reflection. In the flat case Lambda=q0, any nonaxial genuinely nonaffine maximizer has this form or its complementary hinge does. Pure transverse nonaffine hinges never maximize. Therefore axial exactness for every concave homothetic profile is equivalent to excluding a strict excess of these strictly exterior cap ratios over the known axial value. One need not search any oblique line crossing the axis.

**Planar noncrossing lemma.** Let D be a compact planar convex body, M positive on every nonempty open subset of its interior, and nu a boundary-supported measure with M<=cx nu. If equality holds for two hinges whose distinct, nonparallel zero lines intersect in the interior, no such martingale exists. Proof: Jensen equality for a hinge (l)_+ forces conditional targets to preserve the closed sign half-plane of l at every source point with strict sign (almost everywhere). Indeed on the positive side E[l]=l(x) and E[(l)_+]=l(x) force E[(-l)_+]=0; on the negative side E[(l)_+]=0. Choose one open wedge of the two lines and sign its two affine forms positively there. On the compact true boundary in its closed wedge, their sum has a strictly positive minimum: a zero would be the unique common intersection point, which is interior. (If the boundary set is empty the obstruction is immediate.) The source occupies positive mass in the open wedge arbitrarily near the intersection, where the sum is below that minimum. Conditional barycenter preservation is impossible there. This is a planar statement; the unique-intersection argument is not asserted in dimension >2.

If h maximizes the capacity ratio then

    M(h) <= nu(h) <= Lambda S(h)=M(h).

Thus Jensen equality holds and nu=Lambda S wherever h>0. Its z-reflection is also a maximizer. For a tilted h with p*q nonzero, the two distinct zero lines meet at (k/p,0). By noncrossing their intersection cannot be in the interior axis interval. After reflection assume p>0, q>0. Either k>=p b or k<=p a. In the second case the two positive half-planes cover the entire boundary up to S-null points, because p t-k>=0 on the axis and at least one of the reflected forms is positive except at possible axis endpoints. Thus saturation implies nu=Lambda S, whence Lambda=q0. At this flat value the affine moments of M and Lambda S agree; subtract the signed affine identity to see that (-p t-q z+k)_+ is also a maximizer, and reflect it to the first case.

It remains to exclude equality k=p b in the outward case. If the hinge has positive integral then r(t0)>(p/q)(b-t0) for some t0<b (a positive value at an end cap also implies one in the adjacent interior). Concavity implies this strict inequality for every t0<t<b. Consider the central sign cell for h and its reflection:

    |z| <= (p/q)(b-t).

Its true boundary portion with t>t0 consists at most of the single point (b,0): on the lateral graphs r is strictly above the wedge, and at the right cap the wedge has shrunk to a point. This point is S-null, so nu cannot charge it. Yet the open interior of the central wedge at t>t0 has positive M-mass. Jensen equality for both hinges confines its conditional targets to that cell, and all allowed targets have t<=t0 almost surely. This contradicts the axial barycenter. This proves strict exteriority k>p b, including when r(b)=0 or r(b)>0.

**Pure transverse directions.** Let R=max r and, for 0<u<R, let [A(u),B(u)] be the superlevel interval of r at height u. A is convex nondecreasing, B concave nonincreasing, and ell=B-A is nonincreasing. In the positive half-meridian the projected source density at radial level u is u^(m-1)ell(u), up to a common factor; the projected true boundary density is

    u^(m-1) [sqrt(1+A'(u)^2)+sqrt(1+B'(u)^2)].

End caps are included as constant inverse branches. A maximal plateau contributes an additional reference atom at R and no source atom. The density ratio is nonincreasing, since both absolute inverse slopes are nondecreasing. Its lower tail limit is zero if ell(R)=0, or the plateau atom gives ratio zero. Normalized reference therefore strictly stochastically dominates source on every continuous nonconstant nondecreasing radial test: apply opposite-order covariance of the ratio and the test, with a strictly separated pair of positive-measure intervals (or the final atom). In particular the symmetrization of a genuinely nonaffine pure transverse hinge is a nonconstant increasing radial function, so its ratio is strictly below q0. This completes the proof.

## 2. Continuation and additional necessary conditions

Theorem 6 plus compactness gives another short proof of the open-neighborhood conclusion of Theorem 5 in [general axial stress](general-axial-stress-agent5.md): a nonaxial maximizer or strict excess approaching a strictly flat reference can be taken to be an outward cap. Normalize its slope and take a converging subsequence of cuts; the uniform cap estimate in Theorem 5 excludes vanishing hinge support. The limit would be a nonzero nonnegative affine function vanishing on the entire axis of the symmetric meridian, impossible (an affine function proportional to z cannot be nonnegative there). The longer centroid-localization proof in Theorem 5 additionally gives the explicit relative opposite-mass mechanism.

More generally, at an axial-exact profile with no maximizing outward cap, axial exactness persists in a uniform-profile neighborhood. Indeed the same compactness argument excludes a sequence of strict-excess outward-cap maximizers converging to the profile: the limit is a nonzero maximizing outward cap (the intercept may initially be at the endpoint, but Theorem 6 excludes it). Thus any first loss of axial exactness along a continuous path of profiles from a symmetric starting profile must involve a *tie* between the axial maximum and an exterior cap; continuity of lambda_ax follows by the same normalized hinge compactness or by Theorem 1 and endpoint continuity. This does not exclude such a tie globally.

At an outward-cap maximizing hinge put g(t)=(k-p t)/q>0. The positive cap C_+={z>g(t)} and its reflection C_- are disjoint, and the central cell C_0={|z|<g(t)} is the remaining part (all intersected with D). The optimal martingale preserves each of these three cells by Jensen equality, and on C_+ and C_- the target is exactly Lambda S restricted there. Lines have zero M mass; their intersections with true boundary also have zero S mass for this genuinely crossing exterior cap: the positive set has a nonempty interval of t with r(t)>g(t), and a zero segment on a concave lateral graph can occur only away from that interval's closure or at an endpoint, by monotonic secant slopes. Even if a line segment of zero boundary were retained, it can only serve the adjacent sign cells, and the next scalar necessary conditions should then include that boundary mass explicitly. For the strictly crossing cap, a zero segment on the same lateral graph cannot coexist with a strictly positive interval and strict negative side on both ends unless it lies outside the active interval; check zero segments separately in nonsmooth applications.

In the no-zero-boundary-segment case this gives the exact necessary mass and both first moment identities

    int_{C_+} (1,t,z) dM = Lambda int_{C_+ intersect boundary D} (1,t,z) dS,

and the central cell source must be in convex order below a boundary law of cap Lambda supported on its true boundary part. In particular every nonnegative axial hinge on the central cell gives a necessary one-dimensional inequality with source projected density min(r,g)^m/m and reference lateral density r^(m-1)s only where r<=g, plus the truncated true end caps. No artificial cut boundary is available. If there are zero-boundary segments, replace the exact cap-only moment identities by the identities including the restricted target mass on the zero set, whose density is <=Lambda. These are useful extra constraints for exact algebraic searches.

If a nonflat interior axial optimum at cut k_* ties an outward cap, the upper cap cannot intersect t<k_*. To see this, take the saturated optimum above k_* and replace the low part by the radial fiber martingale. The axial hinge enforces separate sign regions; any target mass on t=k_* is S-null for an interior cut. The low lateral density then equals d(t)=r/(m s)<Lambda almost everywhere for t<k_* by the increasing-side argument of Theorem 1 (strict because the root occurs before the turnover of Q). Consequently any maximizing hinge must vanish on all those low lateral points by saturation, and by continuity on the entire low cross-sections. Its cap must start at or beyond k_*. The crossed-cut lemma independently excludes an interior intersection of its line with t=k_*. These are necessary, not sufficient, for a first-tie obstruction.

## 3. Exact counterexample to bounding outward caps by affine tests

It is tempting to finish Theorem 6 by bounding every exterior cap by the mass ratio q0, or even by the best nonnegative affine ratio. Both statements are false. Here is a strictly exterior rational example, in transverse dimension m=20 (ambient dimension 21).

Write physical axial coordinate t=L x with L=1/1000, x in [0,1]. Take the concave polygonal radius with knots

    (x,r)=(0,0), (2/5,1), (1,17/20).

Choose the exterior meridian hinge h=(x+(3/5)z-1001/1000)_+. Its axis intercept is strictly beyond x=1. The exact ratios, all divided by L, satisfy

    outward cap > 13/100,
    affine x < 3/25,
    affine 1-x < 3/25,
    mass ratio < 3/25.

In fact the exact rational enclosures from [axial_cap_certificate_agent5.py](../sims/axial_cap_certificate_agent5.py) give approximate endpoints 0.1357223..0.1357233, 0.1148517..0.1148523, 0.0892867..0.0892871 and 0.1016238..0.1016243, respectively. All nonnegative affine tests have ratio bounded by the larger axial endpoint ratio, as proved in Theorem 5. But this is **not** a counterexample to full axial sufficiency: the nonlinear axial hinge (x-2/5)_+ alone has ratio/L >4/25, whereas the exterior cap ratio/L<7/50. Theorem 1 further optimizes the axial cut exactly.

Proof and reproducibility: on a radius-linear segment with slope v in x, the true lateral area factor is sqrt(L²+v²), enclosed rationally by |v| and |v|+L²/(2|v|). The cap threshold g=(1001/1000-x)/(3/5) is everywhere positive. The positive half-meridian numerator divided by the common L factor is

    (3/5) integral_{r>g} [r^(m+1)/(m+1)-g*r^m/m+g^(m+1)/(m*(m+1))] dx.

Its lateral denominator is (3/5) integral_{r>g} (r-g) r^(m-1) sqrt(L²+v²) dx and its end-cap denominator is the same radial integral expression as the numerator evaluated at each end, without dx. Everything except the lateral square root is a rational polynomial integral over rational endpoints. The script integrates with fractions.Fraction, encloses the square roots as above, and checks all strict rational inequalities. A genuine planar affine hinge in the weighted meridian is sufficient for the ambient capacity lower bound through the A33 weighted reduction. The example therefore applies to actual circular or centered tangential homothetic bodies; it only disproves the two proposed auxiliary upper bounds, not an original open problem.

## 4. Scalar Lean checks and remaining issue

[AxialLocalization5.lean](../sims/AxialLocalization5.lean) checks the exact centroid-advantage identity, relative localization inequality, concavity chord lower bound, unique intersection algebra, and square-root enclosure algebra with Lean 4.36.0-rc2; all five declarations PASS with only propext, Classical.choice, Quot.sound. The analytic martingale geometry and integration are not formalized. The exact rational certificate above PASS with standard-library Python.

The remaining global question is now sharply delimited: prove strictly exterior-cap inequalities against the *nonlinear* axial optimum, or construct a genuine excess. General random polygon and differential-evolution experiments in dimensions m=1,2,5,10,20,60 found no such excess, but are floating exploratory searches, not a proof or exhaustive certificate. They did discover the obstruction to affine-only comparison, verified exactly above. In particular no claim of global unrestricted axial sufficiency is made.
