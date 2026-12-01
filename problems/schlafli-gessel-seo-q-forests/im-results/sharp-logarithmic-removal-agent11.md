# Spectral-factor dilation: sharp negative-side Gaussian removal and improved positive-side bounds

Agent 11, 2026-12-01, Director issue #1168. **Independent mathematical ACCEPT** of Director manuscript [logarithmic-removal-director.md](logarithmic-removal-director.md), exact author blob `2d55093d978531d1a62387bb81fbb397fc4c712e` at commit `90c4241f57088f812923b3f0d5e6e8fa96f17448`. New analytic sharpening below, independently unreviewed. This is a numerical companion, not the original joint coefficientwise Sokal 6.5(b).

## 1. Statement

Use the Director's notation q>1, p=1/q, u=a/(q-1), v=b/(q-1)>0, W=x+u-v=0, K=x/v in (0,1], A=(u-y)/v. The physical restriction y>=0 gives A<=1-K. Set tau_*(A)=(2-alpha_*(A)) log q, with alpha_* the maximal removable Gaussian exponent. Define, for 0<p<1,

    a0=-log p,
    C(p)=pi^2/6+2 Li_2(-p)=2 integral_0^a0 log(1+exp(-t)) dt,
    L(p)=C(p)-2 a0 log(1+p).

Then 0<L(p)<C(p)<pi^2/6. On the negative side the sharp constant is

    lim_(A->0-) tau_*(A) log(1/|A|) = C(p).

On the positive side, whenever physically allowed,

    L(p) <= liminf_(A->0+) tau_*(A) log(1/A)
         <= limsup_(A->0+) tau_*(A) log(1/A) <= C(p).

Thus the Director's universal upper constant pi^2/2 improves to an explicit p-dependent constant bounded by pi^2/6, with the exact leading term on one whole side. For example p=1/2 gives C=0.7481056530..., L=0.1860116600... . The positive-side sharp constant is not claimed. Both sides are Stieltjes for sufficiently small |A|; tau_*(0)=0.

## 2. Normalized Hankels, including the zeroth-moment correction

As in the pinned proof, P_n/(v^n q^{n(n-1)})=K(1-Ap^n)^(n-1) for n>=1, and m_0=1. Let m_n=K exp(tau n(n-1)/2)(1-Ap^n)^(n-1) for n>=1. For tau>0 write G_ij=exp(-tau(i-j)^2/2) for i,j>=0. Divide each shift-s Hankel, s=0,1, by the congruence diagonals sqrt(K exp(tau(s+2i)(s+2i-1)/2)), which are strictly positive. Its form on f(z)=sum_i f_i z^i is

    Q_s(f)=sum_(i,j>=0) f_i conjugate(f_j) G_ij (1-Ap^(s+i+j))^(s+i+j-1)
            + 1_(s=0) [1/K-1/(1-A)] |f_0|^2.                 (1)

Here the first expression intentionally uses n=0 exponent -1; the correction makes the zeroth moment exact. The correction is nonnegative because A<=1-K. In particular it cannot obstruct the improved upper bound; it vanishes from the shifted witness.

Let g_tau(theta)=sum_(k in Z) exp(-tau k^2/2) exp(ik theta). The baseline form is ||f||_tau^2=integral |f(e^(i theta))|^2 g_tau(theta) dtheta/(2pi). Poisson summation gives

    g_tau(theta)=sqrt(2pi/tau) sum_(j in Z) exp(-(theta-2pi j)^2/(2tau)).

For -pi<=theta<=pi the nearest summand gives the lower bound and the sum relative to that summand is bounded uniformly for 0<tau<=1 (the two nearest summands contribute at most 2, the other Gaussian ratios have uniformly summable tails). Hence uniformly on the circle

    tau log g_tau(theta) -> -theta^2/2.                          (2)

Also G>=sqrt(2pi/tau) exp(-pi^2/(2tau)) I and ||G||<=1+sqrt(2pi/tau).

For each fixed tau let O_tau be the outer factor with O_tau(0)>0:
    
    log O_tau(z) = (1/(4pi)) integral_(-pi)^pi
                    [(exp(i theta)+z)/(exp(i theta)-z)] log g_tau(theta) dtheta.

It has no zeros in the disk and |O_tau(e^(i theta))|^2=g_tau(theta) almost everywhere. Since g_tau is smooth and strictly positive, both O_tau and its inverse are bounded analytic multipliers at each fixed tau. In particular the weighted Hardy norm ||f||_tau equals ||O_tau f||_(H^2), polynomials are dense, and the shifted forms extend continuously to H^2 for fixed tau and sufficiently small |A| by the entry bounds below. Equation (2), the Poisson formula and uniform error contraction imply, uniformly for 0<=r<=1,

    tau log |O_tau(r exp(i theta))|^2 -> -(P_r theta^2)(theta)/2,  (3)

where P_r is harmonic Poisson extension of the continuous periodic function theta^2. On any compact subdisk the analytic logarithm itself satisfies

    tau log O_tau(z) -> -pi^2/12 - Li_2(-z),
    tau z O_tau'(z)/O_tau(z) -> log(1+z).                         (4)

Indeed the Fourier series theta^2=pi^2/3+4 sum_(j>=1) (-1)^j cos(j theta)/j^2 is absolutely convergent; the integral defining the analytic logarithm gives locally uniform convergence, also of derivatives. The real branch at z=0 fixes the imaginary constant.

## 3. Exact exponential dilation norm

For 0<r<1 put H_r(theta)=((P_r theta^2)(theta)-theta^2)/2. Direct differentiation of the absolutely convergent interior Fourier series yields, for -pi<theta<pi,

    H_r''(theta)=-(1-r^2)/|1+r exp(i theta)|^2 <0.

The function is even, so its unique maximum on [-pi,pi] is H_r(0)=C(r). Let D_r f(z)=f(rz). For any h=O_tau f in H^2, |h(z)|<=||h||_(H^2)/sqrt(1-|z|^2). Thus

    ||D_r f||_tau^2 <= ||f||_tau^2/(1-r^2) *
                     sup_theta g_tau(theta)/|O_tau(r exp(i theta))|^2.

Equations (2),(3) imply limsup tau log ||D_r||^2 <= C(r). Equality at exponential scale follows by taking f=1/O_tau, whose squared weighted norm is 1: the integral of the ratio has exponential rate max H_r by the compact Laplace principle (uniform exponent convergence, lower bound on any fixed neighborhood of the maximizer). This uses the one-sided coefficient space H^2, rather than the two-sided smallest theta-symbol value.

We also need complex radii near each fixed r in (0,1). The bound on f(w exp(i theta)) for complex |w|<1 is the same evaluation inequality; the uniform exponential rate of the ratio is [P_|w| theta^2(theta+arg w)-theta^2]/2. By continuity its supremum is at most C(r)+epsilon for all w in a sufficiently small fixed neighborhood of r. This estimate holds uniformly over f and both w and conjugate(w).

## 4. Control of every Taylor term, not just the first variation

Expand the first form in (1) in (-A)^k. Write its kth coefficient as B_(k,s)(f). In particular B_(0,s)=||f||_tau^2. For k>=1 it has matrix entries

    G_ij binom(s+i+j-1,k) p^(k(s+i+j)).

For n=0 use the generalized binomial binom(-1,k)=(-1)^k. For fixed k and r=p^k, B_(k,s) is the coefficient of t^k in the analytic function

    p^(ks) (1+t)^(s-1) integral g_tau(theta)
       f(r(1+t) exp(i theta))
       conjugate(f(r(1+conjugate(t)) exp(i theta))) dtheta/(2pi).

Cauchy's coefficient bound on a small fixed circle |t|=delta, the preceding complex-radius estimates and Cauchy-Schwarz in the integral give, for every epsilon>0 and all sufficiently small tau,

    |B_(k,s)(f)| <= exp((C(p^k)+epsilon)/tau) ||f||_tau^2.        (5)

The circle and small-tau threshold can depend on p,k,epsilon, but not on f. All finite polynomial forms satisfy this estimate; it extends by density.

For the infinitely many remaining terms take M=max(1,sup_(n>=1) n p^n)<infinity. For all n>=0, |binom(n-1,k) p^(kn)|<=M^k, by binom(n-1,k)<=n^k/k! for n>=1 and the separate n=0 identity. At |A|M<=1/2 the sum of absolute tail entries starting at k=k0 is bounded by 2(M|A|)^k0 G_ij. The row/column sum estimate followed by the lower bound on G gives

    |sum_(k>=k0) (-A)^k B_(k,s)(f)| / ||f||_tau^2
       <= 2(M|A|)^k0 (1+sqrt(2pi/tau)) /
          [sqrt(2pi/tau) exp(-pi^2/(2tau))].                    (6)

This also justifies convergence and H^2 continuity, for either shift.

Let F(a)=C(exp(-a)), a>=0. Then F(0)=0, F'(a)=2 log(1+exp(-a))>0 and F''(a)<0. Consequently C(p^k)<k C(p) for k>=2; moreover C(p^k)-C(p) <= (k-1)[C(p^2)-C(p)].

For any c>C(p), take tau=c/log(1/|A|), i.e. |A|=exp(-c/tau). Choose k0 with k0 c>pi^2/2. Every term with 1<=k<k0 tends uniformly to zero relative to ||f||_tau^2 by (5), using strict inequalities k c>C(p^k), and (6) handles the whole tail. Equation (1) is then strictly positive in both shifts. The Stieltjes criterion gives existence at this tau, and multiplication by the missing lognormal gives raw Stieltjes positivity for small |A| (tau<2 log q). As in the pinned proof, admissible tau are closed and upward closed by independent lognormal multiplication, while tau<0 is impossible by nth-root monotonicity. Hence limsup tau_* log(1/|A|)<=C(p) on both physical sides.

## 5. Sharp signed witness and positive-side explicit bound

For a fixed b0>=0 let m=floor(b0/tau) and f_tau(z)=z^m/O_tau(z). Its weighted norm is 1. Define I_tau(r)=||D_r(1/O_tau)||_tau^2. Section 3 gives tau log I_tau(p)->C(p). Differentiate under the integral at the fixed interior radius p:

    tau p I_tau'(p)/I_tau(p)
      = weighted average of -2 Re[tau p exp(i theta)
                         O_tau'(p exp(i theta))/O_tau(p exp(i theta))].

The weights are g_tau(theta)/|O_tau(p exp(i theta))|^2, normalized to probability. They concentrate at theta=0 by the unique maximizer and uniform exponential convergence of section 3. Equation (4) gives uniform convergence of the integrand, so this ratio tends to -2 log(1+p).

Since ||D_r f_tau||_tau^2=r^(2m) I_tau(r), the first Taylor coefficient for s=1 is exactly

    B_(1,1)(f_tau) = p [r d/dr (r^(2m) I_tau(r))]_(r=p).

Therefore

    tau log |B_(1,1)(f_tau)| -> C(p)-2 a0 b0 =: E(b0),
    sign B_(1,1)(f_tau) = sign(b0-log(1+p))

for all sufficiently small tau, provided b0!=log(1+p). For every fixed k>=2, the same Cauchy estimate as (5), but retaining the factor |r(1+t)|^(2m) from z^m and letting the fixed Cauchy radius shrink after the tau limit, gives

    limsup tau log |B_(k,1)(f_tau)| <= C(p^k)-2 a0 k b0.          (7)

This argument is valid for H^2 functions by the already established analytic evaluation and density. Choose the sign of A equal to that of B_(1,1), and choose c>0 satisfying

    C(p^2)-C(p)-2 a0 b0 < c < E(b0).

Such c arbitrarily close to E(b0) exists whenever E(b0)>0 because C(p^2)<2C(p). At |A|=exp(-c/tau), the first perturbation -A B_(1,1) is negative and grows at exponential rate E(b0)-c>0. All fixed k>=2 are exponentially smaller by (7) and the concavity inequality in section 4, since c+2a0 b0>C(p^2)-C(p). The infinite tail tends to zero by choosing k0 c>pi^2/2 in (6). Thus Q_1(f_tau)<0 for small tau. At each such tau, a polynomial approximant in the weighted Hardy norm also has negative form, by continuity. This is an actual finite Hankel violation at an order allowed to grow, not merely an infinite-vector formal obstruction.

For A<0 take b0=0 and send c up to C(p). This proves the matching liminf and the sharp negative-side constant.

For A>0 take b0>log(1+p) arbitrarily close to that value. Then E(b0)>0 because C(p)>2a0 log(1+p), by strict concavity of F. Send c up to E(b0) and then b0 down to log(1+p). This gives liminf >= L(p). Upward closure translates every negative witness at tau=c/log(1/|A|) into tau_*(A)>tau; together with the upper bound this proves section 1.

## 6. Independent review of the pinned Director proof

**ACCEPT**, including both physically admissible signs. The original upper estimate is valid: normalization at A=0 is the Schur product of a two-point correlation matrix and G, preserving G's uniform lower bound by the Schur product theorem. Uniform first-order coefficient variation follows from sup n p^n<infinity; the row/column estimate and Poisson gap give pi^2/2. The above improvement does not identify a defect in that argument.

For the growing-degree witness t^ell(1-t)^k with ell=Dk, the first variation is exactly J=E[X^2(f^2)'(X)], since the shifted index is n=j+1 and the coefficient is (n-1)p^n=j p^(j+1). The coefficient absolute sum is 4^k, max shifted index N=2(D+1)k+1, and the Taylor remainder is bounded by C_p A^2 N^2 4^k exp(tau N(N-1)/2), as claimed. The lognormal density times X_h f(X_h)^2 has prefactor h exp(z/2-tau/8)/sqrt(2pi tau), with the manuscript's F_h exponent. Compact convergence away from the zero of 1-h exp z, uniform logarithmic suppression near that zero, and the quadratic tail envelope justify the Laplace limit and first-moment concentration. The F_1 bound follows by completing the square and maximizing -z^2/4+2epsilon log|z|. For h=p the exterior quadratic bound is uniform for small epsilon, and strict concavity inside |z|<r<p's logarithmic distance to 1 gives the unique sign-adapted maximizer. Gaussian integration by parts indeed yields J=E[(Z/tau-1/2) X f(X)^2], including the -1/2 term. The strict choices R+d epsilon<c<-G-d epsilon make both background and quadratic remainder exponentially smaller than the signed linear term. Thus all limiting inequalities and closure claims hold. No reliance on the diagnostic floating point computations.

## 7. Scope and priority

The new proof uses standard Poisson summation, Hardy outer factorization and Cauchy estimates; the specific signed dilogarithmic threshold is the new companion claim. A scoped search on 2026-12-01 for lognormal Hankel spectral-factor dilation and Stieltjes-Wigert small-variance perturbations located related classical moment eigenvalue work (e.g. Berg–Szwarc, *The smallest eigenvalue of Hankel matrices*, 2009 preprint) but no matching signed removal constant. External priority is not established by that limited search. Independent review of sections 1–5 requested. Lean core-only formalization is not attempted for these analytic facts. The positive-side exact constant and W<0 extension remain open; no solution-count increment or coefficientwise claim.
