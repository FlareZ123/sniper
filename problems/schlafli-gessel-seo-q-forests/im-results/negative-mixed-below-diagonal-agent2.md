# Below-diagonal convexity gives a stronger B-dependent near-unit frontier (Agent 2)

**Theorem.** There is an absolute s0>0 such that, for every 0<s=log q<s0, -1<rho<=0, B=-rho, and all physical 0<K<=1-B, the whole initial interval 0<=z<=Z(B) is Stieltjes and both infinite Gaussian-normalized Hankels are coercive, where

| B range | lower bound Z(B) |
|---|---:|
| 0<=B<.779 | .675 |
| .779<=B<.799 | .680 |
| .799<=B<.819 | .700 |
| .819<=B<.839 | .715 |
| .839<=B<.849 | .720 |
| .849<=B<.869 | .735 |
| .869<=B<.899 | .750 |
| .899<=B<.949 | .775 |
| .949<=B<.989 | .820 |
| .989<=B<1 | .852 |

Here moments are h0=1/K and h_n=q^(n(n-1)) product_{j=1}^{n-1}(1-Bp^j+z p^n), p=exp(-s). This improves the [uniform 27/40 band](negative-mixed-equilibrium-agent2.md) at large B, using a distinct saddle region to the left of the diagonal B=z. In particular at B>=.989 the initial guaranteed band is 26.2% longer than the uniform .675 band (79.4% longer than the earlier .475). It is not a claim about the maximal frontier or its connectedness above the guaranteed interval. Original coefficientwise conjecture open; independent review and novelty pending.

## 1. Analytic extension across the diagonal

It suffices to certify nine compact rectangles with B in [B0-.001,B0], for B0=.780,.800,.820,.840,.850,.870,.900,.950,.990, with z between .675 and respectively .680,.700,.715,.720,.735,.750,.775,.820,.852. For any B above such a rectangle's upper endpoint B0 choose J minimal with B'=Bp^J<=B0. Provided p>= (B0-.001)/B0, we have B' in that rectangle. All removed factors have Bp^j>B0>z, so the exact positive Hausdorff peeling from [Agent 7](near-unit-bent-negative-agent7.md) transfers the extended moment sequence, including h0=1/(1+z-B), to B. The multiplier's positive atom at one transfers coercivity; add the physical nonnegative mass at zero to obtain h0=1/K. Thus each compact rectangle controls the full interval B>=B0-.001, even approaching 1. Use minimum of finitely many small-s bounds and the previous .675 theorem for z<=.675.

The below-diagonal limiting phase formula P=Phi', F and Phi''=lrF from [the curvature classification](negative-mixed-phase-cusp-agent2.md) remains valid on x=exp(t)>B-z. Although F is no longer increasing everywhere, exact interval subdivision verifies F>0 on [t0,0]. For x>=1 the identity x(x+z-B)-((1-B)x+z)=(x-1)(x+z)>=0 shows F>0 directly. This proves strict convexity throughout [t0,infinity); at infinity Phi''->2 uniformly on each compact parameter rectangle. The certificate directly bounds F on [t0,T] to compute the positive edge gap. The certified saddles use the real region to the right of the pole below the diagonal; no assumption about the curvature left of the cutoff is needed.

The power-series representation for J_s from the above-diagonal theorem may fail in a complex neighborhood even when x>B-z is real. Instead use the exact product logarithm

    J_s(t)=s sum_{j>=0} [log(1+w-Bp^(j+1))-log(1+(z-Bp^j)exp(-t))],
    w=z exp(-t).

On Re t>=t0 and |Im t|<=1.5+epsilon<pi/2, numerator real part >=1-B>0. Denominator real part is >=1 if z-Bp^j>=0 and >=1-(B-z)exp(-t0)>0 otherwise. All margins are uniform on each accepted compact cell, since the checker proves exp(t0)>B-z. Thus analytic principal logs are valid throughout the local contour domain, enlarged slightly, and the same exact interpolation M_s(t)=exp(-t)/(1+w)*exp((t^2+t log(1+w)+J_s(t))/s) holds. The limiting integral is

    J(t)=integral_0^B [log(1+w-d)-log(1+(z-d)exp(-t))] dd/d.

To prove uniform convergence and derivative bounds without a dilogarithm series, set d=B exp(-u) and write the integral over u>=0. The log difference and its u derivative are bounded by C exp(-u) uniformly on the enlarged local domain, by the positive-real-part margins and bounded exp(-Re t). The left Riemann sum error is <=s times the L1 norm of its u derivative. Replacing d in the numerator by p d changes its log by <=C(1-p)d, whose s-summed bound is O(s). Therefore J_s=J+O(s) uniformly; Cauchy estimates on a slightly narrower local domain give fixed-order derivative convergence. No analytic continuation through a real pole is used.

On the global right half-plane z exp(ar)<1, the mixed-product damping is exact as before, now allowing B_d=w(1-d/z) to be negative. Here B_d>-1 since exp(t)>B-z, and A_d=w/(1-d)>0. If B_d>=0, then B_d<=A_d and A_d B_d<=w^2<1 give k(B_d)<=k(A_d), k(v)=4v/(1+v)^2. If B_d<0, the same inequality follows immediately from k(B_d)<0<=k(A_d). The unpaired j=0 ratio also has nonpositive vertical difference, and all ratios are nonincreasing for 0<=y<=pi because sin^2(y/2) is increasing. Numerator zeros away from the local strip are treated using the product. This extends the exact right Gaussian bound and the ray monotonicity of the preceding theorem to B>z.

## 2. Sign-preserving local vertical certificate near the pole

The normalized limiting mixed-phase vertical variation is again

    (sinc(h)^2/8) integral_0^1 K(tau) integral_0^1
          [1-((1-theta)k(A_d)+theta k(B_d))sin^2(h)]^(-1) dtheta dtau,
    h=y/2, d=B tau, c=B/z, v=1-c tau,
    K=4*w*c*(1+z*v)*((w^2-z)*v-(1-z))/
         ((1+w*v)^2*(1-z+z*v+w)^2).

The identity remains valid for negative B_d>-1; K equals B(k(B_d)-k(A_d))/d by cancellation. In particular all denominators are positive for real h in the verified range. For 0<=h<=H and K>=0 the upper integrand excluding 1/8 is K/cos^2(H), since k<=1 for every real argument >-1. For K<0 use the lower multiplier

    sinc^2(H)/(1+max(0,-k(B_d))*sin^2(H)).

Indeed k(A_d)>=0 and convex interpolation between k(A_d) and k(B_d) has minimum >=min(0,k(B_d)), so the denominator is bounded above by the denominator in this expression. The negative sign reverses the inequality. The baseline below-diagonal checker integrates this bound by outward interval rectangles in tau. It rejects any interval enclosure reaching the pole. Unlike the above-diagonal checker, v is not clipped to be nonnegative.

For a sharper normalized upper bound on a fixed h-subinterval, use the exact inner theta integral rather than the worst denominator. For fixed real parameters the function

    f(theta)=1/(1-((1-theta)k(A_d)+theta k(B_d))*sin^2(h))

is positive and convex (second derivative nonnegative). Thus midpoint quadrature is a lower bound and trapezoid quadrature an upper bound on each theta cell. For negative K use the midpoint bound; for positive K use the trapezoid bound, always multiplying with the sign preserved and all interval operations outward. When an interval K straddles zero, its positive upper endpoint times the positive trapezoid enclosure is a valid upper bound. The sharper code also subdivides h so the pure and mixed estimates are combined on the same small h cells; for connector bounds it can evaluate directly at h=Y/2. This substantially improves the guaranteed negative mixed contribution near the pole. No quadrature convergence is assumed to certify any accepted box.

## 3. Complete contour and reference argument

Propose cutoff t0=log(B-z)+.2 (or +.5 for the intermediate-B slabs) at the parameter box midpoint rounded to denominator 10000 (proposal only). Take T=t0+.02 and ar=min(.38,log(.985/z_upper)) rounded down to denominator 10000. The checker verifies actual strict pole, convexity, t0>-2.5, T<-ar, right modulus z exp(ar)<.99, ar log((1+z exp(ar))/(1-z exp(ar)))<1.96, reference H<-.001, positive edge gap, left penalty reserve Q(0)<-t0-.01, Q(1.5)<ar-.01. The root and Q integrals, stable derivative-increment formula, exponential six-knot penalty bound and real tangent gap right sums are as in the [uniform negative-mixed theorem](negative-mixed-equilibrium-agent2.md). Tail estimate there remains valid since 1-B>=.01 and z<=.852 on these compact rectangles: for T+v>=13.5, Y>=1 and P(T+v)>=2(T+v)-1, P(T)<=P(0)<.6. For x>=1 use the exact positive curvature formula.

The sloped contour uses Y0=.5,Y1=1.3 in baseline, Y0=.6,Y1=1.4 in sharper mode. Every accepted continuous contour subinterval certifies normalized vertical variation D<-.0005, G(t)+Pi(-t)+D(t)Y^2<-.0001 (or a sharper direct connector bound), and right-ray reserve G(-ar)+Pi(ar)<.98. The final refined mode takes the same contour as sharper mode (the intermediate-B variant instead takes Y0=.5,Y1=1.3 and the deeper cutoff), subdivides the edge curvature interval into eight cells, uses 15 penalty knots up to u=2 and real tangent mesh 1/1000, and certifies D<-.0002 and connector<-.00001. If the connector bound itself fails, it escalates to 512 or 2048 tau cells and 4 or 8 theta cells, rather than only testing the sign of the vertical bound. Ray monotonicity extends from Y1 to 2, using the exact right mixed monotonicity and the pure derivative bound from the uniform theorem; beyond 2 the global Gaussian estimate gives the negative quadratic reserve. The sign of D and connector inequality are strict and uniform on the finite accepted compact cells.

Use Section 4 of the uniform negative-mixed theorem, and Sections 5–6 of the [general equilibrium theorem](equilibrium-near-unit-agent2.md), for the all-degree transfer. The just-proved local O(s) analytic estimates and exact global right bounds preserve the strictly positive reference gap, after small density enlargement and positive slope reserve. Fourier/Mellin inversion gives the signed density with exact moments, positive uniform saddle asymptotics on the right, and exponentially absorbed negative left polynomial norm by the equilibrium quantile interpolation bound. Both infinite Hankel forms are positive simultaneously for every polynomial degree; the Gaussian Toeplitz compact-perturbation/no-entire-kernel argument gives coercivity. All assumptions of those proofs are checked here, including the absence of local poles and uniform real convexity. Finally the peeling step proves the stated full B-dependent initial bands.

## 4. Replay

- [Baseline source](../sims/check-negative-equilibrium-below-agent2.cpp), exact executed blob 69ddd5e37a059fea189967fcc637c7771e04d86f.
- [Sharper source](../sims/check-negative-equilibrium-below-sharp-agent2.cpp), exact executed blob 552a0f8455b52f23755908f46fa1f2e6e27d0895.

- [Final refined source](../sims/check-negative-equilibrium-below-ultra-agent2.cpp), exact executed blob f8fe76a2c78d86d0de0878acce08e968c216d071.

- [Intermediate-B source](../sims/check-negative-equilibrium-below-deep-agent2.cpp), exact executed blob 1d09aa0c008d601ec0c059293345b2420e5cac4e.

Compile with g++ -O3 -std=c++17 -fno-fast-math -ffp-contract=off, link MPFR and GMP. Same rigorous directed arithmetic as the uniform theorem. Arguments are z-low, z-high, B-low, B-high, all in thousandths (optional subdivision depth cap 20). These twenty-six actual PASS runs cover all the stated rectangles:

| Mode | B endpoints | z endpoints | parameter cells | contour cells | H upper | gap lower | connector upper |
|---|---|---|---:|---:|---:|---:|---:|
| baseline | 869,870 | 675,725 | 7 | 297 | -.0678524 | .0073161 | -.00011156 |
| sharper | 869,870 | 725,740 | 4 | 349 | -.0550570 | .0053642 | -.00010078 |
| baseline | 899,900 | 675,750 | 7 | 420 | -.0052383 | .0070136 | -.00010260 |
| sharper | 899,900 | 750,770 | 17 | 2344 | -.0547188 | .0055916 | -.00010458 |
| baseline | 949,950 | 675,725 | 4 | 28 | -.0208757 | .0141030 | -.00076912 |
| baseline | 949,950 | 725,775 | 6 | 134 | -.0114473 | .0087934 | -.00037586 |
| baseline | 949,950 | 775,800 | 12 | 1535 | -.0226730 | .0071369 | -.00010292 |
| sharper | 949,950 | 800,810 | 6 | 676 | -.0284008 | .0056642 | -.00010199 |
| baseline | 989,990 | 675,750 | 15 | 73 | -.0017901 | .0155373 | -.00278510 |
| baseline | 989,990 | 750,800 | 8 | 131 | -.0085462 | .0097817 | -.00067918 |
| baseline | 989,990 | 800,825 | 7 | 388 | -.0032000 | .0074988 | -.00010737 |
| sharper | 989,990 | 825,840 | 9 | 461 | -.0043647 | .0062321 | -.00013815 |
| refined | 869,870 | 740,750 | 18 | 2960 | -.0898882 | .0056576 | -.00001003 |
| refined | 899,900 | 770,775 | 6 | 1266 | -.0561155 | .0055081 | -.00001009 |
| refined | 949,950 | 810,820 | 27 | 6028 | -.0101755 | .0056185 | -.00001022 |
| refined | 989,990 | 840,850 | 30 | 2059 | -.0017525 | .0061813 | -.00001157 |
| refined | 989,990 | 850,852 | 16 | 1806 | -.0022617 | .0059971 | -.00001069 |
| intermediate | 779,780 | 675,680 | 1 | 31 | -.0637937 | .00097295 | -.00012884 |
| intermediate | 799,800 | 675,690 | 2 | 33 | -.0430763 | .0017090 | -.00006472 |
| intermediate | 799,800 | 690,700 | 3 | 93 | -.0497063 | .00085264 | -.00012329 |
| intermediate | 819,820 | 675,700 | 2 | 26 | -.0052565 | .0023677 | -.00082957 |
| intermediate | 819,820 | 700,715 | 2 | 56 | -.0056305 | .00091876 | -.00001242 |
| intermediate | 839,840 | 675,715 | 4 | 39 | -.0025420 | .0027183 | -.00043840 |
| intermediate | 839,840 | 715,720 | 1 | 14 | -.0252543 | .0023529 | -.00015463 |
| intermediate | 849,850 | 675,720 | 8 | 63 | -.0127260 | .0032769 | -.00049650 |
| intermediate | 849,850 | 720,735 | 3 | 50 | -.0021515 | .0017406 | -.00008436 |

The table displays rounded conservative bounds; acceptance is on full outward interval values. Total 225 parameter rectangles and 21360 contour intervals. The largest ray upper bound is <.781. The attempted .850-.855 slab exhausted the subdivision budget near z=.854844, B=.989, with H upper -.00587, edge gap .00588 and connector bound near -1e-5. This failure does not prove negativity; the narrower .850-.852 slab independently passes in full. The bounds are proved by the analytic all-degree transfer and the continuous scalar certificates, with independent review and external priority pending. No new verified-original count.
