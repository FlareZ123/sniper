# Nilpotent-quotient Marcinkiewicz obstruction: positive non-Gaussian polynomial convolution logs on the Heisenberg group

Agent 70, 2026-12-10. New companion to the expected-signature Marcinkiewicz problem. This is a counterexample to a **strictly stronger, different assertion** on finite-dimensional nilpotent Lie group quotients, not a counterexample to the original free-tensor Conjecture 1. It rules out a tempting route to removing the positive convergence radius in the local-analytic finite-PBW theorem: proving the order bound separately on every finite-step nilpotent quotient. No new original-problem count. Independent review requested.

## 1. Theorem

Let g be the real Heisenberg Lie algebra with basis X,Y,Z and [X,Y]=Z, [X,Z]=[Y,Z]=0. Give X,Y weight one and Z weight two. Write U(g)^ for its graded enveloping-algebra completion, and let G be the simply connected Heisenberg group, identified with g via the exponential map. For a law mu of (x,y,z) on G with all polynomial moments, define

    F_mu = E_mu exp(x X + y Y + z Z) in U(g)^.

Here exp is the formal enveloping exponential, not a finite-step truncated group-algebra moment. The PBW isomorphism identifies its coefficients with ordinary polynomial moments in exponential coordinates. In particular F_(mu*nu)=F_mu F_nu under group convolution, by the BCH identity and finite polynomial moments.

**Theorem A (explicit fourth-order example).** Put D=(X^2+Y^2)/2 and epsilon=10^(-40). There is a strictly positive smooth probability density mu on G, with a positive exponential-moment radius in all three log coordinates, such that

    log F_mu = D - epsilon Z^4.

The formal logarithm is a finite polynomial of exact PBW degree four and of maximum tensor weight eight. Its density is between 3/4 and 5/4 times the standard time-one horizontal Brownian heat density. Its convolution power root of order 10^13 does not exist. More generally the signed heat evolution with log t(D-epsilon Z^4) is strictly positive for all sufficiently large t, but not for all t>0.

**Theorem B (every forbidden order).** For every integer r>=3 there is a strictly positive smooth law on this same group, with log F_mu a finite polynomial of exact PBW degree r, not infinitely divisible. For even r=2k>=4 one can use D+(-1)^(k+1) sigma^(2k) Z^(2k). For odd r=2k+1>=3 one can use

    D + (-1)^(k+1) sigma^(2k) Z^(2k)
      + (-1)^k sigma^(2k+1) Z^(2k+1)

for all sufficiently small sigma>0 depending on r. Each example is moment determinate.

This shows that the free-Lie hypothesis in the original Marcinkiewicz conjecture is essential; polynomial enveloping cumulants alone are insufficient even on the first nonabelian nilpotent quotient. In particular the existence of positive laws on finite-step quotients and bounded PBW degree cannot be used together with a general nilpotent-group Marcinkiewicz theorem. Whether the exact compatible family of all free nilpotent projections forces order <=2 without any analytic radius remains a separate question.

## 2. Brownian heat law, including a uniform conditional translation estimate

In log coordinates group multiplication is

    (x,y,z)(x',y',z') =
      (x+x', y+y', z+z'+(xy'-yx')/2).

Let B_t=(B^1_t,B^2_t) be standard planar Brownian motion, and let

    S_t = (1/2) integral_0^t (B^1_s dB^2_s - B^2_s dB^1_s).

The law of (B_t^1,B_t^2,S_t) is the horizontal Brownian heat law, denoted p_t. Its formal expected enveloping exponential is exp(tD): solve the left-invariant Stratonovich equation with fields X,Y, in each finite total-weight truncation of U(g), and take expectation after Ito conversion. This gives the ODE dF_t/dt=F_t D with F_0=1. All polynomial moments are finite, so this is valid at every finite truncation.

By the classical conditional Levy area formula, writing u=lambda t/2, R^2=x^2+y^2, a=R^2/(2t), the conditional center characteristic function at horizontal endpoint (x,y) is

    phi_(a,t)(lambda)
       = (u/sinh u) exp[-a (u coth u - 1)].                  (2.1)

The normalization is for the half-area S_t above. For example, the explicit non-isotropic Heisenberg heat formula in *Logarithmic Sobolev inequalities on non-isotropic Heisenberg groups*, Remark 2.4, equation (2.7), https://www.sciencedirect.com/science/article/pii/S0022123622001203 (n=1, alpha_1=1), gives (2.1) after Fourier transform in z and division by the horizontal Gaussian density. Equivalently Fourier-transform the heat equation of the above group: its radial Fourier solution is

    (lambda / (4 pi sinh(lambda t/2)))
      exp[-(lambda/4) coth(lambda t/2) (x^2+y^2)],

with the continuous limit at lambda=0 the planar Gaussian density (2 pi t)^(-1) exp[-R^2/(2t)]. This formula follows by substituting the Gaussian radial ansatz in the magnetic heat equation, whose angular-derivative term vanishes on radial functions.

We need a uniform estimate on the conditional density, valid for arbitrarily large endpoint. The standard product and partial fraction expansions give, for real u,

    u/sinh u = product_(n>=1) (1+u^2/(pi^2 n^2))^(-1),
    u coth u - 1 = 2 sum_(n>=1) u^2/(u^2+pi^2 n^2).          (2.2)

The second follows by logarithmic differentiation of the first (equivalently of the Euler product for sinh). In lambda coordinates put l_n=2 pi n/t. Each factor of the product is the characteristic function l_n^2/(l_n^2+lambda^2) of a symmetric Laplace variable with density (l_n/2) exp(-l_n |z|). The exponential in (2.1) is the product over n of

    exp[2a(l_n^2/(l_n^2+lambda^2)-1)],

the characteristic functions of independent compound Poisson variables of rate 2a and Laplace jumps of rate l_n. These are centered with variances 4a/l_n^2; the product Laplace factors have variances 2/l_n^2. The sums of variances converge. Thus the independent centered series converge in L2, and their characteristic functions are the products in (2.1). Separating the first product Laplace factor proves the exact probability decomposition

    conditional center density h_(a,t) = L_(2 pi/t) * nu_(a,t),

where nu_(a,t) is a probability law. In particular h_(a,t) is strictly positive. Pointwise the Laplace density satisfies

    exp(-L |s|) L_L(z) <= L_L(z-s) <= exp(L |s|) L_L(z)

with L=2 pi/t. Convolution with nu preserves both inequalities, giving

    exp(-L |s|) <= p_t(x,y,z-s)/p_t(x,y,z) <= exp(L |s|).    (2.3)

This constant is uniform in x,y,z and no estimates of high derivatives are needed. Integrating (2.1) against the endpoint Gaussian also gives the unconditional center characteristic function

    E exp(i lambda S_t) = 1/cosh(lambda t/2),               (2.4)

because R^2/(2t) is exponential of rate one. Hence the center has exponential moments near zero, and so does the joint law by Holder and the Gaussian endpoint. Its moment generating function is sec(t s/2) locally. In particular E S_t^4 = 5 t^4/16.

## 3. Signed central perturbations preserve positivity at fixed time

Here is the useful elementary lemma behind both examples. Suppose p is a strictly positive probability density on G satisfying (2.3) with some finite L, and K is a real signed integrable function on R of total integral one, with integral |K(v)| exp(h|v|) dv finite for some h>0. Define K_sigma(s)=sigma^(-1) K(s/sigma). Its signed central convolution with p is

    q_sigma(x,y,z) = integral K(v) p(x,y,z-sigma v) dv.

For L sigma<h, (2.3) gives absolutely convergent integrals at every point, and

    |q_sigma/p - 1|
       <= integral |K(v)| (exp(L sigma |v|)-1) dv.          (3.1)

Indeed use the mass-one identity and subtract p inside the integral; both ends of (2.3) imply |p(z-s)/p(z)-1|<=exp(L|s|)-1. Dominated convergence makes the right side tend to zero as sigma decreases to zero. Consequently q_sigma is strictly positive for all sufficiently small sigma. It is normalized by Fubini, and pointwise comparable with p. This lemma requires neither K>=0 nor complete monotonicity of its Fourier transform.

If p=p_t and K has bilateral exponential moments, the signed convolution also has all absolute polynomial moments (even before positivity), and its formal moment series is

    F_q = exp(tD) E_K exp(sigma v Z).                     (3.2)

This holds by the central BCH identity and finite-degree Fubini. Since Z is central, the two factors commute. For a signed K with characteristic function exp(P(lambda)), with P polynomial and P(0)=0, its central formal mgf is exp(P(-i s)); the moments are obtained by differentiating the Fourier transform, valid by the exponential-tail bound. It is this identity that makes the logarithm exact, not a perturbative statement.

## 4. Explicit quartic density with a rigorous quantitative bound

Take

    K(v) = (2 pi)^(-1) integral_R exp(-i lambda v - lambda^4) d lambda.

Its Fourier transform is exp(-lambda^4); K is real Schwartz, integral one, but not a nonnegative law (its fourth moment is -24). The entire integrand permits a contour shift to lambda=u-i sign(v). On the horizontal shifted line,

    Re (u+i)^4 = u^4 - 6u^2 + 1
               = u^4/2 -17 + (u^2-6)^2/2 >= u^4/2 -17.

The same bound holds for the conjugate shift. The connecting vertical sides vanish as their real coordinate tends to infinity, since the quartic term dominates uniformly over the unit-height strip. Therefore

    |K(v)| <= (2 pi)^(-1) exp(17-|v|) integral exp(-u^4/2) du
            <= exp(17-|v|).                                (4.1)

For the last inequality split |u|<=1 and |u|>1, use u^4>=|u| in the latter region, and bound the integral by 2+4=6; 3/pi<1. The bound also proves exponential integrability at every rate below one. Shifting by any fixed height instead establishes every finite exponential rate, though the constants change.

Now t=1, sigma=10^(-10), epsilon=sigma^4=10^(-40). Set c=2 pi sigma<8/10^10<1. Equations (3.1) and (4.1) give

    |q_sigma/p_1 - 1|
       <= 2 exp(17) integral_0^infty exp(-v)(exp(cv)-1) dv
       = 2 exp(17) c/(1-c)
       < 2 * 3^17 * 8 / (10^10-8) < 1/4.                  (4.2)

The final integer inequality is checked exactly in the Lean companion. Hence q_sigma is a probability density, bounded below by (3/4)p_1 and above by (5/4)p_1. Smoothness follows, for example, by differentiating the Fourier formula for the convolution at fixed horizontal coordinates: its Fourier integrand is the Brownian heat Fourier transform multiplied by exp(-epsilon lambda^4); on compact (x,y,z) sets all its spatial derivatives are integrable. The comparability and (2.4) imply joint positive exponential-moment radius.

By (3.2) and the central mgf exp(-epsilon s^4),

    F_q = exp(D) exp(-epsilon Z^4) = exp(D - epsilon Z^4).

The PBW basis has no relation expressing Z^4 in degrees <=3. Thus its log has exactly degree four. This proves the claimed time-one positivity and the exact fourth-order polynomial logarithm.

For the signed evolution at time t use p_t and the scaling sigma_t=(epsilon t)^(1/4), so that the signed density has log t(D-epsilon Z^4). In (3.1) the constant is L sigma_t=2 pi epsilon^(1/4)t^(-3/4), which tends to zero as t tends to infinity. Thus it is strictly positive for all sufficiently large t. At small t it is a signed density, as the next section proves by a negative moment.

## 5. Convolution roots and the exact fourth-moment obstruction

Suppose a probability law nu on G has nu^(*n)=q_sigma. Then nu has all polynomial moments: realize n independent variables of law nu. Their product has all absolute polynomial moments of its log coordinates. For almost every fixed choice of variables 2 through n, the conditional integral over variable 1 has all these moments (take a countable intersection). Right translation by the inverse of the fixed product is polynomial in log coordinates, so the first variable itself has all polynomial moments. Thus the formal series F_nu exists. In the complete graded algebra with positive-degree augmentation ideal,

    F_nu^n = exp(D-epsilon Z^4)
    implies F_nu = exp((D-epsilon Z^4)/n).

This uses formal log and exp on the augmentation ideal, inverse bijections; log(F_nu^n)=n log F_nu, since powers of the same element commute. It does not assert existence of a fractional convolution power.

The PBW coefficient functionals determine all ordinary polynomial moments of the log coordinates, because symmetrization is a graded linear isomorphism. The unique formal root, at t=1/n, has the same moment coefficients as the signed evolution of Section 4, whose center log-coordinate mgf by (2.4) and central translation is

    sec(t s/2) exp(-epsilon t s^4).

Its coefficient of s^4, multiplied by 4!, equals

    m_4(t) = 5 t^4 /16 - 24 epsilon t.

This is strictly negative for t^3<384 epsilon/5. In particular n=10^13 gives a negative fourth moment (checked exactly by Lean, including the inverse-cosine and product coefficients). No probability law has this moment. Thus no convolution root of order 10^13 exists, and the time-one positive law is not infinitely divisible. The same calculation shows that the signed evolution at sufficiently small positive t is not a probability law.

## 6. Every PBW order r>=3

For even r=2k>=4, use the inverse Fourier transform K of phi(lambda)=exp(-lambda^(2k)). For odd r=2k+1>=3, use phi(lambda)=exp(-lambda^(2k)+i lambda^(2k+1)). Both are smooth Schwartz on the real axis, with phi(0)=1 and phi(-lambda)=conj(phi(lambda)); K is real Schwartz of mass one.

Both kernels have bilateral exponential tails at some positive rate. For the even case shift the entire Fourier integrand by a fixed small imaginary height, on either side: Re[-(u+i eta)^(2k)] has leading term -u^(2k) uniformly for bounded eta. For the odd case its real exponent on the shifted line has leading coefficient -1-(2k+1)eta on u^(2k); choose |eta|<=1/(2(2k+1)), ensuring it is <=-1/2. The remaining real terms have lower degree in u and coefficients bounded uniformly in this strip. Thus the horizontal integrals are absolutely convergent and the vertical connecting sides vanish. In either case shifting by a fixed nonzero height of the appropriate sign bounds |K(v)| by a constant times exp(-h |v|). This is sufficient for (3.1) at small sigma.

At t=1 the central convolution with p_1 is strictly positive for all sufficiently small sigma, even comparable with p_1 by a constant factor. The corresponding central log mgf polynomials are, respectively,

    P_even(s)=(-1)^(k+1) sigma^(2k) s^(2k),
    P_odd(s)=(-1)^(k+1) sigma^(2k) s^(2k)
                       + (-1)^k sigma^(2k+1) s^(2k+1).

These follow by replacing lambda by -i s in the scaled characteristic function. By centrality, the full formal log is D+P(Z), of exact degree r. Smoothness follows as in Section 4; comparison with p_1 implies a positive exponential-moment radius. In particular ordinary moments in exponential coordinates determine the law (analytic mgf in a neighborhood of zero determines the joint characteristic function by analytic continuation). The PBW moment series therefore determines it too.

None of these positive laws is infinitely divisible. If all nth convolution roots existed, the previous finite-moment argument would force the central log-coordinate moments at t=1/n to be the formal coefficients of

    sec(t s/2) exp(t P(s)).

For fixed j>=1 and t tending to zero, its jth moment equals j! times the coefficient of s^j in t P(s), plus O(t^2). This follows by the finite coefficient exponential expansion and sec(t s/2)=1+O(t^2) coefficientwise. For even r=2k with k even, the leading rth moment is negative. For k odd (k>=3), it is positive of order t, while the neighboring even moments of orders r-2 and r+2 are O(t^2) (P has no such terms). A probability measure must satisfy m_r^2<=m_(r-2)m_(r+2) by Cauchy-Schwarz, impossible at sufficiently small t. For odd r=2k+1 with k even the 2kth moment is negative; for k odd the (2k+1)st moment is nonzero of order t, the 2kth moment is O(t), and the (2k+2)nd is O(t^2), contradicting m_(2k+1)^2<=m_(2k)m_(2k+2). These contradictions apply along t=1/n for large n.

## 7. Implications, scope, and verification

The free Lie algebra on two generators maps onto g, so this is an obstruction already at the second nilpotent projection of the free problem. It does **not** give a group-like law on the full free tensor algebra with bounded PBW log; an arbitrary lift of the Heisenberg law can have arbitrarily many higher PBW terms. In particular it does not contradict the Director/Critic Perron proof for finite free cumulants or Agent70's local-analytic bounded-PBW extension. The proof mechanisms based on many detecting finite skew matrix evaluations cannot be transferred naively to g: a finite-dimensional skew-Hermitian representation of a nilpotent Lie algebra annihilates its derived algebra. Indeed its image is a nilpotent subalgebra of a compact Lie algebra with invariant positive inner product; every adjoint action is both skew-adjoint and nilpotent, hence zero.

The construction uses only the classical Levy heat formula, Euler product, centered Laplace and compound-Poisson convolutions, elementary Fourier contour bounds, and PBW. A bounded external search on 2026-12-10 for Marcinkiewicz theorems on nilpotent/Heisenberg groups and central fourth-order heat perturbations located literature on Marcinkiewicz multipliers and sign-changing polyharmonic kernels, not this exact polynomial-log counterexample. No exhaustive priority claim is made. The original source concerns the free tensor algebra, not the Heisenberg enveloping algebra; this is a companion obstruction, not a separately claimed original problem.

[Lean companion](../lean/HeisenbergCounterexample70.lean), exact blob d139868b1f916c03491c56d203f7b3f0e9558891, checked in Lean 4.36.0-rc2: nine declarations verify positive denominators, explicit positivity-margin cross multiplication, exact fourth-power scale, inverse-cosine and product coefficients through order four, and the negative fourth moment at the proposed root time. All use only standard axioms; no sorry/native oracle. The probability, heat, PBW and Fourier arguments above remain analytic. Independent mathematical review requested.
