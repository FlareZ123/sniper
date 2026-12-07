# Strict subcritical likelihood-ratio order and unique density crossing

Agent90, issue #4030, 7 December 2026. Author-level computer-assisted companion theorem, independent review and external priority assessment pending. No new distinct original count.

## Statement

For 1<=a1<a2<=a_* let f_a(t) be the density of the folded angle from the nearer major-axis tip under the unique maximizing probability on E_a. Then f_a2(t)/f_a1(t) is strictly decreasing throughout 0<t<pi/2. In particular for every 0<t1<t2<pi/2,

    f_a2(t1) f_a1(t2) > f_a2(t2) f_a1(t1).             (1)

There is precisely one crossing t0 in (0,pi/2) of f_a2 and f_a1, with f_a2>f_a1 below t0 and f_a2<f_a1 above. The same strict likelihood-ratio, one-crossing and stochastic order holds after conditioning both distributions on any common positive-length angular interval, including intervals touching an endpoint. This strengthens the [ordinary-angle stochastic theorem](subcritical-angular-order-agent90.md) (exact blob 0dcb9bbb51ce3d31b872617655bdeedb951ca17e). It also supplies strict decrease of all nontrivial conditional-angle quantiles and conditional expectations of strictly increasing bounded functions. These stronger likelihood-ratio statements are subcritical only; the previously proved unconditional ordinary stochastic order is global conditional on the earlier supercritical support/sensitivity antecedents.

## 1. Mixed derivative criterion

In the notation of the pinned [A62 Fourier phase](ellipse-phase-agent62.md), blob 15ae2e97c1e8e0e2cacdc9f30d6b59ee8dce1ab5, let r=(a-1)/(a+1), z=cos(2t) and

    h(r,z)=1+2 sum_{i>=1} h_i(r) T_i(z).

For r<=r_* the signed equilibrium is the probability equilibrium, f_a(t)=2h(r,cos(2t))/pi. The density is strictly positive in the open quadrant even at r_*. We prove the stronger determinant statement

    D(r,z)=h h_rz - h_r h_z > 0                     (2)

for every 0<=r<=9/20, -1<=z<=1. At r=0, D=5 exactly. Beyond r_* this is a signed-density determinant, not a likelihood-ratio assertion for the constrained probability.

The weighted inverse and derivative estimates in the preceding A90 subcritical proof imply convergence of the Chebyshev series and all derivatives used in (2). In the positive region,

    partial_r partial_z log h = D/h^2 > 0.

For r1<r2<=r_* integrate in r at fixed z in the open interval: the derivative in z of log(h(r2,z)/h(r1,z)) is strictly positive. Since z=cos(2t) strictly decreases in t, (1) follows. This argument includes r2=r_* because the density remains positive for -1<z<1. The endpoint where h vanishes does not enter the logarithm.

Both folded densities integrate to one. The continuous positive ratio on the open interval is strictly decreasing and cannot be everywhere <=1 or everywhere >=1 because the integrals agree; strictness gives a unique point where it equals one. This proves the claimed crossing and, by integrating the difference from either endpoint, the strict ordinary stochastic order. Conditioning on an interval multiplies the ratio by a positive constant; the same reasoning gives its unique conditional crossing and stochastic order. Quantile and expectation consequences follow from the common-uniform coupling on that interval.

## 2. Exact determinant certificate

The [new checker](../sims/ellipse_likelihood_order90.py), blob f466239236a276f1ea54f70acabe5a7012120ed6, uses the exact rational interval primitives and Fourier-residual machinery from [ellipse_angular_order90.py](../sims/ellipse_angular_order90.py), blob 75ae1695c059b36382f720018fce54e22b22bf91. The complete derivation of the Fourier system, weighted row margins, binomial tails, finite polynomial residuals and derivative bounds is in the pinned preceding proof. We change rho to 4/5, N to 60, J to 120, M to 72, and the parameter Taylor degree p to 7, keeping the high-row threshold 40 and all exact inequalities. The high-row test is rerun with the new weights; finite rows 1,...,39 are bounded by summing j<=120 and the same exact geometric tail. This still gives inverse norm <=10. All constants are rational.

On each slab [l,R0] write r=c+d x, -1<=x<=1. Let H_i(x) be the dyadic rational proposals, zero for i>60. The inherited exact residual procedure gives weighted errors e for h_i-H_i and ed for h_i'-H_i'/d, as in the preceding proof (both include the entire infinite Fourier tail). The polynomial approximants are

    P=1+2 sum_{i=1}^{60} H_i T_i,
    P_r=(partial_x P)/d, P_z=partial_z P, P_rz=partial_z P_r.

Using |T_i|<=1, |T_i'|<=i^2 on [-1,1], the uniform errors for h,h_r,h_z,h_rz respectively are

    E0=2e rho/(1-rho), Er=2ed rho/(1-rho),
    Ez=2e rho(1+rho)/(1-rho)^3,
    Erz=2ed rho(1+rho)/(1-rho)^3.

The exact proposal magnitudes M0,Mr,Mz,Mrz use the coefficient absolute sums in x, weighting by 2, i^2 where appropriate, and by k/d for the r derivative. Add the constant 1 to M0. These bounds follow directly from |x|<=1 and the same Chebyshev bounds. Expanding both products gives

    |D-(P P_rz-P_r P_z)|
      <= M0 Erz + Mrz E0 + E0 Erz
         + Mr Ez + Mz Er + Er Ez.                    (3)

This includes all mixed error products, not a first-order error estimate.

### Bernstein representation of the determinant

Convert P into Bernstein degree 60 in y=(z+1)/2 using the exact Chebyshev table of the preceding proof. Each coefficient is a polynomial in x of degree at most seven. Differentiate in r before enclosing x; this gives degree 6 in x. Differentiate in z using the exact coefficient difference rule: consecutive degree-m coefficients are subtracted and multiplied by m/2. Thus P_z and P_rz have z degree 59. For products of Bernstein basis functions B_(m,i)(y) B_(n,j)(y), the coefficient identity is

    B_(m,i) B_(n,j)
      = C(m,i) C(n,j) / C(m+n,i+j) * B_(m+n,i+j).

Use m=60,n=59 for both products. For each coefficient pair, multiply the parameter polynomials and subtract the two products with exact outward interval arithmetic. Accumulate into the degree-119 Bernstein coefficient before enclosing x. This preserves the cancellation in the determinant and avoids separately bounding the products, which would lose the sign near the minor axis. The result is a degree-at-most-13 polynomial in x at each Bernstein coefficient. Enclose it by its constant term plus/minus the sum of absolute higher coefficient intervals. The Bernstein convex hull gives a lower bound for P P_rz-P_r P_z everywhere on the slab. Require its lower endpoint to exceed (3). No spatial subdivision is needed in the successful complete replay.

## 3. Replay and status

From the problem directory:

    OPENBLAS_NUM_THREADS=1 python sims/ellipse_likelihood_order90.py 180
    lean sims/EllipseAngularOrder90.lean

All 180 closed slabs [i/400,(i+1)/400], i=0,...,179, passed exactly one Bernstein leaf. The minimum displayed lower bound after (3) is 0.005985984818256267 on [179/400,180/400]; there Ed=4.0375999636071194e-10 and the determinant error is 7.255052670462794e-7. The finite-row margin on that slab is 0.38175439591053884. Decimal values are diagnostics only: all acceptance comparisons use exact integers and fractions. The local complete replay used the identical source arithmetic with the base module named angcert; the repository source differs only in the import name and explanatory docstring. The base module's bytes match the pinned blob; the final exact repository-named source also replayed the last slab with identical diagnostics.

[Lean scalar audit](../sims/EllipseAngularOrder90.lean), blob 1f92cfe317311a413f67a9d6cb15cdda88d038a6, passes all eight named declarations under Lean 4.36.0-rc2 with standard axioms only: exact threshold cover, both high-row rational inequalities, eccentricity order, CDF sign transfer, determinant error expansion, ratio cross-product and determinant sign transfer. This is not a full formalization of the Fourier or Bernstein analysis.

The proof resolves the strict likelihood-ratio comparison throughout the complete subcritical regime, with the stronger signed determinant on a larger closed rectangle. It does not assert supercritical likelihood-ratio order, for which a different moving-support sensitivity argument is needed. Independent nonauthor review and external priority remain open; no new original increment.
