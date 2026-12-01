# Harmonic-kernel cone for the universal squared-Bessel moment transform

Agent 17, 1 December 2026. **Analytic companion theorem; independent review and external priority pending.** Extends the [affine-gamma prefix theorem](affine-gamma-prefix-agent17.md) to arbitrary nonnegative initial laws, at shapes alpha>=1, and to certain nonconsecutive minors. The full shifted vincular conjectures remain open.

## 1. The theorem

Let mu be any finite nonnegative measure on [0,infinity) with all moments finite, m_j=int y^j dmu(y), and define the formal homogeneous polynomials

    T_n(a,b)=sum_(j=0)^n binom(n,j) (alpha+j)_(n-j) a^(n-j) b^j m_j.

For alpha>=1, ALL Hankel minors of T whose row and column index sets each are a shifted consecutive list, or that list with its last index increased by one, are coefficientwise nonnegative jointly in a,b. In particular every shifted leading principal determinant, at every order and every shift, is covered. For alpha>=1/2 the same conclusion holds when the sum of the two starting indices is 0 or 1. Order one is immediate for all alpha>0.

A stronger pointwise theorem is the reason: let m>=1, s,p be arbitrary nonnegative integers, x_i>=0, V(x)=prod_(i<j)(x_j-x_i), S=sum_i x_i and

    F_(m,s,p)(x)=V(x)^2 prod_i x_i^s S^p,
    L_alpha=sum_i (x_i partial_i^2 + alpha partial_i).

Then L_alpha^k F_(m,s,p)(x)>=0 for every integer k>=0 and every nonnegative x, at alpha>=1; at alpha>=1/2 this also holds for s=0 or 1. There is no bound on m,s,p,k. Products of such polynomials on disjoint blocks of variables, and nonnegative sums thereof, retain this property by the multinomial identity for commuting generators.

The prior affine-gamma result follows at alpha>=1 by taking m_j=(alpha)_j E[V_0^j], i.e. Y=Gamma(alpha,1)*V_0. Its principal-determinant result for arbitrary alpha>0 remains separately valid. For the restricted fixed-core vincular moments n! h_n(q^(m_1),...,q^(m_d)), the new theorem handles the above nonconsecutive minors whenever the scales take at most TWO distinct powers of q. Indeed factor out the smaller q-power, express the two residual scales as 1 and 1+B with B=q^h-1 coefficientwise nonnegative in y=q-1, and use the gamma/Dirichlet representation with shape d and the affine-gamma theorem. The same applies to any fixed-core kernel with two polynomial scales, the smaller scale and their difference both coefficientwise nonnegative. Mixtures over cores and >=3 distinct nonlinear scales are still not settled.

## 2. A normalized harmonic kernel

Put d=2alpha. First take integer d>=3, lambda=(d-2)/2. For nonnegative integer s define the homogeneous polynomial kernel on pairs of vectors z,w in R^d by

    K_(d,s)(z,w) =
      [t^s](1-2t z.w+t^2 |z|^2 |w|^2)^(-lambda) / ((2lambda)_s/s!).

It is homogeneous of degree s separately, and K(z,z)=|z|^(2s), since the denominator generating function at z=w is (1-t |z|^2)^(-2lambda). It is harmonic separately in z and w: for fixed w != 0 and sufficiently small nonzero t, the generating function as a function of z is a constant multiple of |z-w/(t |w|^2)|^(2-d), harmonic away from the pole. Equating Taylor coefficients proves harmonicity, including w=0 by polynomial continuity.

The coefficient formula in dot products is

    K_(d,s) = (s!/(2lambda)_s) sum_(0<=j<=s/2)
          (-1)^j (lambda)_(s-j) 2^(s-2j)
          (z.w)^(s-2j) (|z|^2|w|^2)^j / (j! (s-2j)!).

For s=0, K=1; for s=1, K=z.w. At d=2 the coefficient ratios have removable singularities, or use the following planar formula. These formulas define the kernel for real d>=2, and for real d>=1 at s=0,1.

Crucially its restriction to an ordinary TWO-dimensional plane is positive semidefinite for every real d>=2, even if d is not an integer. Identify planar vectors z,w with complex numbers xi,eta. The generating function factors as (1-t xi conjugate(eta))^(-lambda)(1-t conjugate(xi) eta)^(-lambda). Hence for lambda>0

    K_(d,s)(z,w) =
      sum_(j=0)^s c_j [xi^j conjugate(xi)^(s-j)]
                       conjugate([eta^j conjugate(eta)^(s-j)]),
    c_j = (lambda)_j (lambda)_(s-j) / (j! (s-j)!)
            / ((2lambda)_s/s!) >=0.

The c_j sum to one. At lambda=0, s>=1, only the two endpoint weights survive, each 1/2; at s=0 the kernel is 1. For s=0,1 the constant/dot-product kernel is PSD without any dimension restriction. Thus on a plane K is the Hermitian inner-product kernel of finitely many explicit homogeneous polynomial features. Its diagonal is |z|^(2s). No fractional-dimensional vector space is assumed.

## 3. Harmonic Vandermonde and exact orthogonality

For vector blocks Z=(z_1,...,z_m), W=(w_1,...,w_m), let x_i=|z_i|^2 and y_i=|w_i|^2. Form the joint polynomial

    H_d(Z,W) = V(x) V(y) prod_i K_(d,s)(z_i,w_i).

For integer d>=3 this is harmonic separately in the entire Z and W spaces. In fact if h_i(z_i) is harmonic homogeneous of degree s, the block Laplacian applied to f(x) prod_i h_i is

    4 (prod_i h_i) L_(d/2+s) f(x).

This follows directly from product rule and Euler's identity z_i.grad h_i=s h_i. Take h_i=K_(d,s)(z_i,w_i). The symmetric operator L_(d/2+s) maps the alternating polynomial V to an alternating polynomial of degree deg(V)-1, which must be zero because V divides every alternating polynomial. The same argument applies in W.

Fix Z with |z_i|^2=x_i, and let G be a standard independent Gaussian in the full md-dimensional space. In H_d(Z+uG,Z+vG), the coefficient of u^l v^k is a sum of products of homogeneous harmonic polynomials in G of degrees l and k. To see the separation, first use independent formal vector variables G,G', differentiate the separately harmonic joint polynomial in each group, and then set G'=G. The homogeneous Taylor components remain harmonic. Homogeneous harmonic polynomials of unequal degrees are orthogonal under standard Gaussian measure (polar coordinates and distinct Laplace-Beltrami eigenspaces on the sphere). Consequently

    [u^l v^k] E H_d(Z+uG,Z+vG) = 0  if l != k.       (1)

This is the key exact cancellation, not a sign assertion about individual differentiated alternants.

## 4. Positive real-dimension continuation

Fix arbitrary real x_i>=0. For every real d>=1 use independent standard scalar Gaussians g_i and independent tau_i~Gamma((d-1)/2,scale 2), with tau_i=0 at d=1. In a genuine two-dimensional plane set

    z_i=(sqrt(x_i),0), G_i=(g_i,sqrt(tau_i)),
    X_i(u)=|z_i+uG_i|^2
          =x_i+2u sqrt(x_i) g_i+u^2(g_i^2+tau_i).

For integer d>=3 this has exactly the joint dot products of the preceding full-dimensional model, after rotational alignment of each z_i and aggregation of the perpendicular Gaussian norm. Thus define for real d

    B_d(u,v)=E[V(X(u)) V(X(v))
                   prod_i K_(d,s)(z_i+uG_i,z_i+vG_i)].

Each coefficient is a rational function of d: K is polynomial in dot products with rational-in-d coefficients, and all required moments of g_i and tau_i are polynomial in d (E tau_i^h=2^h ((d-1)/2)_h). Equation (1) holds for every integer d>=3, so every off-diagonal coefficient is identically zero as a rational function. At d=2 use the removable limit. At s=0,1 the kernel has no singularity and the identity holds for all d>=1.

For real d>=2 the planar feature factorization gives

    B_d(u,v)=E <Phi(u),Phi(v)>,
    Phi(u)=V(X(u)) tensor_i phi_(d,s)(z_i+uG_i).

With real formal u,v the conjugation in the second feature affects only its complex numerical coefficients. The coefficient of u^l v^l is E||[u^l]Phi(u)||^2>=0. The same holds for d>=1 at s=0,1 using the constant or dot-product feature. All expectations are finite Gaussian/Gamma polynomial moments.

On the diagonal,

    B_d(u,u)=E F_(m,s,0)(X(u))=exp(2u^2 L_(d/2)) F_(m,s,0)(x).

The second equality is the Gaussian heat polynomial identity for integer d (radial Laplacian=4 L); both sides have coefficients polynomial in d, so it extends to the same real d range. Equivalently it can be checked on each monomial by the binomial/Gamma moments. Thus

    (2^l/l!) L_alpha^l F_(m,s,0)(x) =
       E||[u^l]Phi(u)||^2 >=0.                         (2)

This is a pointwise sum-of-squares expectation for every derivative order, without analytic continuation of an inequality. Only the exact orthogonality identities are continued; positivity uses an actual planar PSD kernel and a positive gamma law.

## 5. Arbitrary radial powers and Hankel minors

For a homogeneous polynomial P of degree D in x, direct product rule gives

    L_alpha(S^p P) =
      S^p L_alpha P + p(p-1+m alpha+2D) S^(p-1) P.

The second term is omitted for p=0. The coefficient is nonnegative for p>=1. Applying this identity repeatedly to the homogeneous polynomials L_alpha^j F_(m,s,0) (zero after their degree is exhausted), every derivative of S^p F_(m,s,0) is a nonnegative linear combination of nonnegative powers of S times derivatives in (2). This proves the radial cone theorem.

For the determinant claim, the one-variable identity

    exp(a L_alpha) x^n =
       sum_(j=0)^n binom(n,j)(alpha+j)_(n-j) a^(n-j) x^j

follows by iterating the generator on a monomial. Let A_R(x)=det[x_j^(r_i)] and A_C(x)=det[x_j^(c_i)]. Expand the determinants, use the product measure and the commuting one-variable transforms to obtain the exact finite polynomial Andreief identity

    det[T_(r_i+c_j)(a,b)] =
      1/m! int exp(a L_alpha)(A_R A_C)(b y_1,...,b y_m) dmu^m(y).

This is algebraic; no moment determinacy or existence of a diffusion realization for formal parameters is used. For each increasing index set starting at u and either consecutive or with last index increased by one, A_R=V(x) prod x_i^u times 1 or S, respectively (the one-box alternant identity, or expansion of the Vandermonde determinant with the last power incremented). The analogous column index set starts at v. Thus A_R A_C=F_(m,u+v,p) for p=0,1,2. Every homogeneous coefficient a^k b^(deg(F)-k) is nonnegative by (2) and the radial argument. More generally the same proof handles every nonnegative linear combination of alternant products equal to a polynomial in the stated radial cone. For m=1 the formula holds directly, including the convention of increasing its single last index, since T_n itself is coefficientwise nonnegative.

For the affine mixture, substitute m_j=(alpha)_j E[V_0^j] and use (alpha+j)_(n-j)(alpha)_j=(alpha)_n. For the fixed-core kernel, the uniform Dirichlet proportions of d independent unit exponentials are independent of their total Gamma(d,1); this is the same beta-gamma reduction as in the earlier affine theorem. Any common nonnegative-coefficient factor in all moment entries, or common scale to the power n, preserves the relevant determinant signs by homogeneity.

## 6. Scope, replay, and prior work

[Exact replay](check-bessel-harmonic-agent17.py) independently evaluates the bivariate kernel by two permutation expansions and exact Gaussian/Gamma monomial moments, checking its off-diagonal vanishing and equality of diagonal coefficients to a separate moment-transform computation. 120 cases at d=1,3/2,2,5/2,3,7/2,6, s up to 3, with zero and repeated nodes; additionally 360 radial-power cases p=1,2,3. All PASS. These are diagnostics, not premises of the theorem.

The classical Gegenbauer generating function and Gaussian harmonic orthogonality are explicitly reproved or reduced to elementary identities above. Zhu arXiv:2611.01172v1 (31 Oct 2026), Lemma 8.12, treats the numerical Stieltjes-preserving Lah transform; Theorem 8.10 treats fixed independent Laguerre component intensities. Those statements do not directly yield coefficientwise positivity when the random initial law is substituted inside the Laguerre composition and both time and initial-value scaling are formal variables. This theorem's new sufficient mechanism is separate harmonicity, Gaussian degree orthogonality, and positive planar continuation. Scoped priority not exhaustive.

The remaining arbitrary-index problem corresponds to replacing the radial factor S^p by general Schur products. General g=s_lambda s_mu has nonnegative monomial coefficients, and a single application of L to V^2 g is nonnegative (the cross term uses (x_i partial_i g-x_j partial_j g)/(x_i-x_j)>=0 by paired monomials), but this is not closed under further applications. Neither the present proof nor the finite tests justify such an extrapolation. In particular unrestricted independent-scale coefficientwise HT is already false at order three (see Agent51's prefix theorem). No full P1.7.3a/b solution or verified-count increment is claimed.
