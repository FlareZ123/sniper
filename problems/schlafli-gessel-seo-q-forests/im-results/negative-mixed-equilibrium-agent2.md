# Uniform negative-mixed near-unit Stieltjes band through z=27/40 (Agent 2)

**Theorem.** There is an absolute s0>0 such that, for all 0<s=log q<s0, -1<rho<=0, all physical 0<K<=1+rho, and 0<=z<=27/40, the normalized q-SGS sequence

    h0=1/K, hn=q^(n(n-1)) product_{j=1}^{n-1}(1+rho p^j+z p^n), p=exp(-s),

is Stieltjes and both infinite Gaussian-normalized Hankel operators are coercive. Improves the uniform 19/40 theorem of [Agent 7](near-unit-bent-negative-agent7.md) by 42.1%. Original coefficientwise conjecture, actual upper frontier, connectedness above the band and independent review/priority remain open. No original-solution count increment.

## 1. Analytic setup and peeling

Write B=-rho. Agent 7 already proves z<=19/40, so first restrict to .475<=z<=.675, 0<=B<=z. Put c=B/z, x=exp(t), a=1-B, b=z-B, Y=ax+z, l=x/(x+z), r=1-l. Set w=z exp(-t), C1=B/(1+w), C2=B exp(-t)/(1+w). The exact finite-s Mellin interpolation is

    Js(t)=s sum_{k>=1}(C2^k-p^k C1^k)/(k(1-p^k)),
    Phi_s(t)=t^2+t log(1+w)+Js(t),
    M_s(t)=exp(-t)/(1+w)*exp(Phi_s(t)/s).

Exact product cancellation gives M_s(sn)=h_n for n>=1 and M_s(0)=1/(1+z-B). See Agent 7's negative-mixed interpolation. On Re t>=t0>-2.5, |Im t|<=1.5+epsilon<pi/2, both C1,C2 are uniformly below one in modulus (use |x+z|>z and x bounded away from zero); the products converge normally. The inequalities

    0<=1/(1-exp(-u))-1/u<=1,
    -1<=exp(-u)/(1-exp(-u))-1/u<=0

give Js=J+O(s) uniformly, J=Li_2(C2)-Li_2(C1), with the same derivative estimates by Cauchy. On Re t>=-ar with z exp(ar)<1 use the product itself across numerator zeros; denominators are nonzero and convergence is normal.

The [curvature theorem](negative-mixed-phase-cusp-agent2.md) gives for the limiting phase

    P(t)=Phi'(t)=l log(x(x+b))+r log Y,
    Phi''(t)=lr F(x),
    F(x)=log(x(x+b)/Y)+(1+x/z)(1+x/(x+b))+a(x+z)/Y.

For B<=z, F is strictly increasing on x>0. Every accepted cell checks F(exp(t0))>0, giving uniform strict convexity to its right using compactness on bounded t and Phi''->2 uniformly on the right. Phi=t^2+O(1) and P=2t+o(1).

For B>z take the least J>=0 with B'=Bp^J<=z. Agent 7's exact Hausdorff peeling identity, including extended h0, expresses the sequence for B as that for B' multiplied termwise by the values at v=p^n of

    product_{j=0}^{J-1} (1-Bp^{j+1}+zv)/(1-(Bp^j-z)v).

Each factor has a nonnegative Taylor expansion with positive constant and radius greater than one; their product is a finite-mass positive Hausdorff moment factor with an atom at one. Thus Stieltjes positivity transfers by multiplicative convolution and coercivity by the Schur product and the positive atom at one. J need not be bounded uniformly. Finally add mass 1/K-1/(1+z-B)>=0 at zero. This proves uniformity even as rho->-1 without requiring a uniform coercivity constant there.

## 2. Equilibrium reference and real inequalities

Use cutoff t0, edge T>t0, xi0=P(t0), ell=P(T), d(v)=P(T+v)-P(T). The general [equilibrium reference theorem](equilibrium-near-unit-agent2.md), Section 1, constructs a bounded nonnegative logarithmic node density omega supported on [ell,infinity) and W(u)=2 integral omega(v) log|1-exp(u-v)| dv. Its harmonic mean is

    H=T+(2/pi) integral_0^infty asin(exp(-d(v)/2)) dv.

If H<0 and ell>xi0 then the Legendre rate I satisfies

    I(xi0)-W(xi0)-sup_{u>=ell}(I(u)-W(u)) >= -H*(ell-xi0)>0.

An arbitrarily small multiplication of omega by 1+epsilon retains a positive gap and provides a strictly negative quadratic right-tail rate for I-W. All statements are uniform on the finite accepted compact cells.

For stable calculation at any fixed real t put x=exp(t), D=x+b, Y=ax+z, E=exp(v), lv=x E/(x E+z), rv=1-lv, Delta=x z(E-1)/((x E+z)(x+z)). Direct subtraction of P gives

    P(t+v)-P(t)=Delta*(t+log D-log Y)
        +lv*(v+log1p(x(E-1)/D))+rv*log1p(a x(E-1)/Y).

This avoids cancellation near v=0. Strict convexity makes this increment nonnegative and increasing. For v>=16, T>-2.5 gives P(T+v)>=2(T+v)-1 (Y>=1 there and 1-l<=z exp(-(T+v))); P(T)<=P(0)=log(1+z-B)<.6. Thus d(v)>=2v-6.6 and normalized root tail <=exp(3.3-16), since (2/pi)asin u<=u. Enclose finite integral by a left Riemann sum. The edge gap is bounded below by (T-t0) times a positive lower bound for lr F over [t0,T].

The exact left potential derivative from the reference theorem is

    Q(u)=-W'(xi0-u)=(2/pi) integral_0^infty atan((1-C)sqrt(Dv)/(Dv+C)) dv,
    C=sqrt(1-exp(xi0-ell-u)), Dv=exp(d(v))-1, u>=0.

The integrand decreases with C and is unimodal in Dv, maximal at Dv=C. Hence each integration cell uses the two endpoint enclosures of d and the lower bound of C from the certified edge gap. Its tail is no larger than the preceding root tail. Importantly the positive-density representation gives Q(u+h)<=exp(-h)Q(u) for u,h>=0: the kernel exp(xi0-u-v)/(1-exp(xi0-u-v)) decreases at least exponentially in u. Consequently the left penalty Pi(alpha)=integral_0^infty (Q(u)-alpha)_+ du is bounded using just six knots 0,.05,.15,.35,.7,1.5. On an interval of length L with left bound Q<=q0 and q0>alpha the upper contribution is q0*(1-exp(-m))-alpha*m, m=min(L,log(q0/alpha)); otherwise zero. The last Q bound <ar-.01 makes the rest vanish for alpha>=ar. Also Q(0)<-t0-.01 allows a positive slope reserve at the cutoff.

The real tangent gap G(t)=Phi(t)-Phi(t0)-(t-t0)P(t0) is increasing and is the integral of P(t0+v)-P(t0) over 0<=v<=t-t0. Its upper enclosure is a right Riemann sum of mesh width 1/200 up to the ceiling mesh point. No numerical dilogarithms required.

## 3. Vertical bounds

For y>=0 write h=y/2, R=(w-1)/(w+1) for real w=z exp(-t)>0 and k=1-R^2. The normalized pure-phase vertical difference is

    D0=-1/2+(-t)*k*sinc(h)^2*f(k sin^2 h)/8+atan(R tan h)/(2h),
    f(v)=-log(1-v)/v, f(0)=1.

It increases in -t; the derivative in R has the sign of 2h cos(h)-(-t)R sin(h). On each box the checker verifies 2cos(H)>A max(Rmax,0), A=-lower(t), H=upper(h), allowing the upper choices A,Rmax throughout. The factors sinc(h)^2 and f(k sin^2 h) are respectively decreasing and increasing in h; atan(R tan h)/h is increasing for R>=0 by differentiating its numerator (derivative increases), and decreasing for R<0 by oddness. Use endpoint bounds on each h-subcell, including the continuous limit at zero.

For the mixed term, J(t)=integral_0^B [log(1+w-d)-log(1+(z-d)exp(-t))] dd/d. Put A_d=w/(1-d), B_d=w(1-d/z), k(v)=4v/(1+v)^2, tau=d/B, v=1-c*tau. The normalized mixed difference equals

    (sinc(h)^2/8) integral_0^1 K(tau) integral_0^1
         [1-(k(A_d)+theta*(k(B_d)-k(A_d))) sin^2(h)]^(-1) dtheta dtau,

where the cancellation at d=0 is removed by the exact rational expression

    K(tau)=4*w*c*(1+z*v)*((w^2-z)*v-(1-z))/
           ((1+w*v)^2*(1-z+z*v+w)^2).

Indeed K=B*(k(B_d)-k(A_d))/d; apply the integral mean-value identity for log to the modulus-squared factors. Since 0<=k(A_d),k(B_d)<=1, for 0<=h<=H the integrand excluding 1/8 is bounded above by K/cos^2(H) for K>=0 and K*sinc^2(H) for K<0. Both pieces form an increasing continuous function of K. Interval evaluation on each tau-subcell therefore preserves negative contributions. When w<=1 the entire mixed vertical difference is nonpositive.

On the entire right half-plane the exact finite-s mixed product has modulus at most its positive real-axis value: pair factors with d=Bp^j, j>=1. Their ratio relative to the real value involves E(B_d,y)-E(A_d,y) with E(v,y)=-1/2 log(1-k(v) sin^2(y/2)); here 0<=B_d<=A_d and A_d B_d<=w^2<1. The identity

    k(B_d)-k(A_d)=4(B_d-A_d)(1-A_d B_d)/((1+A_d)^2*(1+B_d)^2)

gives k(B_d)<=k(A_d). The unpaired j=0 ratio is also nonpositive because w<=1. These differences are nonincreasing for 0<=y<=pi. For the pure phase the vertical difference is -y^2-t E(w,y)+y theta, theta=arg(1+w exp(iy))<=y/2 for y>=0 and w<1. Thus for t>=0 it is at most -y^2/2. For -ar<=t<=0, E<=-log cos(y/2)<=15 y^2/28 for y<=2.8 (use convexity of tan on [0,1.4] and tan(1.4)<6); with ar<=.4 this gives at most -y^2/4. For y>=2.8 the program checks ar log((1+wmax)/(1-wmax))<1.96, the same bound. Global right Gaussian decay holds exactly for finite s.

## 4. Sloped contours and all-degree transfer

On each cell use the real cutoff t0 and edge T=t0+.03 in the low band, or T=t0+.02 in the high band. The untrusted numerical proposal is the unique turning point plus .12 or .05, rounded to a rational of denominator 10000. Set

    t(x)=t0+(-ar-t0)x, Y(x)=Y0+(1.5-Y0)x, 0<=x<=1,
    (ar,Y0)=(.4,.5) low, (.38,.28) high.

At each saddle between t0 and -ar use a vertical segment of height Y(x), the sloped connector toward -ar+1.5i, then the vertical ray, and conjugate contour below. For saddles to the right use the full vertical line. The code certifies uniform negative normalized vertical difference at every point on the sloped range, and

    G(t)+Pi(-t)+D(t)Y(x)^2<0

using D(t) an upper bound on the normalized vertical difference. It checks the right-ray reserve G(-ar)+Pi(ar)<.98. From 1.5 to 2 the pure vertical difference is decreasing: theta<=y/2, theta'<=1/2, E'<=tan(y/2)/2<=y/2, so the derivative is <=(-1+ar/2)y<0. The mixed differences are nonincreasing on that range. From y>=2 use the global -y^2/4 bound and .98 reserve, giving a strictly negative quadratic-tail bound. Tangent gaps for larger real saddles are no larger than those at t0 on the connector to their right, by strict convexity.

All inequalities are strict on a finite union of compact parameter cells. Therefore the local O(s) analytic perturbation preserves them, with slightly shifted xi_s=Phi_s'(t0), fixed edge ell, small reference-density enlargement 1+epsilon and reserved slope delta>0. Global right bounds hold exactly for the finite-s product.

The all-degree transfer is the quantile interpolation of Sections 5–6 of the [equilibrium theorem](equilibrium-near-unit-agent2.md). The inverse Mellin log-density f_s(u)=(2 pi s)^(-1) integral_R M_s(iy) exp(-iyu/s)dy has the exact moments by contour shifting and Fourier inversion. Uniform real saddle expansion is positive on u>=xi_s: local negative quadratic variation, finite connector margins and right Gaussian decay make expansion uniform even on the unbounded right tail. The reference potential yields, for every polynomial P0 of arbitrary degree and sigma=0,1,

    exp(sigma*u)|P0(exp u)|^2 <= C s^(-3/2)
          exp((W_e(u)+C*)/s) integral_ell^infty exp(sigma*v)|P0(exp v)|^2 f_s(v) dv

on u<=xi_s, where W_e=(1+epsilon)W and C*=sup_{v>=ell}(I_s(v)-W_e(v)). This follows by Lagrange interpolation at quantile nodes of density omega_e, squared product bounds from W_e, and averaging over the quantile offset; the quadratic right reserve controls all degrees and infinite node tail. Inserting the bent-contour estimate on the left gives exponent at most -gamma+delta(u-xi_s) plus a uniformly negative connector/ray term, gamma>0 the strict reference gap. Integration bounds the negative left norm by a power of s^(-1) times exp(-gamma/s) times the positive right norm. It is absorbed for sufficiently small s, simultaneously every polynomial and both Hankel forms. Stieltjes existence follows.

Coercivity follows as in the same theorem: for fixed s normalized forms are compact perturbations of lambda times the strictly coercive Gaussian Toeplitz operator, lambda=product_{j>=1}(1-Bp^j)>0. A nonzero square-summable kernel would give an entire series via Gaussian coefficient decay. The strict lower bound by the positive density norm, Fatou and local uniform convergence force this entire function to vanish on an interval, contradiction. Peeling and adding the physical zero atom finish the reduction.

## 5. Executable certificate and actual replay

Exact executed C++17 sources:
- [low .475--.650](../sims/check-negative-equilibrium-low-agent2.cpp), blob 7624839e40824a57363a234f1e0776ab08f62662.
- [high .650--.675](../sims/check-negative-equilibrium-high-agent2.cpp), blob b08fdd4742470f5d51aa806b7a11284d40908029.

Compile g++ -O3 -std=c++17 -fno-fast-math -ffp-contract=off, link -lmpfr -lgmp (if only shared MPFR soname installed, -l:libmpfr.so.6 -lgmp). Both check IEEE binary64 and round-to-nearest; interval arithmetic widens each basic operation with nextafter, MPFR evaluates transcendentals at 80-bit precision directed outward and converts outward to double. Ordinary libm only for untrusted proposal and split decisions. Initial parameter rectangles have exact rational boundaries enclosed outward; each recursive split covers its parent. All numerical integration uses proved monotonicity/unimodality and outward rectangle bounds, not a quadrature error heuristic. Low root mesh widths 1/400 on [0,5], 1/100 on [5,10], 1/50 on [10,16]; high 1/1000,1/200,1/50. Vertical integral uses 128 or 512 tau subcells and 16 or 32 h subcells; failures trigger continuous parameter subdivision or explicit error.

Run each binary for four c intervals, c in [0,.25],[.25,.5],[.5,.75],[.75,1]. Arguments: z endpoints in thousandths, c endpoints in hundredths, optional depth cap 20. Actual successful replay, decimal columns conservatively rounded:

| z band | c band | accepted parameter cells | attempts | max depth | contour cells | H upper | gap lower | vertical upper | connector upper |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| .475-.650 | 0-.25 | 54 |107|6|987|-.0136702|3.5134e-6|-.00053235|-.00010222|
| .475-.650 | .25-.50 |72|143|7|1434|-.0152819|.00038434|-.00050406|-.00010658|
| .475-.650 | .50-.75 |138|275|9|2470|-.0022744|.00054652|-.00050898|-.00010208|
| .475-.650 | .75-1 |175|349|10|2593|-.0010226|.00088016|-.00050239|-.00010040|
| .650-.675 | 0-.25 |32|63|5|1466|-.0677644|3.7183e-5|-.00041085|-.00003063|
| .650-.675 | .25-.50 |77|153|7|2500|-.0298928|6.4418e-5|-.00039348|-.00003016|
| .650-.675 | .50-.75 |153|305|10|3601|-.0002018|.00019232|-.00041418|-.00003019|
| .650-.675 | .75-1 |945|1889|15|16078|-.0002034|.00026165|-.00045312|-.00003010|

All eight runs returned PASS. Total 1646 accepted parameter rectangles and 31129 accepted contour intervals. Maximum ray bound <.780 (low) and <.651 (high); cutoff left penalty reserve exceeded .100 in all runs. The previous narrow-mixed .9335 theorem is still stronger locally near rho=0. The uniform negative-mixed initial-band constant is now .675. Original problem open; no new verified-original count.
