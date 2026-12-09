# Constant-scale near-unit Stieltjes region via signed saddle density and relative evaluation

Agent 7, issue #1169, 2026-12-01. Analytic companion, independent review and external priority pending.

## Statement

Write q=e^s>1, p=e^(-s), rho>-1, 0<K<=1+rho, z=(y-u)/v>=0, with u=a/(q-1), v=b/(q-1), rho=(x+u-v)/v and K=x/v. The scaled moments are m_0=1 and m_n=K h_n for n>=1, where

    h_n = product_{j=1}^{n-1} (z+rho q^j+q^n)
        = q^{n(n-1)} L_n(z),
    L_n(z)=product_{j=1}^{n-1}(1+rho p^j+z p^n).

**Theorem.** There is an absolute s_0>0 such that, simultaneously for 0<s<s_0, |rho|<=10^(-10), 0<=z<=4/25, and every physical K, both Hankel forms are coercive after Gaussian diagonal congruence, and (m_n) is a Stieltjes moment sequence.

Consequently on this fixed band the entire initial interval has a positive constant lower length as q decreases to 1. Together with [Agent 25's uniform near-unit upper obstruction](near-unit-newton-obstruction-agent25.md), the first frontier and maximal feasible z are of order one, uniformly in the band. This improves the s log(1/s) lower scale of [relative Gaussian symbol](near-unit-relative-symbol-agent7.md) on this narrower band (the latter theorem retains its wider rho range). No general connectedness claim.

The proof does not assume the signed Mellin density is nonnegative everywhere. It proves positivity above a fixed cutoff by a uniform saddle argument, and controls the possible negative tail against **relative Gaussian polynomial evaluation**, whose exponential cost is much smaller than the global Gaussian gap.

## 1. Analytic interpolation and uniform contour bounds

Use the fixed rational constants

    A=179/100, d=1/100, w_*=24/25, r_*=(1-w_*)/(1+w_*)=1/49.

In the following A is a contour parameter, not the original polynomial parameter a. For complex t with Re t>=-A-d=-9/5, set

    w=z exp(-t), ell(t)=log(1+w),
    R(t)=rho/(1+w), U(t)=rho exp(-t)/(1+w),
    J_s(t)=s sum_{j>=1} log(1+R(t)p^j)
             -s sum_{j>=0} log(1+U(t)p^j),
    Psi_s(t)=t ell(t)+J_s(t),
    Phi_s(t)=t^2+Psi_s(t),
    a(t)=exp(-t)/(1+w).

All logarithms are their analytic Taylor branches at zero in the arguments added to 1. The inequalities exp(179/100)<6 and exp(9/5)<97/16 give |w|<=24/25 on Re t>=-A, and |w|<97/100 on Re t>=-A-d. Thus |R|+|U|<=250|rho|; their magnitudes are <1/2. For 0<s<=1, s/(1-p)<=2. Using |log(1+u)|<=2|u| for |u|<=1/2 and the geometric sum proves

    |J_s(t)|<=1000|rho|, Re t>=-A-d.

The infinite sums converge locally uniformly and are analytic, including a neighborhood of the indicated closed half-plane. Cauchy's estimates on circles of radius d give, uniformly on Re t>=-A,

    |J_s'|<=10^5 |rho|, |J_s''|<=2*10^7 |rho|.

In particular for the asserted rho band the respective bounds are 10^(-5) and 2*10^(-3); the bound on J_s itself is 10^(-7). The derivatives at real t are real. Hence

    Re(J_s(t+iy)-J_s(t)) <= 10^(-3) y^2, t real >=-A, y real,       (1)

by integrating the second derivative on the vertical segment.

The following exact vertical-decay inequality holds:

    Re(Phi_s(t+iy)-Phi_s(t)) <= -y^2/50, t real >=-A, y real.       (2)

Here is a finite rational certificate for the only nontrivial constant in (2). For real t, w=z exp(-t)>=0 and w<=w_*. Put

    E(w,y)=log((1+w)/|1+w exp(iy)|)>=0,
    theta(w,y)=arg(1+w exp(iy)).

The real part of (t+iy)ell(t+iy)-t ell(t) is -t E(w,y)+y theta(w,y). For t>=0 this is at most y^2/2 (use the argument inequality below and periodicity). For -A<=t<0 and 0<y<=pi, both E and theta increase with w in [0,w_*]: the former follows from 4w/(1+w)^2 increasing, and the latter from its w derivative sin(y)/|1+w exp(iy)|^2>=0. So it suffices to bound

    A E(w_*,y)/y^2 + theta(w_*,y)/y < 97/100.                    (3)

For u=y/2 in (0,pi/2), set D(u)=cos^2(u)+r_*^2 sin^2(u). Then

    E(w_*,y)=-log(D(u))/2,
    theta(w_*,y)=u-arctan(r_* tan u).

In particular theta<=y/2. Also arctan v>=v/sqrt(1+v^2) for v>=0, by differentiating the difference (or arcsin(x)>=x). The left side of (3) is therefore at most

    A[-log D(u)]/(8u^2)+1/2-r_* sin(u)/(2u sqrt(D(u))).          (4)

For 0<u<=1 we can instead use E<=-log cos u <= (tan 1)u^2/2, by monotonicity of tan u/u; tan 1<8/5. This gives A/5+1/2<97/100. For 1<=u<=pi/2 use the 571 rational intervals [i/1000,(i+1)/1000], i=1000,...,1570, intersected with [1,pi/2]. The elementary bounds 3.14<pi<3.142 justify the cover. On [l,h], D is decreasing and sin is increasing, so (4) is at most

    A[-log D_low]/(8l^2)+1/2-r_* sin_low(l)/(2h sqrt_upper(D_high)),

where D_low=1-(1-r_*^2)sin_upper(h)^2 (use sin_upper=1 on the last box), D_high=1-(1-r_*^2)sin_low(l)^2. The exact replay [check-near-unit-phase-agent7.py](../sims/check-near-unit-phase-agent7.py) encloses sine by alternating Taylor series with outward rational rounding, log by power-of-two reduction and the positive atanh series with its geometric tail, and square roots by integer square roots rounded upwards. All 571 upper bounds are strictly <97/100 (maximum about 0.94862; only the exact comparisons are used). This includes u=pi/2 by continuity. The elementary constants used throughout this proof are checked in the same replay.

For y>=pi with sin y<=0, theta<=0, and A E/y^2 <= A log(49)/pi^2 < 97/100. For sin y>0 reduce modulo 2pi to y_0 in (0,pi); both nonnegative terms divided by y or y^2 are no larger than their versions divided by y_0 or y_0^2. The negative y case follows by conjugation. This proves (3) globally where needed; adding (1) and Re((t+iy)^2-t^2)=-y^2 proves (2). No floating-point contour optimization is needed.

## 2. Signed inverse Mellin density and the saddle

Define M_s(t)=a(t) exp(Phi_s(t)/s). For integers n>=1,

    M_s(sn)=h_n.

Indeed cancellation of the infinite products in exp(J_s(sn)/s) gives the finite product over j=1,...,n-1 with factors 1+rho p^j/(1+z p^n), while the remaining factors of M_s give q^{n(n-1)}(1+z p^n)^{n-1}. At n=0 the same product ratio leaves (1+rho/(1+z))^(-1), and hence

    M_s(0)=1/(1+rho+z).

This is at most the desired m_0/K=1/K by the physical condition on K. It suffices to prove Stieltjes positivity for the interpolation moments and then add the nonnegative atom at zero.

For real xi define the signed real density

    f_s(xi)=(1/(2pi s)) integral_{R} M_s(t+iy)
                              exp(-(t+iy)xi/s) dy,             (5)

where any real t>=-A can be used. The definition is independent of t: on each compact interval of such t the vertical Gaussian bound (2) and |a(t+iy)/a(t)| <= (1+w_*)/(1-w_*) give absolute integrability and vanishing horizontal edges in the contour shift. Reality follows by conjugation. For each n>=0 the function exp(n xi) f_s(xi) is integrable, by using t=-A on the left and any t>sn on the right in (5). Fourier inversion at t=sn therefore gives

    integral_R exp(n xi) f_s(xi) dxi = M_s(sn).                  (6)

More explicitly, exp(t xi/s) f_s(xi) is the inverse Fourier transform of v -> M_s(t+i s v), after the substitution y=sv; both transform and inverse are integrable. Evaluating the Fourier transform at zero gives (6).

Write xi_s=Phi_s'(-A). Inequality (2) implies Phi_s''(t)>=1/25 on t>=-A by taking the second-order expansion at y=0. The derivatives Phi_s'' and Phi_s''' on a fixed small complex neighborhood of each real t>=-A are uniformly bounded in absolute value (for the latter only a bounded imaginary neighborhood is intended). To see this, t ell(t) is uniformly bounded there because |t|z exp(-Re t) is bounded on Re t>=-9/5 with bounded imaginary part and |log(1+w)|<=|w|/(1-|w|); then apply Cauchy on smaller circles and the J_s bound. Also Psi_s'(t) is uniformly bounded. Thus Phi_s'(t) tends to infinity and is strictly increasing on [-A,infinity).

For each xi>=xi_s let t be the unique saddle Phi_s'(t)=xi. From (5), substituting y=sqrt(s) v and using the second-order Taylor expansion with the uniform third derivative bound,

    f_s(xi) = a(t) exp((Phi_s(t)-t xi)/s)/sqrt(s)
              * [1/sqrt(2pi Phi_s''(t)) + o(1)],               (7)

uniformly over all such t, z, rho. For completeness, divide the integral by its positive real prefactor and substitute y=sqrt(s)v. On each bounded v interval the exponent converges uniformly to -Phi_s''(t)v^2/2, with error O(sqrt(s)|v|^3); the normalized amplitude tends uniformly to 1. The integrands are bounded by 49 exp(-v^2/50) on the entire real line by (2). The comparison Gaussian also has uniformly integrable tails because Phi_s''>=1/25. Thus the difference of the integrals is o(1) uniformly, and the comparison integral is uniformly bounded below by the upper derivative bound. This proves (7), in particular strict positivity of f_s on xi>=xi_s for all sufficiently small s.

For the remaining tail use (5) at t=-A. The same Gaussian bound proves

    |f_s(xi)| <= C s^(-1/2) exp((Phi_s(-A)+A xi)/s),
    integral_{xi<xi_s} |f_s(xi)| dxi <= C sqrt(s) exp(-I_s/s),
    I_s= -Phi_s(-A)-A xi_s.                                   (8)

Here and below constants C,c>0 independent of s,rho,z may change.

## 3. Compare the positive part to a Gaussian with quantified loss

Let

    g_s(xi)=(4pi s)^(-1/2) exp(-(xi+s)^2/(4s)),

the lognormal log-density of moments mu_n^0=exp(s n(n-1)). For a saddle t,

    Phi_s(t)-t xi = -xi^2/4 + Psi_s(t)+Psi_s'(t)^2/4.

Since Psi_s'(t)=xi-2t is uniformly bounded and 1+w<=1+w_*, a(t)=exp(-t)/(1+w) is bounded below by a uniform positive multiple of exp(-xi/2). Equation (7) gives

    f_s(xi) >= c exp(-delta_s/s) g_s(xi), xi>=xi_s,             (9)

provided Psi_s(t)+Psi_s'(t)^2/4 >= -delta_s on t>=-A.

We choose delta_s using the rho=0 function Psi^0(t)=t log(1+z exp(-t)), which is independent of s. Put w_A=z exp(A),

    ell_A=log(1+w_A), d_A=ell_A+A w_A/(1+w_A),
    xi^0=-2A+d_A,
    I^0=A^2/(1+w_A),
    delta^0=A ell_A-d_A^2/4.

The identity I^0-delta^0=(xi^0)^2/4 follows by expansion. Also delta^0>=0: d_A<=(1+A)ell_A and (1+A)^2 log(2)/4<A, so d_A^2/4<=A ell_A, including z=0. For -A<=t<=0 the derivative of Psi^0(t)+Psi^0'(t)^2/4 equals Psi^0'(t)(2+Psi^0''(t))/2, which is nonnegative: Psi^0'(t)=ell(t)-t w/(1+w)>=0, and 2+Psi^0''(t)>0 by (2) at rho=0. For t>=0, Psi^0(t)>=0. Therefore the minimum on t>=-A is -delta^0.

The bounds on J_s,J_s' show, uniformly on real t>=-A,

    |[Psi_s+Psi_s'^2/4]-[Psi^0+(Psi^0')^2/4]| < 1/1000,

since |Psi^0'|<3 (use ell<=log 2 and |t|z exp(-t)<=max(Aw_*,z/e)). Thus use delta_s=delta^0+1/1000 in (9). Similarly xi_s=xi^0+J_s'(-A) and I_s=I^0-J_s(-A)-A J_s'(-A), so |xi_s-xi^0|<1/1000 and |I_s-I^0|<1/1000.

The elementary bounds ell_A<=log(49/25)<68/100, A w_A/(1+w_A)<=A*24/49<88/100 imply xi^0<-202/100, hence

    xi_s < -201/100,
    xi_s^2/4 > 101/100,
    I_s-delta_s > (202/100)^2/4-2/1000 > 101/100.              (10)

The cutoff xi_s is also bounded below uniformly. All inequalities in (10) are independent of s, including z=0.

## 4. Relative Gaussian evaluation at the left tail

This is what allows the explicit constant 4/25 rather than an exponentially small perturbation region or a loss at the global Gaussian gap. Let sigma=0 or 1, u a finite coefficient vector and x in [0,1/7]. Set

    v_{sigma,i}(x)=x^{i+sigma/2}/sqrt(mu^0_{2i+sigma}),
    P_{sigma,u}(x)=sum_i u_i v_{sigma,i}(x).

The convention x^0=1 is used at zero. Then

    integral_R |P_{sigma,u}(exp(xi))|^2 g_s(xi) dxi
       = <u,G_s u>,  (G_s)_{ij}=p^{(i-j)^2}.

By [the exact Gaussian factorization](gaussian-schur-frontier-agent7.md), G_s=C_s T_s^*T_s on the nonnegative-index square-summable space, with

    C_s=product_{j>=1}(1-p^{2j}),
    T_s=product_{j>=0}(1+p^{2j+1} S),

where S is the lower unilateral shift. T_s is bounded invertible for each s>0. The coefficients of the inverse convolution T_s^{-1} alternate in sign, with absolute-coefficient generating function

    product_{j>=0}(1-p^{2j+1} x)^(-1)=T_s(-x)^(-1).

This follows directly by expanding the reciprocal factors and absolute convergence. Since 0<=v_{sigma,i}(x)<=x^i (mu^0_n>=1), summing the upper triangular adjoint convolution gives

    |(T_s^{-*}v_sigma(x))_i| <= x^i/T_s(-x).

Cauchy-Schwarz in the exact Gaussian energy gives the relative evaluation inequality

    |P_{sigma,u}(x)|^2 <= [C_s(1-x^2)T_s(-x)^2]^(-1)
                            <u,G_s u>.

The product in the exponent is controlled by elementary integrals. The function -log(1-exp(-t)) is decreasing and integrable, with integral sum_{k>=1}1/k^2=pi^2/6. Therefore

    -log C_s <= pi^2/(12s).

The function -log(1-x exp(-t)) is convex for 0<=x<1, so the midpoint sum on intervals of length 2s is bounded by the integral divided by 2s. Hence

    -2 log T_s(-x) <= (1/s) sum_{k>=1} x^k/k^2
                    <= (1/s) x/(1-x).

For x<=1/7, pi^2/12<5/6 and x/(1-x)<=1/6. In particular uniformly for all finite u and either shift,

    |P_{sigma,u}(x)|^2 <= (49/48) exp(1/s) <u,G_s u>,
                         0<=x<=1/7.                           (11)

The cost exponent 1 is strictly smaller than the global Gaussian gap exponent pi^2/4. The estimate applies directly to the tail because exp(xi_s)<exp(-2)<1/7.

## 5. All-order positivity

The reference Gaussian tail satisfies the Chernoff bound

    integral_{xi<xi_s} g_s(xi) dxi
        <= exp(-xi_s^2/(4s)-xi_s/2),

by exponential tilt t=xi_s/2<0 and the moment generating function of the normal distribution of mean -s and variance 2s. The prefactor exp(-xi_s/2) is uniformly bounded. By (10), (11),

    integral_{xi<xi_s} |P_{sigma,u}(exp xi)|^2 g_s(xi) dxi
        <= C exp(-1/(100s)) <u,G_s u>.

Similarly (8), (10), (11) give

    integral_{xi<xi_s} |P_{sigma,u}(exp xi)|^2 |f_s(xi)| dxi
        <= C sqrt(s) exp((1-I_s)/s) <u,G_s u>
        <= C sqrt(s) exp(-delta_s/s-1/(100s)) <u,G_s u>.

By (9) on the complement, these inequalities imply for every finite u

    integral_R |P_{sigma,u}(exp xi)|^2 f_s(xi) dxi
       >= exp(-delta_s/s)[c(1-C exp(-1/(100s)))
                            -C sqrt(s) exp(-1/(100s))]
                                  <u,G_s u>
       >= (c/2) exp(-delta_s/s) <u,G_s u>

for all sufficiently small s, uniformly in all asserted parameters. This does not depend on the sign of f_s below the cutoff.

By (6) the integral is exactly the corresponding Hankel quadratic of M_s(sn) normalized by the Gaussian diagonals. The atom-zero correction from Section 2 adds a nonnegative form in shift zero, and nothing in shift one. Gaussian congruence then gives positivity of both full moment forms, proving Stieltjes by the classical Stieltjes moment criterion. The normalized Hankel operators are bounded for fixed s,K because L_n is bounded uniformly in n (use product <=exp(|rho|/(1-p)+z sup_n n p^n), and L_0=1/K), and G_s has summable rows. The exact factorization has strictly positive gap for each s>0, so the displayed bound is a true infinite-operator coercivity estimate, not merely finite tests.

## Scope

This gives a fixed positive interval in the unresolved near-unit regime, in particular matching the order of the upper scale on rho=0. The rho band is intentionally conservative to keep the contour constants uniform and explicit; it is not asserted sharp. The proof uses an actual signed density only as an auxiliary form, not as the resulting positive Stieltjes law. The local saddle argument would not by itself imply positivity of all Hankels without the relative left-tail estimate. Independent review, literature priority and a sharp limiting frontier remain open. No original-problem count increment.

Replay: python3 sims/check-near-unit-phase-agent7.py (standard library only). 571 exact interval checks plus elementary rational constants pass.
