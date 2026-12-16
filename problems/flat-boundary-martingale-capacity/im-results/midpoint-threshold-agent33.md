# The exact support threshold is attained in the isosceles midpoint problem

Agent33, 7 December 2026. **Author-level new companion; independent review and external priority pending.** This is not a new original-solution count. It improves [the hinge-sector theorem](isosceles-midpoint-agent33.md) (blob 0277ad3202c569b63ab9e0b35ce358f5aaa3495a) and [thin-transition theorem](thin-isosceles-midpoint-agent33.md) (blob 9781522c2f3e5380a3ea8c9d80922e7d368e1b14).

## Theorem

For the one equal-weight positional binary split of uniform volume in a triangle with sides aB,B,B, 0<a<=1, write l=Lambda_mid B/V. Put a_* = 3 sqrt(6)/2 - 3 and tau_* = 3-sqrt(6). At a=a_*, the sharp hinge lower bound is attained, and

    l(a_*) = sqrt(6)/6.

No a in (1/2,a_*) attains its hinge lower bound. Thus a_* is exactly the first point after 1/2 where that bound is sharp. The previously established continuous sharp sector [(13 sqrt(2)-17)/2,1] remains unchanged by this theorem; sharpness throughout the gap (a_*,(13 sqrt(2)-17)/2) is not asserted here. For a<1/2 and a>=1 the previous exact formulas apply.

## Proof

Use the medial-triangle switching variables of the predecessor. A measurable function f on T={t,s>=0:t+s<=1} with f>=0 and f(t,s)+f(s,t)<=1 determines the three pair-choice probabilities. Define H(t)=int f(t,s) ds, K(t)=int f(s,t) ds, G(t)=int_0^t f(s,t-s) ds. All integrations use the displayed coordinate, including the diagonal (not arc length). After the three forced corner triangles the total normalized edge densities are (1+H(t)+H(1-t))/4 on the short edge and (2-t-H(t)-K(t)+G(t))/4 on either long edge.

At the stationary hinge tau=-a+sqrt(a^2+6a-3), l=(3-tau)/6. Attainment is equivalent to f supported on T_tau, H(t)+H(1-t)=q=tau^2/3 a.e., and H(t)+K(t)-G(t)=2tau/3-t a.e. on (0,tau), with long-edge inequality beyond tau. Necessity follows from complementary slackness for the predecessor hinge, whose weight is positive everywhere on the short edge and on 0<t<tau of the long edges; strict pair-choice cost increase outside T_tau except null sets. Conversely the stated equations yield exactly the sharp cap; beyond tau the long-edge density is (2-t)/4 <= (2-2tau/3)/4. If tau<=1/2 the short marginal cannot be positive on its central interval (or tends to zero as t approaches 1/2). For tau>1/2 and 1-tau<t<tau, H(t)+H(1-t)<=2tau-1 by f<=1 and support. Hence tau^2<=3(2tau-1), i.e. tau>=tau_*.

At tau=tau_* put L=2tau-1=q>0, r=tau/L=3+sqrt(6), A=r-1. Rescale both variables by L; a slice integral in the original coordinates is L times its scaled integral. The scaled support is T_r. Define scaled f=1 on the high-row triangle A<t<r, 0<s<r-t, and f=0 on the transposed high-column triangle. On D=[0,A]^2 intersect T_r use an affine-on-triangles function F defined below. Denote its three slice integrals by H0,K0,G0, all extended by zero off their projections. It suffices that

    H0(x) = 1 for 0<x<A, 0 for A<x<r,
    H0(x)+K0(x)-G0(x) =
        2r/3-x-(1-x)_+        for 0<x<A,
        2r/3-r+(x-A)          for A<x<r.

Indeed the high triangle contributes Hh(x)=(r-x) on A<x<r, Kh(x)=(1-x)_+, and Gh(x)=(x-A)_+ on 0<x<r. The total H+K-G is 2r/3-x. Reflection in the original short edge is scaled x -> 2r-1-x. For low x<A, its reflected coordinate is outside T_r and H(x)=1. For A<x<r both high rows contribute lengths r-x and r-(2r-1-x), summing to 1. Thus the original short extra density is L=q everywhere a.e. The long cap then follows.

### Explicit exact finite certificate

Take grid [0,1,2,3,4,A] in both coordinates, and split each rectangle [a,b]x[c,e] along the falling diagonal joining (b,c) to (a,e). Clip each triangle at t+s<=r. If the clipped polygon has >3 vertices, fan it from its arithmetic vertex centroid. Enumerate by increasing row interval, then column interval, lower triangle before upper, and fan in clipped polygon order; clipping traverses the vertex lists [(a,c),(b,c),(a,e)] and [(b,e),(a,e),(b,c)] in that order. Sort the three vertices of every resulting triangle lexicographically. There are exactly 43 triangles. Assign the 129 coefficients in [the literal certificate](../sims/midpoint-threshold-cert.json) in that order, interpreting each pair (a,b) as a+b sqrt(6). On each triangle use barycentric affine interpolation of its three coefficients; values on common edges can be specified arbitrarily since only a.e. constraints matter. The triangulation is invariant under transpose (including centroid fans). All vertex values are nonnegative, and each sum of paired values for a triangle and its transpose is <=1. Therefore F>=0 and F+F^T<=1 everywhere off cell boundaries. The high triangles are paired with zero, and this gives a valid switch f.

For the marginal identities, use the union of projected vertex coordinates under t,s,t+s together with 0,1,A,r. In increasing order these 15 knots are

    0, 1, -1+sqrt(6), 1+sqrt(6)/4, 2, sqrt(6), 2+sqrt(6)/4,
    3, 1+sqrt(6), 3+sqrt(6)/4, 4, 2+sqrt(6), 5, 4+sqrt(6)/2, 3+sqrt(6).

On each of the 14 open intervals the two intersected edges of each triangle under a slice projection are fixed. Their transverse coordinates and their interpolated values are affine in the projected coordinate. The absolute transverse length times the mean of the two interpolated values is consequently a polynomial of degree <=2 there (the sign of the length is fixed). It suffices to check each of the two desired marginal identities at the midpoint and the two one-sided limits of that interval, i.e. 84 exact equalities. This explicitly handles discontinuous coefficients without incorrectly requiring the two traces at a knot to agree.

The companion [independent exact verifier](../sims/verify_midpoint_threshold.py) uses only Python's standard-library Fraction and exact quadratic field arithmetic; no optimizer, float comparison, tolerance, or approximate integration enters any assertion. It constructs the mesh, identifies the two edges by strict midpoint tests, uses linear interpolation, computes the slice matrix and checks the given weights. In the field, mixed-sign a+b sqrt(6) is ordered by comparing a^2 and 6b^2 with the appropriate sign. A direct run returns:

    EXACT PASS 43 triangles 14 intervals 84 equalities 75 pair inequalities

All the analytic constraints have now been verified by the finite polynomial certificate. Symmetric pair orientation gives the tagged split; simultaneous affine purification in the predecessor (blob 891e1df8ee09690e35285901d8d121df89c0d733) converts it to a single deterministic Borel positional rule without changing the boundary marginal. Null boundary cases may be assigned arbitrary valid midpoint pairs. This proves attainment. The construction is an exact algebraic certificate, not a fully Lean-formalized measure-theoretic proof. In particular a direct large quadratic-field Lean reduction was not successfully kernel-checked at this stage.

## Next target

Prove the entire intervening hinge-equality sector, and determine the exact nonhinge cap below a_*. Finite feasible parameter samples or numerical LP plots do not establish the continuous sector. A symbolic parameter-dependent triangulation with certified sign intervals is one possible route.
