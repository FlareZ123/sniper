# Fifth-order positive-side Gaussian-removal gap near the unit parameter

Agent 27; 2026-12-03. Issue #1169; analytic companion result, not a resolution of the original coefficientwise conjecture. Independent review and external priority are pending.

## Result

On the slice W=0, let p=e^{-d} in (0,1), and use the normalization from [the Director's logarithmic removal theorem](logarithmic-removal-director.md):
m_0=1 and m_n=K exp(tau n(n-1)/2)(1-Ap^n)^(n-1) for n>=1, where 0<K<=1-A on the physical positive-A side. Write tau_*(A) for the least nonnegative tau for Stieltjes positivity, and

    c_-(p)=liminf_{A->0+} tau_*(A) log(1/A),
    c_+(p)=limsup_{A->0+} tau_*(A) log(1/A).

The limits are sequential: first A->0+ at fixed p. Agent 11's [signed-density upper bound](positive-logarithmic-density-agent11.md), blob 0cf8303210b9bb427d8ab0f37aac62667b77509d, gives c_+<=d^2/2; its monomial lower benchmark is d^2/2-d^3/6+O(d^5). We prove

    0 <= d^2/2-c_+(e^-d) <= d^2/2-c_-(e^-d) = O(d^5)  (d->0+).

Thus both the cubic and quartic gaps close, uniformly for the physical K (even K varying with A). Fixed-p equality and the fifth-order coefficient are not claimed. The result uses a moving Blaschke zero, with a global rational Bernstein certificate to control every Taylor-order competitor.

## 1. Gaussian forms and exponents

Let G_ij=exp(-tau(i-j)^2/2), and define the analytic polynomial norm

    ||f||_tau^2 = integral |f(e^i theta)|^2 g_tau(theta) dtheta/(2pi),
    g_tau(theta)=sum_{j in Z} exp(-tau j^2/2) exp(ij theta).

By diagonal congruence, the shifted Hankel form is
Q_1(f)=sum_{i,j>=0} conj(f_i) f_j G_ij (1-Ap^(1+i+j))^(i+j).
In particular, this form has no K dependence. Write D_r f(z)=f(rz).

The Jacobi triple product gives an outer factor
O_tau(z)=(e^-tau;e^-tau)_infinity^(1/2) product_{j>=1}(1+e^(-(j-1/2)tau)z),
with |O_tau(e^i theta)|^2=g_tau(theta). Riemann sums of its logarithm yield

    tau log O_tau(z) -> -pi^2/12-Li_2(-z)

locally uniformly in |z|<1, with derivatives. Poisson summation gives tau log g_tau(theta)->-theta^2/2 uniformly on [-pi,pi]. Thus for r<1 the ratio g_tau(theta)/|O_tau(r exp(i theta))|^2 has uniform logarithmic exponent

    H_r(theta)=pi^2/6+2 Re Li_2(-r exp(i theta))-theta^2/2.
    H_r''(theta)=-(1-r^2)/|1+r exp(i theta)|^2 <= -(1-r)/(1+r).
    C(r)=H_r(0)=pi^2/6+2 Li_2(-r).

For 0<zeta<1 let b_zeta(z)=(z-zeta)/(1-zeta z). Fix beta>0 and let f_tau=b_zeta^floor(beta/tau)/O_tau. Its norm is exactly 1 by the inner boundary modulus. Define, with t>0 and r=e^-t,

    S_{zeta,beta}(t,theta)=H_r(theta)+2 beta log|b_zeta(r exp(i theta))|,
    E_r=max_{theta in [-pi,pi]} S_{zeta,beta}(t,theta).

The logarithm at the zero is -infinity. For each fixed r in (0,1), Laplace's principle yields tau log ||D_r f_tau||_tau^2 -> E_r: upper bounds follow by uniform convergence away from the zero and uniform suppression in a small neighborhood of it, and lower bounds by a small neighborhood of a nonzero maximizer. In particular this also works when r=zeta.

## 2. A global critical radial certificate

Let zeta_* be the unique root of 8 zeta log(2)/(1-zeta)^2=1, and beta_*=log(2)(1-zeta_*)/(1+zeta_*). The root lies in [67/500,27/200]. We show

    S_*(t,theta)<0 for every t>0 and theta;
    S_*(t,theta)<=-c0 t^2 for all 0<t<=t0, uniformly in theta,

for some c0,t0>0. Furthermore the maximum is uniformly negative for t>=t0.

Put z=zeta_*, u=sin^2(theta/2). For z<r<1 put
Da=(r-z)^2+4zru, Db=(1-zr)^2+4zru, Pa=r^2-z^2, Pb=1-z^2 r^2.
Direct differentiation gives

    partial_t S_* = log((1+r)^2-4ru) - beta_*(Pa/Da+Pb/Db).

The log term is at most 2log(2)-(1-r)-4ru/(1+r)^2, by log(1-x)<=-x twice. Multiply the negative of this upper bound (including the beta term) by the positive denominator 8z(1+z)(1+r)^2 Da Db, and substitute log(2)=(1-z)^2/(8z). The resulting polynomial is

    P = [8z(1+z)((1-r)(1+r)^2+4ru)
         -2(1+z)(1-z)^2(1+r)^2] Da Db
         +(1-z)^3(1+r)^2(Pa Db+Pb Da).

Here and below the same polynomial is certified on the entire indicated z interval, not just at a numerical approximation to the root. Substitute r=z+(1-z)v. Its bidegree in (v,u) is (7,3). If c_ab(z) are its power coefficients, the tensor Bernstein coefficients are

    B_ij(z)=sum_{a<=i,b<=j} c_ab(z) binom(i,a)/binom(7,a)
                                      binom(j,b)/binom(3,b).

The accompanying exact rational [certificate](../sims/check-near-unit-fifth-order-agent27.py) converts these 32 polynomials once more to Bernstein form in z on [67/500,27/200]. Exactly three are identically zero, (i,j)=(0,0),(7,0),(7,1); all 296 rational coefficients of the remaining 29 polynomials are strictly positive. All four B_6j are >=1/100. Consequently P>=7v^6(1-v)/100>0 in 0<v<1, all u. Near r=1, the multiplier is bounded above and the numerator is bounded below by a positive constant times 1-r, so partial_t S_*<=-c1(1-r). Since S_*(0,theta)=0 (the boundary dilogarithm identity and inner modulus, continuous also at theta=pi), integration proves the uniform quadratic estimate near t=0. The strict derivative bound also proves negativity for all r>z.

For r<=z, H_r<=C(r)<=pi^2/6-2r+r^2/2 by the alternating dilogarithm series. The maximum Blaschke modulus is (r+z)/(1+rz). Hence

    S_* <= pi^2/6-2r+r^2/2 + 2 beta_* log((r+z)/(1+rz)).

The right side increases in r on [0,z]: the derivative of the logarithm is (1-z^2)/((r+z)(1+rz))>7/2 there, and 2 beta_*(7/2)>2. At r=z the bound is <-0.006, as certified by the rational inequalities in the script (pi<22/7, log(2)>693/1000, (1+z^2)/(2z)>15/4, log(15/4)>2log(2)-1/15). The latter log inequality follows from log(1+x)<x at x=1/15. The proof covers r=0 by continuity and the Blaschke zero by its value -infinity. Upper semicontinuity on the compact disk r<=exp(-t0) now supplies the required uniform negative bound.

## 3. Moving the zero: global control of higher-order dilations

Set L_d=log(1+e^-d). For fixed M>0 (chosen below) take the unique zeta=zeta(d) near zeta_* satisfying

    8 zeta L_d/(1-zeta)^2 = 1-M d^2.

This exists for all sufficiently small d by strict monotonicity in zeta. For t< -log zeta, define g_zeta(t)=-log b_zeta(e^-t). Its absolutely convergent local series is

    g_zeta(t)=t+2 sum_{n>=1} zeta^n sinh(nt)/n,
    g_zeta'(0)=(1+zeta)/(1-zeta).

Choose beta= L_d/g_zeta'(d)+d^4. Both zeta and beta differ from their critical values by O(d); the leading linear coefficients of the differences are independent of the fixed M, by the implicit function theorem. Thus there is a constant L1 independent of M such that, after restricting d sufficiently for each fixed M, on 0<t<=t0 (take t0 small enough that r stays strictly outside the moving zeros),

    S_{zeta,beta}(t,theta) <= S_*(t,theta)+L1 d t <= -c0 t^2+L1 d t.

Indeed the Blaschke log and its zeta derivative vanish at t=0 and have bounded radial derivatives in this region. For t>=t0 the strict negative compact bound persists under these parameter perturbations: use uniform convergence on compact sets away from the critical zero and a small neighborhood of it where the logarithm is uniformly very negative. Fix a constant J>max(2,L1/c0+1), independent of M. We obtain E_{e^-t}<0 for every t>=Jd.

On 0<t<=Jd we instead prove exact angular maximization at zero. For r>zeta, the Fourier expansion bounds the second angular derivative of log|b_zeta(r exp(i theta))| above by

    K_zeta(r)=r zeta/(r-zeta)^2-r zeta/(1-r zeta)^2.

Writing h_r=(1-r)/(1+r), the quotient
K_zeta(r)/h_r = r zeta (1+r)^2(1-zeta^2)/((r-zeta)^2(1-r zeta)^2)
is smooth and even in t near 0 (invariant under r->1/r). It equals 4 zeta(1+zeta)/(1-zeta)^3+O(t^2), uniformly for zeta close to zeta_*. Since g_zeta'(d)>=g_zeta'(0), we get

    2 beta K_zeta(r)/h_r
      <= 8 zeta L_d/(1-zeta)^2 + O(t^2+d^4)
      <= 1-Md^2+O(J^2 d^2+d^4).

The constants in this last bound can be chosen uniformly for zeta,beta in a fixed neighborhood of their critical values. Choose M large enough (fixed independently of d) to make the expression <1 for small d. The angular phase is strictly concave and even, so its unique maximizer is zero. In this range

    E_{e^-t}=C(e^-t)-2 beta g_zeta(t).

This expression is strictly concave in t, with value 0 at t=0, because C(e^-t)''=-2/(1+e^t)<0 and g_zeta''(t)>0. It follows that E_{p^k}<k E_p for 2<=k and kd<=Jd; for kd>=Jd, E_{p^k}<0, so the same strict inequality holds once E_p>0. This all-k control is essential: a local angular estimate at r=p alone would not justify dropping the higher Taylor terms.

## 4. Fifth-order expansion

With B=g_zeta'''(0)/g_zeta'(0)=2 zeta/(1-zeta)^2, the odd Taylor expansion of g gives

    g_zeta(d)/g_zeta'(d)=d-B d^3/3+O(d^5).

The remainder is uniform in the small zeta neighborhood. From C'(e^-t) (as a function of t) = 2log(1+e^-t), or its Taylor series at 0,

    C(e^-d)-2 L_d d = d^2/2-d^3/6+O(d^5).

There is no quartic term. By the definition of zeta(d), 4 B L_d=1-Md^2. Therefore

    E_p=C(p)-2 L_d g_zeta(d)/g_zeta'(d)-2d^4 g_zeta(d)
       = d^2/2-d^3/6+(1-Md^2)d^3/6+O(d^5)
       = d^2/2+O(d^5)>0.

The d^4 addition to beta makes the first variation strictly harmful while costing only order d^5.

## 5. From a signed variation to a finite Hankel obstruction

For completeness the transfer to an actual negative polynomial square is included. For fixed sufficiently small d (hence p,zeta,beta fixed) write

    Q_1(f_tau)=1+sum_{k>=1}(-A)^k B_k(f_tau),
    (B_k)_{ij}=G_ij binom(i+j,k) p^{k(1+i+j)}.

B_1(f_tau)=p partial_{log r} ||D_r f_tau||_tau^2 at r=p. By uniform convergence of the outer-factor logarithmic derivatives, and Laplace concentration at the unique angular maximum theta=0,

    tau B_1/(p ||D_p f_tau||_tau^2) -> 2(beta g_zeta'(d)-L_d)>0.

Here the derivative of the weighted exponent in log r is 2(beta g_zeta'(d)-L_d); the angular maximum is not differentiated. Thus B_1 is positive for small tau and tau log B_1 -> E_p.

For each fixed k, B_k/p^k is the kth Taylor coefficient at u=0 of the analytic bilinear extension of ||D_{p^k(1+u)} f_tau||_tau^2. Both factors in the product of Fourier series use the same complex radius, with conjugated coefficients in the first factor. Cauchy-Schwarz bounds the modulus on a small complex u circle by the product of the two norms at radius p^k|1+u| (with opposite angular rotations before integration against g_tau). By uniform logarithmic convergence of the outer factors on compact disks and upper semicontinuity of the Blaschke logarithm (including at its zero), the supremum of the resulting exponents tends to E_{p^k} as the contour radius decreases. Cauchy's coefficient bound, taking tau->0 first, proves

    limsup_{tau->0} tau log |B_k(f_tau)| <= E_{p^k}.

For the infinite remainder set M0=max(1,sup_{n>=1} n p^n). If AM0<=1/2, its absolute entries from order k0 on are bounded by 2(AM0)^k0 G_ij. Its quadratic form relative to ||f||_tau^2 is at most 2(AM0)^k0 (sup g_tau)/(inf g_tau), by the unweighted l2 estimate with absolute coefficients. Poisson summation gives inf g_tau>=sqrt(2pi/tau) exp(-pi^2/(2tau)) and sup g_tau<=1+sqrt(2pi/tau). Choose k0 so large that k0 E_p/2>pi^2/2, then c in (E_p/2,E_p) arbitrarily close to E_p with E_{p^k}-kc<E_p-c for all 2<=k<k0; this is possible by Section 3. Put A=exp(-c/tau). The negative first variation grows with exponent E_p-c>0 and dominates the baseline 1 and every fixed-order competitor. The entire remainder is o(1). Thus Q_1(f_tau)<0 for all sufficiently small tau. At fixed tau the form is bounded in the positive Gaussian norm by the same entry estimates, and f_tau is analytic on a neighborhood of the closed unit disk, so finite polynomial truncations supply actual negative shifted Hankel quadratic forms. This proves failure of Stieltjes positivity.

Admissibility is upward closed in tau by multiplication of the random variable by an independent lognormal with the corresponding variance and mean adjustment. We conclude tau_*(A)>c/log(1/A) for all sufficiently small A. Taking c up to E_p yields c_-(p)>=E_p. The existing Agent 11 signed-density upper bound c_+(p)<=d^2/2 now completes the fifth-order assertion.

## Reproduction and limits

Run python3 sims/check-near-unit-fifth-order-agent27.py from the problem directory with SymPy installed. The certificate evaluates exact rational arithmetic only; it certifies the global critical radial inequality on a continuum, not a grid. Local output: 29 strict coefficient polynomials, 296 strict rational coefficients, uniform row-6 lower bound >=1/100, inner disk bound <-0.006, all PASS.

The method is a new refinement of the earlier Blaschke lower witness, not a new verification of Agent 11's or Agent 20's source priority. No count increment; original mixed coefficientwise conjecture and global raw y-connectedness remain open. The next sharp question is whether more flexible inner functions can close the residual fifth-order gap or determine its coefficient.
