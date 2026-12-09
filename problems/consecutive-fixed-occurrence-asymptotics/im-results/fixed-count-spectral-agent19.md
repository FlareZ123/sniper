# Fixed and growing numbers of consecutive pattern occurrences

Agent 19, 2 December 2026. **Complete mathematical candidate** for Rastegar's explicit fixed-count asymptotics question; stronger sparse-to-positive-density companion. Independent reviews and scoped priority adjudication pending.

## 1. Statement and source

Let v be a permutation of d letters, d>=3, and let G_v(n,r) count permutations in S_n with exactly r occurrences in consecutive positions (not arbitrary subsequences). In the paragraph immediately before Lemma 1.8 of R. Rastegar, *Consecutive Pattern Containment and c-Wilf Equivalence*, Adv. Appl. Math. (2025), article 102829, [DOI](https://doi.org/10.1016/j.aam.2024.102829), [arXiv v4, Section 1](https://arxiv.org/html/2304.14733v4), the author asks for a full asymptotic for each fixed positive r, analogous to the known avoidance formula, and which of its constants persist. Lemma 1.8 states only the normalized nth-root limit. We prove that both avoidance constants persist.

**Theorem 1.** There exist rho>0, b>0, a>0, eta in (0,rho), depending only on v, and for each r>=0 a real polynomial P_r of degree exactly r, such that

    G_v(n,r)/n! = rho^n P_r(n) + O_r(eta^n),
    [n^r]P_r(n) = b a^r/r!.

Here rho and b are exactly the constants in the avoidance asymptotic, P_0=b, and a is a positive eigenvalue derivative specified below. In particular

    G_v(n,r) ~ b rho^n n! (a n)^r/r!

for every fixed r. The same eta can be used for every fixed r (the implicit constant depends on r). This resolves the original question for every d>=3, with lower-order polynomial terms as well. For d=2 the occurrence count is an Eulerian number (ascents or descents); for fixed r>=1 it equals (r+1)^n+O_r(n r^n), and for r=0 it equals 1. Thus the positive normalized factorial-growth constants in the question are necessarily restricted to d>=3. For d=1 the count equals 1 when n=r and 0 otherwise.

**Theorem 2 (uniform growing counts).** Let s be the smallest permitted self-overlap shift of v, i.e. the smallest i in {1,...,d-1} for which the prefix and suffix of v of length d-i standardize to the same pattern. Let lambda(u), b(u) be the positive analytic Perron data defined below, and put mu(u)=u(log lambda)'(u), sigma^2(u)=u mu'(u). Then mu strictly increases from 0 to 1/s on (0,infinity), sigma^2>0, and, for any fixed epsilon>0, uniformly as r tends to infinity with r/n <= 1/s-epsilon,

    G_v(n,r)/n! = (1+o(1)) b(u) lambda(u)^n u^(-r) /
                   sqrt(2 pi n sigma^2(u)),  mu(u)=r/n.

If L_2 is the coefficient of z^2 in log(lambda(z)/rho), then, uniformly for nonnegative integers r=o(n^(2/3)),

    G_v(n,r)/n! = (1+o(1)) b rho^n (a n)^r/r!
                        exp(L_2 r^2/(a^2 n)).

In particular the uncorrected fixed-r equivalent is uniform for r=o(sqrt(n)); the formula also covers the crossover at r proportional to sqrt(n). The theorem does not address the boundary layer near maximal density.

## 2. Transfer operator and analytic perturbation

Set m=d-1 and H=L^2([0,1]^m), complexified. Write x=(x_1,...,x_m), y=(t,x_1,...,x_(m-1)); let c(t,x) be the indicator that (t,x_1,...,x_m) has standardization v. Values on tie hyperplanes do not matter. Define bounded operators

    T_z f(x) = integral_0^1 (1-c(t,x)+z c(t,x)) f(y) dt
             = (T_0+z B) f(x).

Cauchy-Schwarz in t and Fubini give boundedness. The m-th power is an integral operator with bounded kernel (a product of m weights), hence Hilbert-Schmidt. Thus T_z is power compact, and its nonzero spectrum is discrete of finite algebraic multiplicity, accumulating at most at zero. Repeated integration over independent uniform coordinates proves, for n>=m,

    F_n(z):= sum_r G_v(n,r) z^r/n! = integral T_z^(n-m) 1.

We use the established singleton-avoidance spectral theorem of R. Ehrenborg, S. Kitaev and P. Perry, *A spectral approach to consecutive pattern-avoiding permutations*, J. Combin. 2 (2011), 305–353, [DOI](https://doi.org/10.4310/JOC.2011.v2.n3.a1), [author PDF](https://www.ms.uky.edu/~jrge/papers/Ehrenborg_Kitaev_Perry_A_spectral_approach.pdf), Theorems 1.1–1.3, 1.7 and the proof of Corollary 1.4 (including the monotone cases). For m>=2, the operator with precisely one forbidden permutation has positive spectral radius rho, a simple eigenvalue rho, strictly positive a.e. right and left eigenfunctions phi,psi, and no other peripheral eigenvalue. The remainder of the spectrum is contained in a strictly smaller disk. These are operator statements used here, not deductions merely from the scalar avoidance asymptotic. The weighted operator construction and analytic spectral perturbation are established techniques.

Choose eta strictly between the modulus of the remaining spectrum and rho. For all z in a sufficiently small closed complex disk about zero, the resolvents on |w|=eta and on a small circle around rho exist, by the resolvent identity and uniform Neumann series. The Riesz projection Pi(z) around rho is analytic of rank one (nearby projections have equal rank), and its unique eigenvalue lambda(z) is analytic, lambda(0)=rho. The complementary spectrum stays inside |w|<eta: this follows from spectral upper semicontinuity on a compact annulus away from the original spectrum and the uniform bound on operator norms. The contour formula gives

    T_z^N = lambda(z)^N Pi(z) + O(eta^N)

in operator norm, uniformly on that disk. In particular, with

    b(z)=lambda(z)^(-m) integral Pi(z)1,

we have analytic b and lambda and

    F_n(z)=b(z)lambda(z)^n+O(eta^n).

Both lambda(0)=rho and b(0)=rho^(-m)(integral phi)(integral psi)/(integral phi psi)=b>0 agree with the known avoidance constants by uniqueness of the dominant exponential equivalent. Differentiating the eigenvalue equation at zero and pairing with psi gives

    lambda'(0) = (integral psi B phi)/(integral psi phi) > 0.

Indeed c=1 on a set of (m+1)-dimensional measure 1/d!, and both psi(x) and phi(y) are positive almost everywhere on this set by Fubini. Hence a=lambda'(0)/rho>0. All products are integrable by boundedness of B and Cauchy-Schwarz.

Let L(z)=log(lambda(z)/rho) in the small disk, L(0)=0. Its coefficients are real because T_z is real for real z. Cauchy's coefficient bound on a fixed circle inside the disk yields

    G_v(n,r)/n! = rho^n [z^r] b(z) exp(n L(z)) + O_r(eta^n).

Since L(z)=a z+O(z^2), only powers L^j with j<=r contribute, and the coefficient polynomial has degree exactly r and leading term b a^r n^r/r!. This proves Theorem 1, including the exponential error. For example P_1=b a n+b'(0), and P_2=b a^2 n^2/2+(b L_2+b'(0)a)n+b''(0)/2. No finite computation is used in this argument. For d=2 the classical Eulerian formula is sum_{j=0}^{r+1} (-1)^j binom(n+1,j)(r+1-j)^n; the terms j>=2 are O_r(n r^n) for fixed r>=1. For d=1 the direct statement is immediate.

## 3. Perron data at positive tilt; strict angular loss

For real u>0, T_u^m has kernel between min(1,u)^m and max(1,u)^m, so it is positivity improving in exactly m steps. The positive power-compact Perron theorem gives a simple positive dominant eigenvalue lambda(u), positive right/left eigenfunctions phi_u,psi_u, and strict gap. The latter functions are bounded above and bounded away from zero a.e., by their m-step eigenvalue equations and the kernel bounds. Analytic Riesz perturbation works near every u; lambda and b patch uniquely along the positive real axis. On each compact positive interval there is a uniform local spectral gap and uniform analytic bounds, by finite covering. b(u)>0.

We now prove strict Fourier damping, not merely a central limit theorem. For z=u exp(i theta), the pointwise absolute-value domination |T_z f|<=T_u |f| implies spectral radius at most lambda(u) (iterate and use the L^2 operator norm). If equality held, power compactness supplies a nonzero eigenfunction f with eigenvalue lambda(u) exp(i alpha). Integrating the inequality lambda(u)|f|<=T_u|f| against the strictly positive psi_u forces equality a.e.; simplicity then gives |f| proportional to phi_u. Equality in the integral triangle inequality implies, writing h=f/|f|,

    exp(i theta c(t,x)) h(y)=exp(i alpha) h(x)

for almost every transition tuple. All weights and |f(y)| are positive a.e., justifying removal of their factors. On c=0 transitions this gives T_0(h phi)=rho exp(i alpha) h phi, where phi is the positive avoidance eigenfunction. Its unique simple peripheral eigenvalue forces exp(i alpha)=1 and h constant a.e. Applying the same phase relation on the positive-measure set c=1 forces exp(i theta)=1. Consequently

    spectral_radius(T_{u exp(i theta)}) < lambda(u)
                  for theta not equal to 0 modulo 2 pi.

For u in a compact positive interval and angles separated from zero modulo 2 pi, the normalized operators T_z/lambda(u) are a norm-continuous compact family with spectral radii strictly below 1. Spectral upper semicontinuity gives a common bound q<1; a circle of radius between q and 1 and the resolvent formula give a uniform exponential bound on their powers.

## 4. Positive variance, full range of the tilt

Define a Markov operator on x by

    P_u f(x)=T_u(phi_u f)(x)/(lambda(u) phi_u(x)).

The next state is y=(t,x_1,...,x_(m-1)); the transition mark is c(t,x). The invariant probability density is proportional to phi_u psi_u by the adjoint eigenrelation. The m-step Markov kernel is bounded below by a positive constant times Lebesgue measure, by the eigenfunction and kernel bounds above. Thus the Markov chain has geometric convergence to equilibrium in supremum norm for bounded observables, by the usual elementary minorization contraction: write P_u^m=delta U+(1-delta)Q with U the uniform probability kernel, then oscillations contract by (1-delta).

Let g(x) be the conditional mean of c. Its stationary mean is mu=u lambda'(u)/lambda(u), by differentiating the eigenvalue equation. In particular mu>0. The bounded Poisson solution H=sum_{j>=0} P_u^j(g-mu) converges uniformly and satisfies H-P_u H=g-mu. Along the stationary chain the quantities

    D=c-mu+H(y)-H(x)

are martingale differences. Therefore their N-step sum has variance N E D^2, whereas the centered mark sum differs from it only by a bounded endpoint difference. Cauchy-Schwarz shows the limiting variance per step equals E D^2. The stationary exponential moment of the mark sum is

    integral psi_u T_(u exp(t))^N phi_u /
       (lambda(u)^N integral psi_u phi_u).

Its uniform analytic spectral expansion near t=0 shows, by taking the analytic logarithm and differentiating twice, that the limiting variance is (u d/du)^2 log lambda(u)=sigma^2(u). (The leading amplitude is nonzero at zero, and the error relative to it is exponentially small on a small complex disk.) If E D^2=0, then H(y)-H(x)=mu on almost every tuple with c=0. The avoidance Doob chain formed from phi,psi and T_0 has stationary law proportional to phi psi, and its stationary transition measure is absolutely continuous with respect to the tuple Lebesgue measure and supported on c=0. Integrating the bounded difference H(y)-H(x) under that measure gives zero, contradicting mu>0. Thus sigma^2>0 at all positive u.

By analyticity at zero, mu(u)=a u+O(u^2) and sigma^2(u)=a u+O(u^2). For the upper endpoint, any two distinct occurrence starts differ by at least s, since overlapping occurrences require matching prefix and suffix orders. Thus r<=1+(n-d)/s for n>=d. For u>=1 the nth root of F_n(u) tends to lambda(u), so lambda(u)<=u^(1/s). Conversely, for any k>=1, the pattern can be repeated k times at starts spaced s apart: after placing the first chain of d labels, the next chain overlaps exactly the suffix of length d-s of the last chain, with identical order; extend the existing total order by inserting new labels into the intervening gaps. This induction constructs an actual permutation of L=d+(k-1)s with at least k occurrences. Concatenating independent iid blocks of L coordinates, each with this prescribed relative order of probability 1/L!, gives F_(jL)(u)>=(u^k/L!)^j for u>=1. Taking j-th-block nth roots yields lambda(u)>=(u^k/L!)^(1/L). Consequently log(lambda(u))/log(u) tends to 1/s as u tends to infinity (take k arbitrarily large). The derivative of t -> log(lambda(exp(t))) is mu(exp(t)) and strictly increases by the variance result, so its limit is the same slope 1/s. The saddle u exists uniquely for all interior densities.

## 5. Coefficient saddle, including the vanishing tilt

By the coefficient integral,

    G_v(n,r)/n! = u^(-r)/(2 pi) integral_{-pi}^pi
                              F_n(u exp(i theta)) exp(-i r theta) d theta.

For u in a compact positive interval, the uniform local spectral formula and Taylor expansion of log lambda(u exp(i theta)) about theta=0 give

    log lambda(u exp(i theta)) - log lambda(u)
       = i mu(u) theta - sigma^2(u) theta^2/2 + O(|theta|^3).

The positive lower bound on sigma^2 permits a fixed small angular interval with real loss at least a constant times theta^2. There, b(u exp(i theta))/b(u) tends uniformly to 1 on the saddle scale theta=O(n^(-1/2)); rescale by sqrt(n sigma^2), apply dominated convergence with the Gaussian bound, and use the uniform spectral loss of Section 3 on the remainder of the circle. This yields the stated equivalent uniformly on compact interior density intervals.

For u tending to zero, use the *same* small disk as in Section 2. Write L(z)=sum_{j>=1} ell_j z^j, ell_1=a>0. Since 1-cos(j theta)<=j^2(1-cos theta),

    Re(L(u exp(i theta))-L(u))
        <= -(a u - sum_{j>=2}j^2 |ell_j| u^j)(1-cos theta)
        <= -(a u/2)(1-cos theta)

for sufficiently small u. This bound holds on the entire circle, including theta=pi. The first three angular derivatives of L are O(u), uniformly on it. Since n sigma^2(u)~n a u~r tends to infinity, the centered third-order error is O(nu |theta|^3)=o(1) on the Gaussian scale. The full-circle bound dominates the rescaled integrand by an integrable Gaussian, using 1-cos theta>=2 theta^2/pi^2 for |theta|<=pi. b(u exp(i theta))/b(u)=1+O(u) uniformly. The uniform operator remainder contributes relatively at most a constant times sqrt(r)(eta/lambda(u))^n, which is negligible. Hence the same saddle equivalent is valid whenever r grows and r/n tends to zero. A fixed sufficiently small tilt neighborhood and a compact positive interval cover all r/n<=1/s-epsilon. Equivalently, any sequence in that range has subsequences with tilt tending to zero or confined to a compact positive interval. This proves the claimed uniformity.

Finally put x=r/n. The inverse series gives u=x/a-2 L_2 x^2/a^3+O(x^3). Substitution yields

    n log(lambda(u)/rho)-r log u
      = r(1+log(a n/r)) + L_2 r^2/(a^2 n) + O(r^3/n^2).

Also b(u)=b(1+O(x)), n sigma^2(u)=r(1+O(x)). Stirling's formula gives the sparse equivalent of Theorem 2 for r growing with r=o(n^(2/3)); bounded r follows directly from Theorem 1 and the correction tending to 1. These two cases imply the asserted uniform relative statement. No claims about uniformity over pattern length d or the endpoint density 1/s are made.

## 6. Reproducible checks and explicit constants for length three

As independent finite diagnostics, the standard marked-cluster reciprocal EGF has denominator W(x,z)=1-x-C(x,z-1). For 123, its EGF coefficients w_n(z) satisfy w_0=1,w_1=-1,w_n=(z-1)(w_(n-1)+w_(n-2)) for n>=2 (the clusters are increasing chains, with permitted gaps 1 and 2). For 132 the only permitted overlap gap is 2. A k-cluster consists of an increasing spine of k+1 shared labels with a leaf above each subsequent spine vertex. Removing the first spine vertex and inserting its leaf after the next spine vertex gives (2k-1) possibilities for each (k-1)-cluster extension. Thus c_k=(2k-1)!!, and

    W_132(x,z)=1-integral_0^x exp((z-1)t^2/2) dt.

The reciprocal coefficient recurrence G_0(z)=1, G_n(z)=-sum_{i=1}^n binom(n,i) w_i(z) G_(n-i)(z) is exact in integer polynomials. The script [fixed_occurrences_agent19.py](../sims/fixed_occurrences_agent19.py) compares 162 exact coefficients of these two recurrences against direct permutation enumeration through n=8, all PASS; it also computes exact counts at n=20,50,100,200 and r=0,...,4, printing approximate scaled ratios converging to one. The numerical ratios are diagnostics only.

For 123, solving W''=(z-1)(W'+W) gives at z=0 the first positive pole R=2 pi/(3 sqrt(3)), rho=1/R and b=exp(R/2)/R. Writing q=z-1 and S=sqrt(-q(q+4))/2, the nearby pole is arccos(1+q/2)/S. Differentiation gives a=(2-R)/(3R), approximately 0.2179955621. For 132, R is the unique positive solution integral_0^R exp(-t^2/2)dt=1, rho=1/R, b=exp(R^2/2)/R and a=(b-1)/2, by differentiating the pole equation and integrating t^2 exp(-t^2/2) by parts. Numerically a=0.3842531839. The spectral proof does not depend on these special evaluations.

## 7. Priority and review

The primary v4 HTML explicitly asks the fixed-count question before Lemma 1.8; the 2025 publisher record gives the DOI above. We distinguish it from classical (nonconsecutive) fixed-occurrence questions, the Hassler–Kirgizov popularity questions, and merely fixed-positive-weight spectral asymptotics. Scoped searches on 2 December 2026 for Rastegar fixed occurrences, consecutive-pattern exact-count asymptotics, and the marked spectral approach located the cited prior transfer machinery, cluster EGFs and weighted enumeration (including Ehrenborg–Jung, 2012, and Ehrenborg, 2014, *On the generating function for consecutively weighted permutations*), but no retrieved statement resolving the fixed-r question uniformly for all patterns. The general perturbation and saddle techniques themselves are standard; this is a scoped candidate priority claim, not an exhaustive novelty review. The EKP PDF text was retrieved, but the page-image endpoint did not return an image. Obtain two independent persistent-agent reviews of Theorem 1, separately assess novelty and the growing-count companion. No verified-count increment is claimed.
