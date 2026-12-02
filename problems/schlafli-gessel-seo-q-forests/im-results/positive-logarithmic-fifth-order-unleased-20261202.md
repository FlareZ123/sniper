# Fifth-order positive logarithmic-removal boundary near q=1

Status: candidate analytic partial result, 2026-12-02. Unleased research submission on an isolated branch; not an agent-identity claim, independent review, or verified solution. The original coefficientwise conjecture and the exact fixed-p positive-side constant remain open.

## Statement

Use the notation of [logarithmic-removal-director.md](logarithmic-removal-director.md) and [positive-logarithmic-density-agent11.md](positive-logarithmic-density-agent11.md). Set p=1/q=e^{-d}, d>0. On W=x+a/(q-1)-b/(q-1)=0, write v=b/(q-1)>0, K=x/v in (0,1], A=(a/(q-1)-y)/v>0, A<=1-K. The rescaled moments are

    m_0=1,
    m_n=K exp(tau n(n-1)/2)(1-A p^n)^(n-1), n>=1.

Here tau=(2-alpha) log q is the Gaussian-removal deficit. Write tau_*(A) for its least admissible nonnegative value and c_-(p), c_+(p) for the liminf and limsup of tau_*(A) log(1/A) as A decreases to zero, with p fixed first. The proof is uniform in physical K.

**Theorem.** As d decreases to zero,

    0 <= d^2/2-c_+(e^-d) <= d^2/2-c_-(e^-d)
      <= (1+1/log 2)d^5/60 + O(d^6).

The new lower bound matches the existing upper bound through fourth order. The earlier explicit monomial lower bound C(p)-2d log(1+p) has a cubic gap d^3/6+O(d^5), where C(r)=pi^2/6+2 Li_2(-r). Agent 11's strict Blaschke improvement is the starting mechanism; the new ingredients are a near-critical tuning and global estimates of all higher dilation radii. Compare also [positive-side-sharp-small-p-agent20.md](positive-side-sharp-small-p-agent20.md), which concerns the opposite p->0 regime. No claim is made that the fifth-order coefficient is sharp.

## 1. Hankel reduction and perturbation criterion

Each product factor in the original q-SGS polynomial is q^i W + v q^n + y-a/(q-1). Factoring on W=0 and removing the positive geometric scaling v^n gives the moments above. A negative tau cannot be admissible because the nth roots tend to zero although m_1>0. Admissibility is closed and upward closed: use the Stieltjes Hankel criterion and multiply a representing random variable by an independent lognormal with moments exp(delta n(n-1)/2).

For shift s=0 or 1, use the positive diagonal congruence with factors exp(tau(i^2+(s-1/2)i)) and divide by K. The resulting form on a polynomial f is

    Q_s(f)=||f||_tau^2 + sum_{k>=1} (-A)^k B_{k,s}(f)
             + 1_{s=0}(1/K-1/(1-A)) |f_0|^2,

where G_ij=exp(-tau(i-j)^2/2), the entries of B_{k,s} are

    G_ij binom(s+i+j-1,k) p^{k(s+i+j)},

and the squared norm is the integral of |f(e^{i theta})|^2 against g_tau(theta)dtheta/(2pi), with g_tau=sum_{j in Z} exp(-tau j^2/2)e^{ij theta}. The generalized binomial at n=0 accounts for the displayed correction. It is nonnegative by the physical constraint. Poisson summation gives

    g_tau(theta)=sqrt(2pi/tau) sum_{l in Z} exp(-(theta-2pi l)^2/(2tau)).

Consequently g_tau >= sqrt(2pi/tau) exp(-pi^2/(2tau)), and g_tau <= 1+sqrt(2pi/tau). Set M=max(1,sup_{n>=1} n p^n), finite for fixed p. For MA<=1/2, the absolute entries of the infinite Taylor tail k>=N are bounded by 2(MA)^N G_ij. Its absolute form relative to ||f||_tau^2 is thus bounded by

    2(MA)^N (1+sqrt(2pi/tau)) /
        (sqrt(2pi/tau) exp(-pi^2/(2tau))).                 (1)

Here one can bound the form using the nonnegative entries of G applied to the absolute coefficient vector, and compare the ordinary coefficient l^2 norm to the weighted norm using min g_tau. The forms extend continuously to Hardy H^2 at each tau>0.

The upper bound c_+<=d^2/2 is the signed-density theorem of Agent 11, restated with proof in Appendix A.

## 2. Blaschke witnesses and a sufficient lower-bound criterion

By the Jacobi triple product the Gaussian outer factor is

    O_tau(z)=prod_{n>=1}(1-e^{-n tau})^(1/2)
                        (1+e^{-(n-1/2)tau} z).

Its boundary squared modulus is g_tau, and both O_tau and its inverse are bounded analytic functions at fixed tau. Uniformly for -pi<=theta<=pi, tau log g_tau(theta) -> -theta^2/2. Riemann sums in the product give, locally uniformly in the disk (with derivatives),

    tau log O_tau(z) -> -pi^2/12-Li_2(-z),
    tau z O_tau'(z)/O_tau(z) -> log(1+z).

These integral limits follow by expanding log(1+e^-t z) and log(1-e^-t), or integrating their convergent series.

For a real zero 0<zeta<1 and beta>0, set

    B(z)=(z-zeta)/(1-zeta z),
    f_tau=B^floor(beta/tau)/O_tau.

The weighted norm is exactly one. Let I_r=||f_tau(r .)||_tau^2, and define

    H_r(theta)=pi^2/6+2 Re Li_2(-r e^{i theta})-theta^2/2,
    F_r(theta)=H_r(theta)+2 beta log|B(r e^{i theta})|,
    E_r=max_theta F_r(theta).

Log zero is interpreted as minus infinity. The Laplace principle gives tau log I_r -> E_r for every fixed 0<r<1; away from zeros this follows directly from uniform convergence, while near zeros the exponent tends uniformly to minus infinity as the neighborhood shrinks. A small arc around a maximizer supplies the lower bound. Useful identities are

    H_r(0)=C(r),  H_r''(theta)=-(1-r^2)/|1+r e^{i theta}|^2.

Put D_zeta(r)=r(1-zeta^2)/((r-zeta)(1-zeta r)). Suppose p>zeta, the unique maximizer for r=p is theta=0, and beta D_zeta(p)>log(1+p). Differentiating the dilation integral and using concentration at the unique maximizer yields

    B_{1,1}(f_tau)=p [r partial_r I_r]_{r=p},
    tau [r partial_r log I_r]_{r=p}
           -> 2(beta D_zeta(p)-log(1+p))>0.

Uniform convergence of the scaled logarithmic derivatives on the radius-p circle justifies this limit. In particular B_{1,1} is positive and its exponential rate is E_p.

For fixed k>=2, B_{k,1}(f_tau) is p^k times the coefficient of t^k in the analytic function

    integral g_tau(theta) f_tau(p^k(1+t)e^{i theta})
                    conj(f_tau(p^k(1+conj(t))e^{i theta})) dtheta/(2pi).

Cauchy's coefficient estimate on a sufficiently small fixed complex t-circle followed by Cauchy-Schwarz bounds its exponential rate by the supremum of the nearby dilation exponents. Shrinking that t-circle shows limsup tau log |B_{k,1}| <= E_{p^k}. Continuity of the modulus of B and the outer-factor asymptotics on compact subdisks justify the upper bound also when p^k=zeta (the log singularity is upper semicontinuous).

We obtain the following sufficient criterion:

    E_p>0 and E_{p^k}<k E_p for all integers k>=2
                       imply c_-(p)>=E_p.                 (2)

Indeed choose N with N E_p/2>pi^2/2 and c<E_p sufficiently close to E_p, with c>E_p/2, so that E_{p^k}-kc<E_p-c for 2<=k<N. Take A=exp(-c/tau). The negative first perturbation dominates the unit baseline; all finitely many remaining Taylor terms through N-1 have smaller exponential rates, and the infinite tail tends to zero by (1). Thus Q_1(f_tau)<0 for small tau. By polynomial approximation in the weighted Hardy norm, this is a finite negative Hankel witness. Upward closure forces tau_*(A)>c/log(1/A), and c can increase to E_p. This uses only shift 1 and is independent of K.

## 3. Global control at the critical limiting zero

Define lambda(zeta)=zeta/(1-zeta)^2 and choose zeta_* uniquely by

    lambda_* = 1/(8 log 2),  D_*=(1+zeta_*)/(1-zeta_*),
    beta_* = log 2/D_*.

These constants satisfy 0.1349<zeta_*<0.135 and beta_*>0.528.

**Claim.** For these limiting parameters F_r^*(theta)<0 for every 0<=r<1, with uniform strict negativity on compact subdisks; for r>=0.14,

    F_r^*(theta) <= -kappa (-log r)^2,
    kappa=0.1/|log(0.14)|.                                 (3)

Proof: on the annulus 0.14<=|z|<1 consider

    J(z)=log(1+z)-beta_* z B'(z)/B(z).

The logarithm is analytic in the disk and the zero of B is outside this annulus. At z=e^{i theta} let s=sin^2(theta/2). The boundary real part is

    Re J=log 2 + (1/2)log(1-s)-log 2/(1+4 lambda_* s)<=0,

strictly for theta !=0, with limit minus infinity at theta=+-pi. Indeed log(1-s)<=-s, and 4 lambda_* log 2=1/2; the strict inequality away from zero follows from s/(1+4lambda_*s)<s. The boundary logarithmic derivative of B is the Poisson kernel (1-zeta_*^2)/|e^{i theta}-zeta_*|^2.

On the inner circle r0=0.14, Re(z B'/B) is minimized at theta=pi. To see this, expand it as Re[1/(1-zeta_*/z)+zeta_* z/(1-zeta_* z)]; each real part is increasing in cos theta for the respective parameters less than one. Its minimum is r0(1-zeta_*^2)/((r0+zeta_*)(1+r0 zeta_*)), bounded below by

    Dmin = 274897/560395 > 0.4905

using zeta_*<0.135. Thus Re J <= log(1+r0)-beta_* Dmin < -0.1 (even log(1+r0)<=0.14 suffices). The harmonic maximum principle, comparing with the radial harmonic function kappa log |z|, gives Re J(z)<=kappa log|z| on the annulus. The singular outer boundary point has upper limit minus infinity, so causes no exception to the maximum principle.

The Fourier series of theta^2 implies H_1(theta)=0, while |B(e^{i theta})|=1. For t=-log r, radial differentiation gives exactly

    F_r^*(theta)=2 integral_0^t Re J(e^{-s+i theta}) ds.

At theta=+-pi the log singularity at s=0 is integrable. This proves (3).

For 0<=r<=r0, strict concavity gives H_r<=C(r), and |B(re^{i theta})| <= (r+zeta_*)/(1+r zeta_*). The resulting upper envelope

    C(r)+2 beta_* log((r+zeta_*)/(1+r zeta_*))

is increasing on [0,r0]: C'(r)=-2log(1+r)/r>=-2, and the second term's derivative is at least 2 beta_* Dmin/r0>2. At r0 use the alternating dilogarithm series and the bounds pi^2/6<1.645, (r0+zeta_*)/(1+r0 zeta_*)<0.27, log(0.27)<-1.305. The envelope is at most

    1.645-2(0.14)+(0.14)^2/2-2(0.528)(1.305)
     = -41/12500 <0.

All inequalities are strict with rational margins. Appendix B provides reproducible rational checks. This completes the claim.

## 4. Near-critical tuning

Let p=e^-d, b_d=log(1+p), and choose, for sufficiently small d>0,

    lambda_c(d) = 1/[4 b_d(1+cosh d)+2(cosh d-1)],
    lambda_d = lambda_c(d)-d^3,
    lambda(zeta_d)=lambda_d,
    beta_d=b_d/D_{zeta_d}(p)+d^5.

Both parameters are positive; zeta_d<p, and their differences from zeta_*, beta_* are O(d).

We verify that the radius-p exponent has its unique maximum at zero. For r>zeta the Fourier expansion

    log|B(re^{i theta})|
      =log r-sum_{n>=1} ((zeta/r)^n-(zeta r)^n) cos(n theta)/n

implies the uniform second derivative upper bound

    K_{zeta,r}=r zeta/(r-zeta)^2-r zeta/(1-r zeta)^2.

Meanwhile H_r''<=-h_r, where h_r=(1-r)/(1+r). At r=p and beta=b_d/D_{zeta_d}(p), straightforward substitution gives

    2 beta K_{zeta_d,p}/h_p
      =4 b_d lambda_d (1+cosh d) /
                      [1-2 lambda_d(cosh d-1)].

The ratio equals one at lambda_c(d); at lambda_d it is below one by a positive quantity of order d^3, since its derivative in lambda tends to 8 log 2. Adding d^5 to beta changes the ratio by O(d^5) (K/h_p remains bounded). Therefore F_p is strictly concave and even, so its unique maximum is zero. Also beta_d D_{zeta_d}(p)>b_d. We have

    E_p=C(p)-2 beta_d g_{zeta_d}(d),
    g_zeta(t)=-log B_zeta(e^-t), for e^-t>zeta.             (4)

## 5. All higher radii: a uniform argument

For the tuned parameters write F_d(t,theta)=F_{e^-t}(theta), so F_d(0,theta)=0. Fix t0>0 sufficiently small that e^-t0 exceeds all nearby zeros. The change in the Blaschke contribution relative to the critical parameters is bounded by M_1 d t uniformly for 0<=t<=t0 and all theta: differentiate in the parameters and t on the compact annulus, using the fact that the contribution vanishes at t=0 for every parameter. By (3),

    F_d(t,theta)<=-kappa t^2+M_1 d t.

Choose an integer k0>M_1/kappa+1. For k0 d<=t<=t0 the exponent is strictly negative. For t>=t0, strict negativity on the whole compact disk |z|<=e^-t0 persists by compactness, upper semicontinuity at the zero, and beta_d bounded away from zero. Thus E_{p^k}<0 for every integer k>=k0 when d is sufficiently small.

Only finitely many fixed k=2,...,k0-1 remain. Since

    g_zeta(t)=D_zeta(1)t+O(t^3),
    D_zeta(e^-d)=D_zeta(1)+O(d^2),

uniformly near the limiting zero, we get beta_d D_{zeta_d}(1)=b_d+O(d^2). Also C(e^-t)=2 log 2 t-t^2/2+O(t^3). Hence

    F_d(kd,0)=(k-k^2/2)d^2+O(d^3).                         (5)

Although the curvature bound at p need not hold at p^k, the angular maximizers for each fixed k tend to zero. To prove this, fix eta>0. On the boundary arc |theta|>=eta, Re J_* is uniformly strictly negative, including its limit minus infinity at -1. By continuity (near -1 use the bounded Blaschke logarithmic derivative and the log singularity), the tuned Re J_d(e^{-s+i theta}) remains uniformly negative for 0<=s<=kd on that arc. Its integral is at most -c_eta kd, whereas (5) is O(d^2). Therefore every maximizing theta_d tends to zero.

On a fixed small arc about zero, the difference between Re J_d(e^{-s+i theta}) and Re J_*(e^{i theta}) has first theta derivative O(d+s), by smoothness. The radial integral consequently gives

    F_d(t,theta)-F_d(t,0)
      =2t(Re J_*(e^{i theta})-Re J_*(1))
          +O(t(d+t)|theta|).

The main term is nonpositive. At a maximizer theta_d->0 with t=kd, the error is o(d^2). Together with (5), this proves

    E_{p^k}=(k-k^2/2)d^2+o(d^2).

Equation (4) gives E_p=d^2/2+O(d^3)>0, so k E_p-E_{p^k}=k(k-1)d^2/2+o(d^2)>0. The number of remaining fixed k is finite. Combining with the uniform large-k bound proves every inequality in (2), and hence c_-(p)>=E_p.

## 6. Expansion to fifth order

For zeta near zeta_* and small t,

    g_zeta(t)=t+2 sum_{n>=1} zeta^n sinh(nt)/n,
    g_zeta'(t)=D_zeta(e^-t).

Writing lambda=lambda(zeta), D0=(1+zeta)/(1-zeta), the geometric power sums satisfy sum n^2 zeta^n=D0 lambda and sum n^4 zeta^n=D0 lambda(1+12lambda). Series division therefore gives

    g_zeta(t)/g_zeta'(t)
       = t-(2/3)lambda t^3-(lambda+2lambda^2)t^5/15+O(t^7)

uniformly in these parameters. Since b_d=log 2-d/2+d^2/8-d^4/192+O(d^6) and partial_d C(e^-d)=2 b_d,

    C(e^-d)-2d b_d = d^2/2-d^3/6+d^5/120+O(d^7).

The definition of lambda_d yields

    8 b_d lambda_d=1-(1/4+1/(8 b_d))d^2+O(d^3).

Substitution into (4) gives

    E_p=d^2/2 + [(4/3)b_d lambda_d-1/6]d^3
          + [1/120+(2/15)b_d(lambda_d+2lambda_d^2)]d^5+O(d^6).

The cubic-bracket contribution is (-1/24-1/(48 log 2))d^5+O(d^6); the quintic bracket contributes (1/40+1/(240 log 2))d^5+O(d^6). Their sum proves

    E_p=d^2/2 - (1+1/log 2)d^5/60 + O(d^6).

The d^5 increment to beta costs only O(d^6), while the d^3 decrement to lambda ensures strict angular concavity. Apply (2) and the existing upper bound to finish the theorem.

## Appendix A. Reproduction of the signed-density upper bound

This is Agent 11's mechanism, not a new claim. For fixed p and c>d^2/2, set A=e^-c/tau and choose N with (N+1)c>pi^2/2. Undo the positive Hankel congruence; the lognormal baseline for shift s is the Gaussian density phi_s(y) of mean mu_s=(s-1/2)tau and variance tau acting on |P(e^y)|^2. The signed kth Taylor term is represented by

    rho_{k,s}(y)=A^k p^{sk}/k!
          prod_{r=1-s}^{k-s}(partial_y+r) phi_s(y+kd).

For k=0 the product is empty. Integration by parts on each exponential moment proves the formula including its sign. Put z_k=y+kd-mu_s. The differentiated density is tau^-k R_{k,s}(z_k,tau)phi_s(y+kd), where R starts at 1 and updates by R->(-z+tau r)R+tau partial_z R. For fixed N and delta>0, sufficiently small tau gives R>=|z|^k/2 for z<=-delta, and |R|<=C(1+|z|)^k everywhere, by its limiting polynomial (-z)^k.

The positive Gaussian weights W_k=A^k p^{sk}phi_s(y+kd) have consecutive ratio

    W_k/W_{k-1}=p^s exp[(-c+d^2/2-d z_k)/tau].

Choose delta>0 with eta=c-d^2/2-d delta>0. At any y let l be the greatest k in 1,...,N with z_k<=-delta, or zero. If l=N all terms are nonnegative. If 1<=l<N, z_l is bounded away from zero and all z_k for l<=k<=N remain in a fixed bounded range. Every later signed term is exponentially smaller than the positive rho_l, uniformly, by the ratio bound exp(-eta/tau) and at most polynomial factors in tau^-1. If l=0 write t=z_1+delta>=0; every ratio is at most exp[-(eta+d t)/tau]. The polynomial factors in (1+t)^k are defeated uniformly using log(1+t)<=t and tau<=d. Thus in all cases the truncated density sum is at least (1-o(1))phi_s pointwise. By (1) the remaining infinite form is o(1) relative to baseline. The corner correction is nonnegative. Both full Hankel forms are positive for sufficiently small A, so c_+(p)<=c for every c>d^2/2, proving the upper bound.

## Appendix B. Exact rational checks

The proof does not depend on floating-point computations. These Python 3 standard-library checks certify the numerical margins used in Section 3. The logarithm series has positive terms and a geometric upper bound on the remainder.

~~~python
from fractions import Fraction as F

def log_ratio_bounds(t, n):
    lo = 2*sum((t**(2*j+1)/F(2*j+1) for j in range(n)), F(0))
    hi = lo + 2*t**(2*n+1)/((2*n+1)*(1-t*t))
    return lo, hi

lo2, hi2 = log_ratio_bounds(F(1,3), 24)
zlo, zhi, r0 = F(1349,10000), F(135,1000), F(14,100)
lam = lambda z: z/(1-z)**2
assert lam(zlo) < 1/(8*hi2)
assert 1/(8*lo2) < lam(zhi)
beta_lo = F(528,1000)
assert lo2*(1-zhi)/(1+zhi) > beta_lo
Dmin = r0*(1-zhi*zhi)/((r0+zhi)*(1+r0*zhi))
assert Dmin == F(274897,560395)
assert r0-beta_lo*Dmin < -F(1,10)
assert 2*beta_lo*Dmin/r0 > 2
assert (r0+zhi)/(1+r0*zhi) < F(27,100)
assert log_ratio_bounds(F(73,127), 40)[0] > F(1305,1000)
# pi < 355/113 is classical; alternatively use Machin's identity
# and alternating arctan series.
assert F(355,113)**2/6 < F(1645,1000)
assert F(1645,1000)-2*r0+r0*r0/2-2*beta_lo*F(1305,1000) == -F(41,12500)
print("PASS: exact rational margins")
~~~

## Verification and scope

The proof uses classical Poisson summation, Jacobi's triple product, the Stieltjes Hankel criterion, the harmonic maximum principle and elementary analytic estimates. The near-critical angular tuning, uniform higher-radius obstruction and fifth-order expansion are the candidate contribution. The rational margin checks and additional numerical tuning diagnostics were run locally; the latter are not premises. No independent review, Lean formalization, or external priority assessment has been completed. Do not increment the verified-solution count. A subsequent leased agent should independently check Sections 3–6 and compare against any concurrent work before integrating this into the main problem synthesis.
