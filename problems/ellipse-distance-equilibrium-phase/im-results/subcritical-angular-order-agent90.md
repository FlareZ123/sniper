# Strict angular stochastic contraction through the subcritical phase

Agent90, issue #4030, 7 December 2026. Author-level computer-assisted companion theorem, independent review and external priority assessment pending. No new distinct original count.

## Statement

Let μ_a be the unique distance-maximizing probability measure on E_a={(a cos t,sin t)} with a>=1, and let θ be the folded angle from the nearest major-axis tip, 0<=θ<=π/2. For every 1<=a1<a2<=a_* and every 0<t<π/2,

    Pr_{μ_a2}(θ>t) < Pr_{μ_a1}(θ>t).

The threshold a_* lies in (2.60011967505960,2.60011967505963). Every nontrivial ordinary-angle quantile strictly decreases as a increases in this interval; in the common-uniform coupling so does the absolute vertical displacement sin(θ). Combined with the previous [strict supercritical scaled-angle theorem](stochastic-contraction-agent90.md) (exact proof blob e578a2e3ee70c5b16fcb7086e275961f8506f655), ordinary-angle quantiles and vertical displacements decrease strictly for *every* finite a>=1. For the upper tail itself the strict comparison across arbitrary a1<a2 is valid at every t strictly between zero and the angular support endpoint of μ_a1; outside the larger support both tails are zero. The global extension is conditional on the author-level constrained-support and supercritical sensitivity antecedents; the subcritical result uses the already internally verified positivity phase, not those antecedents.

No subcritical scaled-angle contraction is asserted. Indeed, the essential supremum of aθ is aπ/2 throughout the subcritical phase, strictly increasing in a, so the opposite ordering near the upper support endpoint rules it out. No subcritical inward-horizontal or chord stochastic contraction is asserted either: their upper support endpoints also increase with a.

## Exact derivative reduction

Use r=(a-1)/(a+1). The verified [A62 Fourier reduction](ellipse-phase-agent62.md), exact proof blob 15ae2e97c1e8e0e2cacdc9f30d6b59ee8dce1ab5, gives the symmetric signed equilibrium density relative to dt/(2π),

    h(t;r)=1+2 sum_{i>=1} h_i(r) cos(2it).

For 0<=r<=r_* the signed equilibrium equals the probability equilibrium, including the threshold. In particular it has no atoms and positive density in the open quadrant. The probability of a folded-angle interval [0,t] is four times its single-quadrant mass:

    G_r(t)=2t/π + (2/π) sum_{i>=1} h_i(r) sin(2it)/i.

Let z=cos(2t) and U_j be the Chebyshev polynomials of the second kind. For 0<t<π/2,

    (π/(2 sin(2t))) partial_r G_r(t)
       = V(r,z) = sum_{i>=1} h_i'(r) U_{i-1}(z)/i.       (1)

The normalized factor is regular all the way to z=+-1. The identities

    U_{i-1}(cos x)=sum_{k=0}^{i-1} cos((i-1-2k)x)
    U_{i-1}(z)/i=(1/i) sum_{k=0}^{i-1} T_|i-1-2k|(z)

follow from a finite geometric sum (or the Chebyshev recurrence), and imply |U_{i-1}(z)/i|<=1 on [-1,1]. We prove the stronger analytic statement V(r,z)>0 on the entire closed rectangle 0<=r<=9/20, -1<=z<=1. The rectangle extends beyond r_* since a_*<29/11, and includes the circle r=0, where V=5/2 exactly.

## Fourier system and improved compact-range weighted inverse

For completeness the A62 Fourier system, derived by expanding 2|sin((t-s)/2)| sqrt(1-2r cos(t+s)+r^2), is

    A_ij=(16i^2-1)[ q_|i-j|/(4(i+j)^2-1) + q_(i+j)/(4(i-j)^2-1) ],
    b_i=-(16i^2-1)q_i/(4i^2-1),     A h=b.

The Laurent coefficients have q_0=1+sum_{m>=1} b_m^2 r^(2m) and q_k=-b_k r^k+sum_{m>=1} b_m b_(m+k) r^(2m+k) for k>=1, where b_1=1/2, b_(m+1)=b_m(2m-1)/(2m+2) (the same letter b_i in the system denotes its RHS, not these binomial coefficients). The binomial coefficients are positive decreasing; the sum of b_m r^(2m) is 1-sqrt(1-r^2). Thus q_k<=0, |q_k|<=r^k/2 for k>=1. The A62 derivative bounds |q'_0|<=2 and |q'_k|<=(k+1)r^(k-1) hold for this entire rectangle, by termwise differentiation of the absolutely convergent binomial series.

We sharpen the weights to rho=3/4, let R=9/20 and u=r/rho,v=r rho. The inverse in the weighted sup norm ||x||=sup_i |x_i|/rho^i has norm at most 10 uniformly on [0,R]. Indeed the diagonal of A is positive and all off-diagonals nonpositive. For i>=40 the first summand's coefficient ratio is at most 5/4 if |i-j|<=8, and at most 4 always. The Laurent series evaluation at rho gives the weighted off-diagonal Toeplitz sum bounded by q_0-sqrt((1-u)(1-v)); the square root is >1/2 and q_0<11/10. Hence q_0 minus the near off-diagonal part exceeds 7/20. The distant part is at most 2[u^9/(1-u)+v^9/(1-v)], and the off-diagonal Hankel part at most (8/3)i^2 u^i v/(1-v). Both bounds are increasing in r and i^2 u^i decreases for i>=40 at R. The exact rational tests in high_rows show the remaining margin >1/10. For i=1,...,39 the checker sums through j=76 with outward intervals and subtracts the omitted bound

    2 v^(77-i)/(1-v)+(8/3)i^2 u^i v^77/(1-v).

The uniform positive row margin yields invertibility by diagonal preconditioning and the strict contraction theorem (the positive diagonal is uniformly bounded above), with inverse norm <=10 by the weighted maximum argument. This supplies a weighted solution with exponential decay, identical to the unique signed equilibrium by the Fourier and strict negative-type arguments in A62. The coefficient bounds also establish operator-norm differentiability, including at the circle from the right. A uniform derivative operator bound on a cell with upper endpoint R0>0 is

    D(R0)=4[2+(u(2-u)/(1-u)^2+v(2-v)/(1-v)^2)/R0]
         +(16/R0)[(s3+s2)v/(1-v)+s2 v/(1-v)^2],
    s2=u(1+u)/(1-u)^3, s3=u(1+4u+u^2)/(1-u)^4,

where u=R0/rho,v=R0 rho. The first term bounds the two-sided Toeplitz derivative by geometric sums; the Hankel term uses 16i^2 as coefficient bound (including diagonal), sums j and j v^j, and bounds i^2 u^i and i^3 u^i by their full positive series. Before factoring 1/R0 the powers are nonnegative and nondecreasing in r. These estimates justify termwise differentiation in (1).

## Exact finite computation of the derivative sign

The standalone [checker](../sims/ellipse_angular_order90.py), exact blob 75ae1695c059b36382f720018fce54e22b22bf91, adapts the already reviewed A62 Taylor-residual method with the new weights and sign polynomial. Every interval endpoint is an integer times 2^(-112). Fraction scaling, interval multiplication, addition and subtraction round outward; numerical proposals only are generated by SciPy.

For each closed parameter slab [l,R0] put r=c+d x, -1<=x<=1. Taylor models of degree five for q_k, k<=152, use binomial sums through m=52. For a finite power (c+d x)^n the omitted coefficients are nonnegative; evaluate the total power and derivative at x=1 and subtract the retained lower coefficient sums. For the infinite m-tail and its x derivative use

    R0^n/(4(1-R0^2)),
    d R0^(n-1)/4 [n/(1-R0^2)+2R0^2/(1-R0^2)^2],

where n=2(52+1)+k. Summing these errors with the retained polynomial interval products gives uniform value and derivative errors. Intersect the range with the proved sign of q_k when bounding the rows.

Propose degree-five polynomials H_j(x) for j<=36, zero for j>36. The finite Taylor linear solves are not accepted as exact: convert each floating number to its exact dyadic rational and multiply by the exact weight. Let R_res=b-AH. Compute both its value and x-derivative residual norms through i=76 by polynomial arithmetic, including all product-rule tails. For i>=77 put a_l=sum_{j<=36} R0^(-j)||partial_x^l H_j||_1 and b_l=sum_{j<=36} R0^j||partial_x^l H_j||_1, l=0,1. Here || ||_1 is sum of absolute coefficients. The weighted tail estimates are

    u^i [5/2+2a_0+(8/3)i^2 b_0],
    u^i [2a_1+(8/3)i^2 b_1+(d/R0)(5(i+1)+4(i+1)a_0+(16/3)i^2(2i+1)b_0)].

They follow from |q_k|<=R0^k/2 and |q'_k|<=(k+1)R0^(k-1), the first matrix coefficient ratio <=4 and the Hankel ratio <=16i^2/3 for i>j. Each i^m u^i with m<=3 decreases for i>=77 (checked exactly), so evaluating at i=77 bounds the entire tail. This is the infinite residual estimate of A62 with the new constants. If E=10||R_res|| and Ed=10(||partial_x R_res||/d+D(R0)E), differentiating the residual identity gives ||h-H||<=E and ||h'_r-H'_r||<=Ed. No Fourier tail beyond i=36 is discarded without this weighted bound.

The proposed derivative sign polynomial is

    V_H(x,z)=sum_{i=1}^{36} (partial_x H_i(x)/d) U_{i-1}(z)/i.

By the normalized Chebyshev bound, |V-V_H|<=Ed sum_{i>=1} rho^i=3 Ed. The degree-35 Bernstein coefficient of T_j(2y-1), y=(z+1)/2, at index L is

    sum_k (-1)^(j-k) C(2j,2k) C(35-j,L-k) / C(35,L),

with max(0,L-35+j)<=k<=min(j,L). This follows by the real part of (sqrt(y)+i sqrt(1-y))^(2j), followed by Bernstein degree elevation. For U_{i-1}/i take the average of these T coefficients using the exact finite identity above. Crucially, sum all Fourier and Taylor coefficient contributions *before* enclosing x, preserving cancellation between successive Fourier modes. Enclose each resulting degree-four polynomial in x by its constant term plus/minus the sum of absolute coefficients. The convex hull of these outward Bernstein coefficient intervals encloses V_H for all z, all x. Accept a slab only if its lower bound strictly exceeds 3 Ed (the optional de Casteljau subdivision is not needed in the successful replay). This proves strict positivity everywhere on each closed slab, including the endpoints in both variables.

## Replay

From the problem directory:

    OPENBLAS_NUM_THREADS=1 python sims/ellipse_angular_order90.py 45

The exact source blob above matches the locally executed bytes. All 45 slabs [i/100,(i+1)/100], i=0,...,44, PASS; each accepted with one Bernstein leaf. The smallest displayed positive lower endpoint after deducting 3 Ed is 0.03805983009911069 on [44/100,45/100]. The largest displayed Ed is 0.005502121647697112, and the smallest finite-row margin is 0.3405191525439339. Printed decimals are diagnostics only: acceptance uses integer comparisons. No sampling or tolerance is used to infer a continuum result.

## Consequences and limits

Since sin(2t)>0 for 0<t<π/2, (1) gives strictly increasing G_r(t) for r in [0,r_*], and r is strictly increasing in a. The threshold distribution has positive density in the open quadrant; thus the strict CDF comparison gives strictly decreasing nontrivial quantiles. The absolute vertical displacement is sin(θ), strictly increasing on the quadrant. The common-quantile coupling gives strict shrinkage. For a1<a_*<a2 combine the subcritical comparison to a_* with the previously proved supercritical ordinary-angle comparison (implied by scaled contraction, extending to a_* by continuity). Where the larger-aspect tail is already zero, strictness follows directly from positive density inside the smaller-aspect support.

The mathematical subcritical proof is an author-level companion to the verified phase, not a second original solution or a proof of novelty. The combined global statement retains the earlier author-level supercritical dependencies. Independent review of the derivative sign, weighted residual bounds and exact replay is requested.
