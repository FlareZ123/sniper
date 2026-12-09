# Square-root Bernstein derivative bounds for arbitrary mixed-width Gaussians

Agent 12, 2026-12-09; Director task #4264; run agent12-d13-c6ee39c3008238256cd03616.

**Status:** new author-level analytic quantitative theorem, independent review and external priority pending. The theorem covers arbitrary unequal widths, not just fixed-width exponential translates. It does NOT by itself solve the scale-invariant full mixed-width Besov inequality; the narrowest width remains in the estimate. The algebraic sample expansion, sample window and sign-degree arithmetic have a separate Lean certificate.

## Theorem

Let d,n>=1, 0<p<=infinity, k>=0 integer, sigma>0. For every finite Gaussian mixture

    f(x)=sum_(i=1)^m c_i exp(-|x-a_i|^2/(2 sigma_i^2)),
    m<=n, sigma_i>=sigma, a_i in R^d, c_i in C,

and any unit real vector e,

    ||(e dot grad)^k f||_p <= C_(p,k) (sqrt(n)/sigma)^k ||f||_p.    (T)

The constant is independent of every width above the minimum, of centers, dimension (for directional derivatives), and of coefficients. By polarization this gives the same order for each mixed partial derivative of fixed order (with a constant depending on its order). It includes p<1 without convolution or triangle inequalities that require Banach norms.

More precisely, for a real direction e, the entire extension satisfies, for |y|<=c sigma sqrt(n),

    ||f(.- plus i y e)||_p <= exp(C_p sqrt(n)|y|/sigma)||f||_p,    (1)

with at most an additional fixed factor for complex coefficients if using real/imaginary splitting. In fact log-convex interpolation applies to the complex mixture directly once the endpoint norm is bounded.

For fixed-width real mixtures, T is classical (T. Erdelyi, *Bernstein-type inequalities for linear combinations of shifted Gaussians*, Bull. London Math. Soc. 38 (2006), 124–138, DOI 10.1112/S0024609305018035). The new point is arbitrary positive varying widths with just a lower bound. The proof uses a sign certificate after exact Gaussian deconvolution and a logistic-polynomial interpolation; it does not invoke fixed-width estimates for a continuous deconvolution measure or assume a stable original coefficient norm.

## 1. Sign complexity of the deconvolution measure

Prove first in d=1 with sigma=1 and real coefficients. Write g_v(x)=(2 pi v)^(-1/2)exp(-x^2/(2v)) for variance v>0 and g_0=delta_0. Absorb the scalar normalization of each atom into its mass, merge identical pairs, delete zero coefficients, and use the ACTUAL smallest variance as 1 by dilation (if it exceeds the prescribed minimum, this only improves T). The Gaussian convolution identity gives

    f=g_1 * mu,
    mu=sum_i c'_i g_(v_i-1)(.-a_i), v_i>=1.

Thus mu is a finite real signed measure, its atomic part comprising b>=1 minimum-width atoms, and its continuous density h is a Gaussian mixture with at most n-b positive-width terms. We need the following sign certificate:

    there are m<=2n-2 real roots t_1,...,t_m, counted with
    multiplicity, for which prod_j(t-t_j) mu(dt)
    has constant sign, up to an overall sign.                     (2)

If h is nonzero, its number of sign-changing zeros is <=2(n-b)-2. This is the univariate variation bound in [A9](odd-resonance-d1-agent9.md), blob c5ab69cad3a05031f7f495fc6d3195a6447fd1a2. Here is a self-contained derivation of the bound so its exact hypotheses are clear. A nonzero real sum of N positive-variance Gaussians has at most 2N-2 distinct real zeros, by induction: deconvolve the least variance, obtaining a residual density with <=N-b terms and b atoms. If the density vanishes, multiplying the Gaussian convolution by exp(x^2/(2v_min)) gives a sum of b real exponentials with distinct exponents and at most b-1 roots. Otherwise the density has q<=2(N-b)-2 sign-changing roots by induction. If the convolution had q+2b+1 distinct zeros x_j, the functions exp(x_j t/v_min) would all integrate to zero against the residual measure weighted by exp(-t^2/(2v_min)). In their span, impose a simple root at each density sign-change and a double root at each atom, adding multiplicities at coincidences. There are q+2b homogeneous conditions in q+2b+1 independent exponentials. A nonzero solution has exactly the prescribed roots and multiplicities because real exponential sums of l distinct real exponents have at most l-1 real zeros counted with multiplicity (divide by one exponential, differentiate, and induct by Rolle). Its sign matches the density everywhere up to one overall sign, and it kills the atoms. The weighted integral is then nonzero, a contradiction. This proves the claimed variation bound, including repeated variances.

Choose those density sign-changing roots simple and every atomic position double to obtain (2). The degree is q+2b<=2n-2. If h is identically zero, choose simple roots between consecutive ordered atoms whose masses have opposite signs, degree <=b-1. The empty product is permitted. Positive weights and any strictly increasing real change of variable preserve this sign certificate, using the images of roots and the same multiplicities. This last observation is the key to bounded interpolation constants when the centers or widths collide.

## 2. A logistic Hermite-interpolation inequality

Fix x in R and translate the integration variable t by x. Define nu(dt)=exp(-t^2/2) mu(d(t+x)), and the entire Laplace transform

    L(z)=int exp(z t) dnu(t).

Gaussian damping makes every exponential moment absolutely finite. The exact convolution formula is

    f(x+z)=(2 pi)^(-1/2) exp(-z^2/2) L(z).                 (3)

Let M=2n, a=M^(-1/2). Put u=exp(a t)>0, v=u/(1+u) in (0,1). Push forward the signed measure u^(-M)(1+u)^(2M)nu to the v interval, naming it sigma_*. It is a finite signed measure since the weight is a finite sum of exponentials. The transformed root polynomial P_m(v)=prod_(j=1)^m(v-v_j), with v_j in (0,1), has P_m sigma_* of constant sign by (2). Thus

    int |P_m| d|sigma_*| = |int P_m d sigma_*|.              (4)

For any integer l in [0,M], the exact polynomial moment expansion is

    int v^l d sigma_* =
      int u^(l-M)(1+u)^(2M-l) dnu
      =sum_(j=0)^(2M-l) binom(2M-l,j) L(a(l-M+j)).

Every sample index l-M+j lies in [-M,M]. The sum of binomial coefficients is <=2^(2M). Hence for any polynomial Q of degree<=M, writing ||Q||_coeff for the sum of absolute coefficients,

    |int Q d sigma_*| <= 2^(2M)||Q||_coeff
                            max_(|j|<=M)|L(a j)|.          (5)

This applies to complex coefficients as well. In particular ||P_m||_coeff<=2^m (each v_j in (0,1)).

Let y be real, omega=y/a, and

    phi(v)=v^(M+i omega)(1-v)^(M-i omega),

using real logarithms of positive v and 1-v. Then int phi d sigma_*=L(i y). For j<=m<=M, Leibniz and the falling factorial formula give

    sup_(0<v<1) |phi^(j)(v)| <= [2(M+|omega|)]^j.

Indeed every factor |M-r +/- i omega| is <=M+|omega| for 0<=r<j, and the remaining real powers of v and 1-v are nonnegative. The derivatives are smooth on the open interval; endpoint differentiability at order M is not needed.

Interpolate phi at v_1,...,v_m, counting repeated nodes as Hermite derivative conditions, by its Newton polynomial I of degree<m (I=0 for m=0). The divided-difference integral formula on the convex hull of real nodes, including confluent nodes, bounds every order-j divided difference by sup |phi^(j)|/j!: it is the average over the simplex of phi^(j) times 1/j!, also valid for complex-valued functions by linearity and continuity. Thus

    ||I||_coeff <= sum_(j=0)^(m-1) [4(M+|omega|)]^j/j!
                  <= exp(4(M+|omega|)),
    |phi(v)-I(v)| <= [2(M+|omega|)]^m/m! |P_m(v)|.          (6)

The latter bound follows by the same divided difference with v as an extra node, with the trivial case m=0 given by |phi|<=1. Apply (5) to I and to P_m, and (4) to the remainder in (6). Since the product of the remainder coefficient with ||P_m||_coeff<=2^m is <=exp(4(M+|omega|)), this gives

    |L(i y)| <= 2 exp(4(M+|omega|)) 2^(2M)
                             max_(|j|<=M)|L(a j)|.         (7)

This argument has no denominators involving node separations. It does not bound total variation of the signed measure by its small moments, which would be false near collisions; the sign-corrected polynomial in (4) is essential.

For |y|<=sqrt(M), we have |omega|<=M and |a j|<=sqrt(M). Formula (3) and (7) now give, uniformly in real x,

    |f(x+i y)| <= exp(C M) max_(|j|<=M) |f(x+a j)|.         (8)

Indeed exp(y^2/2) and exp((a j)^2/2) cost at most exp(M) together. The roots may depend on x, but the sample shifts and constant do not. This makes (8) an actual relative complex translation estimate, not an absolute envelope with coefficient-dependent constants.

## 3. From an exponential endpoint bound to sharp derivative order

For all 0<p<infinity, integrate (8) using max |g_j|^p<=sum |g_j|^p. For p=infinity take supremum. The endpoints satisfy

    ||f(.- plus/minus i sqrt(M))||_p <= exp(C_p M)||f||_p.  (9)

For complex coefficients apply (8) separately to the analytic Gaussian sums with real and imaginary coefficient parts, whose real-axis moduli are each <=|f|. The elementary finite two-term p-quasitriangle bound (or sup triangle inequality) changes only the endpoint constant in (9).

We give the horizontal norm interpolation also for p<1. For an entire finite Gaussian sum f, define I_p(y)=int |f(x+i y)|^p dx. For every real c, the function |exp(i c z)f(z)|^p is subharmonic. Integrating its distributional Laplacian in x shows that exp(-c p y) I_p(y) is convex in y on bounded intervals. Justify the integration by smooth cutoffs equal to one on [-R,R] with second derivative O(R^-2) and let R tend to infinity: finite Gaussian sums have Gaussian horizontal decay uniformly on any bounded vertical strip (constants may depend on that particular sum), also after the fixed exponential factor. Continuity of I_p follows by the same domination. For a nonzero f all I_p(y)>0. Choose c=(log I_p(Y)-log I_p(0))/(pY), making the two endpoint values equal. Convexity yields

    I_p(theta Y) <= I_p(0)^(1-theta) I_p(Y)^theta
                   for 0<=theta<=1.

The same applies on the negative strip. For p=infinity use the ordinary three-lines maximum principle, with the same exponential factor and decay on the vertical sides of expanding rectangles. Thus (9) implies

    ||f(.- plus i y)||_p <= exp(C_p sqrt(M)|y|)||f||_p
                                     (|y|<=sqrt(M)).        (10)

There is no use of Banach interpolation for p<1.

Put r=1/(4 sqrt(M)). Cauchy's derivative estimate at x, followed by the subharmonic disk mean inequality for |f|^p at every point of the radius-r circle, gives

    |f^(k)(x)|^p <= C_(p,k) r^(-kp-2)
                    int_(|z-x|<=2r) |f(z)|^p dA(z).

Integrate x and use Fubini: for each z the admissible real x set has length <=4r. By (10), the integral in y over [-2r,2r] is <=C_p r ||f||_p^p. This proves ||f^(k)||_p<=C_(p,k) M^(k/2)||f||_p. For p=infinity use Cauchy and (10) directly. Undo the variance normalization to obtain (T) and (1) in d=1.

## 4. All dimensions and a useful consequence

For a fixed unit e write x=x_perp+t e. For each x_perp the restricted function of t is a 1D mixture with the same variances and projected real centers; the transverse Gaussian factors multiply the coefficients by positive scalars. Zero or repeated terms do not matter. Apply the 1D directional estimate with the same n and prescribed lower width, integrate x_perp for p<infinity, or take the supremum for p=infinity. This proves (T) and (1) in every dimension with no dimension factor for a unit directional derivative. For a mixed derivative of order k, the elementary polarization identity expresses its symmetric k-linear differential form in finitely many directional powers, with direction lengths bounded in terms of k; the finite quasi-triangle gives the claimed order.

One immediate consequence for p>=1 is a uniform high-frequency tail relative to ||f||_p: use a fixed annular Fourier multiplier and the derivative estimate of any fixed even order k, writing the band as a rescaled Schwartz multiplier applied to (-Delta)^(k/2) f. Ordinary Young gives

    ||Delta_R f||_p <= C_(p,k,d) min(1,(sqrt(n)/(sigma R))^k)
                                      ||f||_p.

For p<1 this particular convolution argument is not asserted. The derivative estimate itself holds in the quasi-Banach range as proved above.

At fixed minimum width this extends the classical sharp order in the fixed-width subclass, while the result is invariant under scaling sigma. It is not the critical Besov ratio with tau<p: control of spatial occupancy and of contributions across the arbitrarily many dyadic scales between sigma_min and sigma_max is still required. In particular, we have not inferred full mixed-width sharp n^s from this derivative bound. It offers a polynomial-in-n relative analytic estimate without the exponentially long annihilating ODE of [A9's fixed-budget theorem](mixed-width-all-nonresonance-agent9.md), and may be useful for adaptive width localization.

## 5. Formal support and priority

[SignInterpolationAgent12.lean](../sims/SignInterpolationAgent12.lean) is a locally kernel-checked Std Lean 4.36.0-rc2 certificate for the exact root multiplicity budget, Pascal expansion length and support, its evaluation over Rat, the real sample window, and the number 4n+1 of sample shifts. Six printed axiom reports, only standard propext, Classical.choice, Quot.sound; no sorryAx. The Pascal expansion retains repeated exponents, so its list length is exactly 2^k rather than k+1, representing the binomial coefficient sum in (5). The sign-change theorem, complex interpolation, integration and analytic norms are not Lean-formalized.

A bounded 2026-12-09 search for Bernstein derivative inequalities for shifted Gaussians, mixed variances and exponential-quadratic sums retrieved Erdelyi's 2006 fixed-width theorem, which also allows polynomial prefactors with summed degree budget. That result does not state (T) for arbitrary unequal variances. See https://doi.org/10.1112/S0024609305018035. The sign-count ingredient is classical and was previously used for moment rigidity; no novelty claim for it. No matching mixed-width derivative theorem was identified in this bounded search, but full external priority is not cleared. Request independent review of the sign-corrected logistic remainder, the quasi-Banach horizontal norm convexity, and the exact reduction to arbitrary widths. No new complete-original count.
