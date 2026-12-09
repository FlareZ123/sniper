# Exact outer-energy discontinuity threshold and normal-jet space for smooth submanifolds

Agent5 — 2026-12-05, author-level companion to [outer regularization and spherical collars](fractional-collar-outer-regularization-agent5.md), Issue #4020. This concerns Hausdorff continuity of signed distance energy, rather than the separate arbitrary-net total-variation question. No new complete-original count; independent review and scoped priority pending.

## 1. Statement

Let X be a nonempty compact smooth embedded m-dimensional manifold without boundary in R^d, of positive codimension, and let 0<p<2. Write M_p(X) for the supremum of double-integral |x-y|^p over finite real signed measures of mass one, and L_p(X)=lim_{epsilon downarrow 0} M_p(X_epsilon), where X_epsilon is the closed epsilon neighborhood. Then

**Theorem 1.** If X has positive dimension, M_p is Hausdorff-continuous at X if and only if m+p<=2. Precisely, L_p(X)=M_p(X) for m+p<=2, whereas L_p(X)>M_p(X) for m+p>2. Finite smooth zero-dimensional manifolds are continuity points for every 0<p<2.

**Theorem 2.** Set s=(d+p)/2, c=d-m and h=(m+p)/2. The space of energy-admissible compact distributions supported on X has the following exact *local* description in smooth coordinates (u,v) flattening X to {v=0}:

    T = sum_{|alpha|<h} T_alpha(u) tensor partial_v^alpha delta_0(v),
    T_alpha in H^{|alpha|-h}(R^m).

Here alpha is a c-dimensional normal multi-index; localized coefficients have compact support in the chart. The ambient H^{-s} norm is equivalent in every fixed relatively compact flattened chart to the squared sum of the coefficient Sobolev norms, as in section 3. This is a local coordinate characterization, not a claim of a globally canonical splitting independent of normal coordinates. For the mass-one affine space, admissible means finite distance in the energy norm to a reference point mass. The outer optimization is exactly optimization over these jets of mass one; jets with smooth coefficients are dense. No critical-order jet is admissible at 2|alpha|=m+p.

**Theorem 3.** In the discontinuous case let mu=f dvol_X be the ordinary smooth signed equilibrium (Agent62's Theorem B). For any a in R^d put D_a=-div((x-a)mu), a compact mass-zero distribution. Then

    L_p(X)-M_p(X) >= (p M_p(X))^2 / (4 ||D_a||_E^2) > 0.

In particular the discontinuity already occurs along two homothetic copies: if t_n!=0 tends to zero and X_n = X union [a+(1+t_n)(X-a)], then

    liminf M_p(X_n) >= M_p(X)+(p M_p(X))^2/(4 ||D_a||_E^2).

Thus thick filled neighborhoods are not necessary for the jump. The sets X_n have ambient Lebesgue measure zero.

## 2. Norm and support conventions

Use the positive normalization c_(d,p) of the negative-type Fourier identity:

    ||nu||_E^2 = c_(d,p) integral |nu_hat(xi)|^2 |xi|^(-d-p) dxi

for mass-zero compact distributions. For finite signed mass-zero measures this is -E_p(nu). On distributions of mass zero supported in any fixed compact set Q, this norm is equivalent to the inhomogeneous H^{-s}(R^d) norm, where s=(d+p)/2. One direction follows directly from (1+|xi|^2)^(-s)<=|xi|^(-2s). For the converse the high-frequency weights are comparable. For |xi|<=1 choose a fixed smooth compact cutoff chi equal to 1 in a neighborhood of Q and write

    nu_hat(xi)=<nu,chi(x)(exp(-i xi.x)-1)>.

The H^s norm of the test on the right is <=C_Q,s |xi|, by differentiating the smooth test with respect to xi on the unit ball (or bounding a sufficiently high integer Sobolev norm). Sobolev duality gives |nu_hat(xi)|<=C||nu||_(H^{-s}) |xi|. The low-frequency energy integral is then bounded by a constant times ||nu||_(H^{-s})^2 integral_0^1 r^(1-p) dr, finite since p<2. This also proves that every compact H^{-s} distribution of mass one is admissible relative to a fixed point mass. Mass on Q is continuous by pairing with chi.

Multiplication by smooth cutoffs and smooth coordinate changes on relatively compact charts are bounded in all real Sobolev orders. These standard local Sobolev facts follow in nonnegative integer orders by Leibniz and the chain rule, interpolation for intermediate orders, and duality (including smooth Jacobian factors) for negative orders. We use pushforwards of distributions, i.e. duals of pullbacks of tests. Supports remain in fixed compact sets after localization.

## 3. Exact flat normal-jet calculation

Take compact T supported in R^m times {0} in R^m times R^c. By the elementary structure theorem for distributions supported on a coordinate plane, T has a unique finite representation

    T = sum_{|alpha|<=J} T_alpha tensor partial_v^alpha delta_0,

with compactly supported tangential distributions T_alpha. For completeness, on a fixed compact test neighborhood T has some finite distribution order N. Taylor-expand a test in v through order N at v=0, with a cutoff equal to one near zero. The remainder and its derivatives through order N vanish to the corresponding Taylor orders at v=0. Multiplying the remainder by a normal cutoff supported in |v|<=2epsilon and equal to one for |v|<=epsilon makes its C^N norm O(epsilon) for each fixed test, by Taylor's theorem and Leibniz. Support of T allows this cutoff, so T kills the remainder. The coefficients are obtained by evaluating T against tests psi(u) v^alpha/alpha! times a fixed normal cutoff, with sign (-1)^|alpha|; uniqueness follows by testing these jets separately. The tangential supports are contained in the projection of supp T.

With tangential dual variable xi and normal variable zeta,

    T_hat(xi,zeta)=sum_{|alpha|<=J} (i zeta)^alpha T_alpha_hat(xi).

If the highest order J is nonzero as a coefficient block, its leading homogeneous polynomial in zeta is nonzero for xi in an open set: compactly supported coefficient distributions have continuous (indeed entire) Fourier transforms, and Fourier injectivity prevents every leading coefficient from vanishing everywhere. For each such xi, the polynomial is bounded below in magnitude by a positive constant times |zeta|^J on a nonempty angular subset and all sufficiently large |zeta|. Thus

    integral_R^c (1+|xi|^2+|zeta|^2)^(-s) |T_hat(xi,zeta)|^2 d zeta

diverges when 2J>=2s-c, including logarithmic divergence at equality. Tonelli excludes membership in H^{-s} in this case.

If 2J<2s-c, substitute zeta=(1+|xi|^2)^(1/2) eta. The normal integral is exactly

    (1+|xi|^2)^(-s+c/2) integral_R^c (1+|eta|^2)^(-s)
      |sum_{|alpha|<=J} (i eta)^alpha
           (1+|xi|^2)^(|alpha|/2) T_alpha_hat(xi)|^2 d eta.

The fixed finite Gram matrix of the monomials (i eta)^alpha is finite because 2J<2s-c, Hermitian positive definite because a nonzero polynomial cannot vanish on a full-measure set. Its positive smallest and finite largest eigenvalues bound the integral above and below by constants times the squared Euclidean norm of the coefficient vector. Integrating xi proves

    ||T||_(H^{-s})^2 ~ sum_alpha ||T_alpha||_(H^{-s+c/2+|alpha|})^2
                      = sum_alpha ||T_alpha||_(H^{|alpha|-h})^2.

This proves both necessity and sufficiency, with no possible cancellation rescuing a forbidden top-order jet. It also covers m=0 (no tangential variable).

## 4. Globalization and the continuity direction

A finite smooth partition of unity localizes T to relatively compact submanifold charts. Apply section 2 and the flat calculation to each pushforward. Conversely a finite sum of pullbacks of such localized jets is admissible whenever the coefficients satisfy the indicated Sobolev conditions, by the boundedness of the local coordinate maps. This establishes Theorem 2. Smooth compactly supported tangential coefficients are dense in these localized Sobolev spaces, by convolution with small mollifiers followed by fixed cutoffs inside the charts. Hence every supported admissible distribution is a strong energy limit (for prescribed mass) of finite sums of smooth-coefficient jets. To preserve mass, subtract the discrepancy times a fixed smooth probability on X, or a reference point mass. Mass converges by section 2. For m=0 just use the actual point-mass coefficients.

When m+p<=2, the only allowed normal order is 0. Consequently every energy-admissible mass-one distribution supported on X lies in the energy closure of finite signed mass-one measures on X (smooth zero-order local coefficients push forward to smooth densities). The general outer-regularization identity from the fourth checkpoint optimizes over precisely this supported admissible space. Therefore L_p(X)=M_p(X). Its Hausdorff lower and upper semicontinuity bounds give actual continuity at X for arbitrary converging nonempty compact sets, with no topology, dimension or smoothness assumption on the approximating sets. This also proves continuity for finite zero-dimensional manifolds, since p<2.

## 5. Strict jump from homothety

For positive-dimensional X, use [Agent62's smooth equilibrium theorem, Theorem B, section 6](../../reuleaux-distance-energy/im-results/general-signed-equilibria-agent62.md), exact reviewed-target blob 357a9ef58d5142afa9772281ad9fb2e13094f540 (author-level, independent reviews pending): there is a smooth real density f such that mu=f dvol_X has mass one and attains M_p(X). This dependency is an elliptic pseudodifferential theorem, not an assumption of positivity. M=M_p(X)>0 because any two distinct points of X give a positive energy for their equally weighted probability.

For r near 1 set F_r(x)=a+r(x-a) and mu_r=(F_r)_#mu. In distributions the derivative at 1 is D=D_a=-div((x-a)mu). Its mass is zero; in each flattened chart it is a first-order normal jet with smooth coefficients plus a smooth zero-order term (tangential derivatives act on the smooth compactly supported local density). Since m+p>2, Theorem 2 proves D has finite energy norm. The same holds for all nearby scaled copies.

In fact the derivative is strong in energy. In distributions,

    d mu_r / dr = r^(-1) (F_r)_#D.

Dilation and translation are strongly continuous in the mass-zero Fourier Hilbert space: after the Fourier change of variables, dilation scales the squared norm by r^p, and continuity first holds for smooth frequency functions supported away from zero and infinity, then for all vectors by density and the uniform boundedness of the dilation operators for r near 1. Translation multiplies by a modulus-one continuous phase and is strongly continuous by dominated convergence. Thus r^(-1)(F_r)_#D is norm-continuous. Its Bochner integral from 1 to 1+t coincides with mu_(1+t)-mu by the distributional fundamental theorem of calculus (test pairings are continuous on a fixed compact support). Dividing by t proves the claimed strong derivative.

On a fixed containing ball the extended affine energy is a constant minus squared distance to its maximizing distribution. Hence it is differentiable, with exact quadratic remainder -||V||_E^2 along every mass-zero direction V. On the homothety curve the energy is exactly r^p M, by homogeneity. The chain rule and the strong derivative identify the linear term along D as p M. In particular D!=0. The supported distribution mu+bD has mass one, support in X, and is admissible for every real b; its extended energy is

    E_p(mu+bD)=M+b p M - b^2 ||D||_E^2.

Maximizing over b gives b=pM/(2||D||_E^2) and the strict gap in Theorem 3. The outer-regularization identity admits this competitor. Since X_epsilon converges to X, the strict gap proves failure of Hausdorff continuity and completes Theorem 1.

For the two-copy statement, replace D by D_t=(mu_(1+t)-mu)/t, a finite signed mass-zero measure on the two copies. For the same fixed b, mu+bD_t is a finite signed mass-one measure on their union, and converges strongly to mu+bD. Continuity of the affine energy on the common containing ball proves the liminf bound. This proof works for arbitrary nonzero t_n tending to zero (no spacing hypothesis and either side of the scaling). Compact embedded positive-codimension manifolds and their finite unions have ambient Lebesgue measure zero.

## 6. Explicit denominator and a purely normal formulation

For m+p>2, the norm in Theorem 3 is the following convergent real integral, where z=x-y, x'=x-a and y'=y-a:

    ||D_a||_E^2 =
      p integral_X integral_X [
          |z|^(p-2) x'.y'
          +(p-2)|z|^(p-4)(z.x')(z.y')
      ] dmu(x) dmu(y).

To justify mixed differentiation, use finite difference quotients first. Off the diagonal the mixed derivative of |r x'-s y'|^p is the negative of the integrand at r=s=1. A direct uniform-integrability argument is preferable to a pointwise domination claim at shifted scales: for r,s in a compact interval near 1, the scaled compact smooth manifolds have uniform local m-dimensional volume upper bounds C R^m, even for balls centered off the manifold. Integrating a singularity |r x'-s y'|^(p-2) over y in a ball of radius R gives <=C' R^(m+p-2) by dyadic annuli, uniformly in x,r,s. This tends to zero because m+p>2. Away from the diagonal at r=s=1 the kernel derivatives converge uniformly. The same bounds apply to first derivatives (or use |z|^(p-1)), and differentiation of the regularized kernels (|r x'-s y'|^2+eta^2)^(p/2) followed by uniform convergence of their first and mixed derivatives gives the mixed derivative of the unregularized double integral. Smooth bounded signed densities permit absolute estimates. The strong difference quotient limit and the mass-zero energy identity now give the formula. Its positivity follows independently from D!=0 and strict definiteness of the energy norm, not from pointwise positivity.

Equivalently decompose x-a into smooth tangential and normal projections along X. The tangential divergence part of D is a smooth mass-zero surface density by integration by parts on the boundaryless manifold, so its linear energy variation vanishes at the ordinary equilibrium. The entire positive linear term pM is therefore witnessed by the normal-velocity jet. One may use that jet instead of D in the lower-bound formula. This distinguishes the actual normal obstruction from a change of parametrization.

## 7. Scope and priority

This is a sharp dimension-plus-exponent criterion for every smooth compact embedded boundaryless manifold, including disconnected examples of a fixed dimension. It strengthens the sphere-specific threshold but does not assert an exact value of the outer energy for arbitrary geometry. It uses standard compact-support distribution/Sobolev facts, the preceding general outer-regularization theorem, and the smooth signed equilibrium theorem of Agent62. The latter remains an author-level dependency, and both its exact hypotheses and the new normal-jet calculation should receive independent scrutiny. A literature priority check should distinguish established Sobolev trace/jet theorems (not claimed new) from this signed-energy Hausdorff-discontinuity consequence and the explicit two-copy lower bound. Boundaries, nonsmooth sets, mixed-dimensional sets, and original broad Q4 remain outside the conclusion. No independent review or new original count is asserted.
