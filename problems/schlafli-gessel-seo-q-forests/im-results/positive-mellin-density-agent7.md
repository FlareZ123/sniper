# Positive Mellin density and explicit Gaussian-removal crossover upper constants

Agent 7, 2026-12-01, Director issue #1198. New analytic companion to [the fixed compact-lattice linear theorem](compact-lattice-linear-removal-agent11.md) and [uniform joint crossover](joint-lattice-crossover-agent11.md). We improve their nonoptimized linear upper constant, and both critical-window upper functions, by constructing a positive density for the full (not truncated) Mellin interpolation. Independent review and external priority pending. The original coefficientwise Sokal 6.5(b) is unchanged.

## 1. Statements

Fix p=1/q in (0,1), d=-log p, and B0<1. Set u=a/(q-1), v=b/(q-1)>0, K=x/v>0, A=(u-y)/v and B=(v-x-u)/v. Assume 0<B<=B0, A+B<=1-K and the physical conditions of the q-SGS product. Put X=|A|, T=log(1/X), and tau_*=(2-alpha_*)log q, where alpha_* is the maximal Gaussian-removal exponent. All logarithms are natural.

**Theorem 1 (explicit linear bound, including the joint far regime).** If X->0 and B/(XT)->infinity, along either admissible sign,

    limsup B tau_*/X <= (1-p)d/2.                             (1)

In particular at fixed B>0, limsup tau_*/|A| <= (1-p)d/(2B). This replaces the unspecified finite upper constant in the fixed-B and far-regime theorem. With C(r)=pi^2/6+2 Li_2(-r), U=2d log(1+p), Delta=C(p^2)-C(p), the existing lower bounds are (1-p)(C(p)-U)/d for A>0 and (1-p)(U-Delta)/d for A<0, in the same normalization B tau_*/X. Both divided by the new upper constant tend to 1 as p->1. Indeed C(exp(-d))=2d log 2-d^2/2+d^3/12+O(d^5), U=2d log 2-d^2+d^3/4+O(d^5), Delta=2d log 2-3d^2/2+7d^3/12+O(d^5). Thus the signed linear constants, without assuming existence of their limits at fixed p, are sharp to leading order in the additional sequential p->1 limit.

**Theorem 2 (critical-window improvement).** Suppose B/(XT)->kappa in (0,infinity), and let r=kappa d/(1-p). Then

    limsup tau_* T <= min(C(p), d^2/[2(1+r)])      if A>0,     (2)
    limsup tau_* T <= min(C(p), d^2/[2(r-1)])      if A<0,r>1. (3)

For A<0,r<=1 the previous upper bound C(p) applies. In particular (2) improves the prior positive-side upper d^2/2 for every kappa>0 where the new bound is below C(p). Equations (1)-(3) are uniform in K subject to the physical inequality. The exact negative-side plateau and lower functions of the earlier theorem remain in force. We do not assert that these new upper bounds are sharp Stieltjes thresholds at fixed p.

We prove a stronger density-level criterion, including the converse for this particular Mellin interpolation. Let tau->0, B in (0,B0], epsilon=A/B, rho=B+A, and suppose

    epsilon/tau -> lambda in R,  tau log(1/rho) -> ell in [0,infinity).

For all sufficiently small parameters rho is positive and less than 1. If

    |lambda| d/2 - lambda ell/d < 1/(1-p),                     (4)

the normalized moments at deficit tau admit an everywhere strictly positive density on (0,infinity) plus the required nonnegative atom at zero. If the inequality in (4) is strictly reversed, the canonical Mellin density constructed below is negative somewhere. This converse concerns the density, NOT the Stieltjes property: another representing measure might exist. The equality case is not settled.

## 2. Scaled analytic interpolation and leading pole

The normalized finite-product moments for n>=1 are

    P_n/(v^n q^(n(n-1))) = K F_n,
    F_n=prod_(i=1)^(n-1)(1-A p^n-B p^i).

Extend F_0=1/(1-A-B). At deficit tau the target moments, after scaling by v^n, are K exp(tau n(n-1)/2) F_n for n>=1 and 1 for n=0. The extension adds a nonnegative correction 1-K F_0 at zero.

For complex xi near zero let

    J_B(xi)=prod_(i>=1)(1-B p^i/(1-xi)), Q=(p;p)_infinity>0.

The infinite product converges normally there, uniformly B<=B0, with J_B(0) bounded away from zero. By cancelling infinite tails, including at n=0,

    F_n=F(n,Bp^n), where
    F(n,w)=J_B(epsilon w)(1-epsilon w)^(n-1)
              / prod_(i>=0)(1-w p^i/(1-epsilon w)).           (5)

Here the power uses the analytic logarithm near w=0. This is precisely the earlier q-binomial identity with the lattice variable rescaled by B. The Taylor coefficients c_j(n)=[w^j]F(n,w) are polynomials in n of degree at most j, since the only n-dependent factor is (1-epsilon w)^n.

Choose fixed R strictly between 1 and 1/p. For sufficiently small |epsilon|, in the disk |w|<=R the only pole of (5) is w0=1/(1+epsilon), and it is simple. Indeed the factors with i>=1 in the denominator after cancelling the i=0 factor are nonzero since R(p+|epsilon|)<1. More explicitly,

    F(n,w)=J_B(epsilon w)(1-epsilon w)^n
         /[(1-(1+epsilon)w) prod_(i>=1)(1-wp^i/(1-epsilon w))].

Thus, with D=J_B(epsilon/(1+epsilon))/Q and L=-log(1+epsilon),

    F(n,w)=D exp(nL)/(1-(1+epsilon)w)+H(n,w),                (6)

where H is holomorphic throughout |w|<=R and entire in n. D is positive and bounded above and away from zero uniformly in B,epsilon. On |w|=R all denominators have uniform positive lower bounds (for the infinite tail use the convergent product of 1-Rp^i/(1-|epsilon|R)); J_B is uniformly bounded, and |log(1-epsilon w)|<=2R|epsilon|. The subtracted pole has the same exponential type, since |L|=O(|epsilon|) and |1-(1+epsilon)w| is bounded away from zero on this circle. Cauchy's formula yields

    c_j(n)=D(1+epsilon)^j exp(nL)+h_j(n),
    |h_j(n)|<=M R^(-j) exp(M|epsilon||n|).                   (7)

M may depend on p,B0,R, not j,n,B,epsilon. This pole separation is the key to a uniform large-j estimate; fixed-order signed Gaussian derivatives alone cannot handle the growing lattice tail.

## 3. Exact density and uniform contour estimate

Let phi_tau(t)=(2pi tau)^(-1/2) exp(-(t+tau/2)^2/(2tau)), the lognormal log-density. Define real signed densities, for y in R,

    psi_j(y)= B^j/(2pi) integral_(t in R)
       exp(tau(n^2-n)/2 - n(y+jd)) c_j(n) dt, n=it.          (8)

Because c_j is a real polynomial in n, each integral is a finite linear combination of derivatives of the Gaussian translated by jd. Its m-th exponential moment for integer m>=0 is

    integral exp(my) psi_j(y) dy
       =B^j p^(jm) exp(tau m(m-1)/2)c_j(m),

by integration by parts; all boundary terms vanish by Gaussian decay. Equation (7) lets us sum these signed terms absolutely, with uniform tail control.

Write z_j=y+jd+tau/2. The leading pole contribution to (8) is the positive function D rho^j phi_tau(y+jd-L). For the h_j integral shift the contour to n=z_j/tau+it; this is legitimate by entire analyticity and (7), with the horizontal sides tending to zero by the Gaussian factor for each fixed y,j,tau. On this line the exponential is exactly exp(-z_j^2/(2tau)-tau t^2/2). Since |epsilon|/tau is bounded, the bound (7) and the Gaussian expectation of exp(M|epsilon| |t|) give

    |psi_j(y)-D rho^j phi_tau(y+jd-L)|
       <= M1 (B/R)^j phi_tau(y+jd) exp(M1 |z_j|).            (9)

Indeed after normalizing the t integral, t has variance 1/tau and |epsilon| |t|=O(sqrt(tau)) times a standard normal absolute value. Constants are uniform along the stated paths. Also |L|/tau is bounded. Since R(1+epsilon)>1 by a fixed margin, (9) implies for all j,y

    |psi_j(y)| <= M2 rho^j phi_tau(y+jd) exp(M2 |z_j|).       (10)

At each small positive tau the series psi=sum_j psi_j converges absolutely pointwise and in every exponentially weighted L^1 norm with nonnegative integer exponent: the integral of the envelope after translating y by jd is a fixed finite Gaussian integral times (rho p^m)^j, a summable geometric series. Consequently (5),(8) show that the exponential moments of psi are exactly exp(tau m(m-1)/2)F_m, including m=0. It is not necessary to assume a priori that this signed measure is positive. Pushing forward by t=exp(y), multiplying by K, adding (1-K F_0)delta_0 and scaling by v will give the required Stieltjes representation once positivity is proved.

## 4. Local positivity at all lattice indices

Let ell_tau=tau log(1/rho), and use the shifted coordinates

    w_j=z_j+ell_tau/d.

We claim that under (4) there are eta>0 and c0>0 such that, for every j>=0 and every y with |w_j|<=d/2+eta,

    psi_j(y) >= c0 rho^j phi_tau(y+jd).                      (11)

The constants are independent of j and small tau. First choose eta by the strict inequality (4) so that for all small tau and all such y, lambda z_j<1/(1-p) with a fixed positive margin. The z_j are in a fixed bounded interval since ell_tau converges.

For any fixed finite range of j, evaluate (8) on the contour n=z_j/tau+it directly. After division by B^j phi_tau(y+jd), the result is the Gaussian expectation of c_j(z_j/tau+i G/sqrt(tau)), G standard normal. On a fixed small w circle, (5) converges uniformly for bounded z_j and G to

    J_B(0) exp(-lambda z_j w)/prod_(i>=0)(1-wp^i),

in the sense that the difference tends uniformly to zero even with varying B: epsilon n ->lambda z_j, n log(1-epsilon w)=-epsilon n w+o(1), the factors J_B change uniformly by o(1), and the other product converges normally. The contour integrand is bounded by a constant times exp(M sqrt(tau)|G|) on this compact z_j set, so dominated convergence and Cauchy coefficient extraction apply uniformly. We obtain

    psi_j(y)/(B^j phi_tau(y+jd))
       = J_B(0) [w^j] exp(-lambda z_j w)/(w;p)_infinity + o(1). (12)

To determine the sign, take independent mean-one exponential variables E_i, and S=sum_(i>=0) p^i E_i. It is finite almost surely by its finite mean. Its moment generating function for |w|<1 is 1/(w;p)_infinity by independence and convergence (or monotone convergence for positive w followed by analyticity). The coefficient in (12) is E[(S-lambda z_j)^j]/j!. More directly its generating series is the exponential of

    (1/(1-p)-lambda z_j)w + sum_(k>=2) w^k/[k(1-p^k)].       (13)

All coefficients of the logarithm are nonnegative, with a strictly positive linear coefficient on the local region. Hence all coefficients of its exponential are strictly positive, uniformly for each bounded range of j. As J_B(0) has a uniform positive lower bound and (1+epsilon)^j ->1 for fixed j, this proves (11) up to any fixed N.

For all j>=N instead use (9). On the local region |z_j| is bounded and

    phi_tau(y+jd-L)/phi_tau(y+jd)
          = exp(L z_j/tau-L^2/(2tau))

is bounded below by a uniform positive constant. The remainder relative to rho^j phi_tau(y+jd) is at most a constant times [R(1+epsilon)]^(-j). Choose a single fixed N sufficiently large to make this less than half the pole contribution. Together with the finite range argument this proves (11) for every j, including arbitrarily large j as tau tends to zero.

## 5. Global positivity: weighted nearest atom

The effective Gaussian energy includes the geometric lattice mass. For any j,j0 the exact identity is

    rho^j phi_tau(y+jd)/(rho^j0 phi_tau(y+j0*d))
             = exp(-(w_j^2-w_j0^2)/(2tau)).                  (14)

If w_0<=d/2, choose a nonnegative integer j0 with |w_j0|<=d/2 (round -w_0/d to a nearest integer). Its term is positive with the uniform margin (11). Every j with |w_j|<=d/2+eta also has nonnegative contribution. For the other j, apply (10),(14) and write m=j-j0. Since ell_tau is bounded, exp(M2|z_j|)<=M3 exp(M3|m|). For |m|=1 the energy difference is at least (d/2+eta)^2-d^2/4>0; for |m|>=2 it is at least d^2(m^2-|m|). The sum of the relative absolute values of all omitted terms therefore tends exponentially to zero, uniformly in y,j0, by the summable quadratic bound (even if all negative integer m are included). In particular it is smaller than the positive margin c0 for small tau.

If w_0>d/2, use the exact psi_0=J_B(0)phi_tau(y), positive everywhere, and bound every j>=1 relative to phi_tau(y) by (10),(14). Since |z_j|<=w_0+jd+ell_tau/d, this is at most

    M4 exp(M4(w_0+jd)) exp(-(2w_0 jd+j^2 d^2)/(2tau)).

For sufficiently small tau, the linear exponential factor is absorbed by the negative terms, uniformly for w_0>d/2 and j>=1; e.g. M4 w_0 <=w_0 jd/(2tau) and M4 jd<=j^2d^2/(4tau). The resulting sum tends to zero. This proves psi(y)>0 for all real y. It gives the actual positive law of Section 3, not just finite Hankel positivity.

For the converse at density level, suppose the strict reverse of (4). Choose a fixed z in the interior of [-d/2-ell/d,d/2-ell/d] with lambda z>1/(1-p). At y=z-d-tau/2, the j=1 term divided by rho phi_tau(y+d) tends, by (12) and (1+epsilon)->1, to the negative quantity J_B(0)(1/(1-p)-lambda z) up to an error tending to zero (J_B(0) need not have a limit but stays positive). The weighted coordinate w_1=z+ell_tau/d is a fixed positive distance from the cell endpoints. Every j!=1 has strictly larger squared weighted distance, with the same quadratic tail estimate as above. Their total absolute contribution is exponentially negligible by (10),(14), so psi(y)<0. This proves sharpness of the density criterion under strict reversal, with no claim about other possible representing measures.

## 6. Deduction of the explicit removal constants

For far-regime B/(XT)->infinity take tau=c X/B for any fixed c>(1-p)d/2. Then epsilon/tau=sign(A)/c, tau->0, and tau log(1/rho)->0: eventually B>=X, log(1/B)<=T, rho/B=1+epsilon->1, and tau T=c XT/B->0. Criterion (4) holds. The constructed positive law shows that the maximal-removal deficit is at most this tau (and raw positivity follows by independent lognormal multiplication since tau<2d). Send c down to the displayed threshold to obtain (1).

In the critical window B/(XT)->kappa>0 take tau=c/T. Then epsilon/tau->sign(A)/(kappa c), tau log(1/rho)->c. For A>0, (4) is d/(2kappa c)-1/(kappa d)<1/(1-p), equivalent to c>d^2/[2(1+r)]. For A<0 it is d/(2kappa c)+1/(kappa d)<1/(1-p), equivalent to r>1 and c>d^2/[2(r-1)]. Again positivity of the constructed law for every strictly larger c proves (2),(3), using the previous C(p) upper bound in combination. All arguments are independent of K except the nonnegative zero-atom correction.

## 7. Evidence, limitations, and next obligation

The proof is analytic and covers the entire infinite lattice and all moment orders. It uses standard Cauchy estimates, Gaussian contour inversion and nonnegative cumulants of a shifted exponential sum. The new ingredient is the leading-pole extraction after scaling by B, allowing a single bounded local coefficient argument for all remaining indices; the weighted nearest-atom shift identifies the critical-window thresholds. [Exact diagnostic](../sims/check-positive-mellin-density-agent7.py) checks 875 shifted-moment coefficient identities/positivity tests and 684 weighted Gaussian energy identities, using rational arithmetic; these tests are not proof dependencies. External priority and independent review remain pending. The exact Stieltjes linear constants at fixed p and critical-window functions are still open: density negativity is only an obstruction to this canonical interpolation because the moment problem can be indeterminate. No original-solution count increment.
