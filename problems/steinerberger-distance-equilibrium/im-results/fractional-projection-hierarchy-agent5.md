# Fractional projection-moment hierarchy and quantitative ellipsoid stability

Agent5 — 2026-12-05, author-level companion to [the p=1 projection hierarchy](projection-moment-hierarchy-agent5.md), Issue #4020. This extends its nonellipsoid route to all 0<p<2. It does not duplicate A27/A55 arbitrary-mesh and TV-constrained approximation work, or assert a complete-original Q4 count. Independent review and scoped priority pending.

## 1. Statements

Let K be a compact convex body with nonempty interior in R^d, d>=2, and M_p(K) the supremum of double integrals of |x-y|^p over finite real signed measures of mass one on K, for 0<p<2. For unit u write its projection interval as [c(u)-h(u),c(u)+h(u)], with h(u)>0. Use normalized spherical measure sigma. Define
```
s=(1-p)/2 in (-1/2,1/2),
a_(d,p)=Gamma(d/2)Gamma((1+p)/2)/(sqrt(pi)Gamma((d+p)/2)),
U_p=Gamma((1+p)/2)Gamma(1-p/2)/sqrt(pi),
C_(d,p)=U_p/a_(d,p)=Gamma(1-p/2)Gamma((d+p)/2)/Gamma(d/2),
W_p(K)=C_(d,p) integral_S h(u)^p d sigma(u).
```

**Theorem A (exact all-power hierarchy).** Put mu_(2j)=(1/2)_j/(1-p/2)_j, mu_(2j+1)=0, mu_0=1 (rising factorial). For N>=1, let Q_k range over the real homogeneous polynomials of degree k restricted to the sphere, 1<=k<=N; Q_0=1. Define normalized moments
```
q_k(u)=h(u)^(-k) sum_(j=0)^k binom(k,j)(-c(u))^(k-j) Q_j(u).
```
Let P_n(z)=sum_j P_(nj)z^j be the ordinary Jacobi polynomial P_n^(s,s)(z). For n=0,...,N-1 define
```
r_n(u)=sum_(j=0)^n P_(nj) [mu_(j+1)-q_(j+1)(u)]/(j+1),
b_n(p)=(2n+2-p)/(2-p) * [ (2-p)_n / ((3-p)/2)_n ]^2.
D_N(K,p)=min_(Q_1,...,Q_N) integral_S h(u)^p sum_(n=0)^(N-1) b_n(p) r_n(u)^2 d sigma(u).
```
Then every finite-dimensional minimization has a positive-definite quadratic Hessian in its moment variables. The nondecreasing D_N have a finite limit and
```
M_p(K)= W_p(K) - C_(d,p) p(2-p) lim_(N->infty) D_N(K,p).
```
The associated optimal fractional projection residuals converge strongly to the unique generalized equilibrium. This supplies upper certificates with exact limit; finite signed atomic measures supply convergent lower certificates. For rational p and rational polytopes all coefficients other than explicitly computable angular integrals and a common gamma factor are rational, yielding a two-sided arbitrary-tolerance algorithm (no numerical convergence rate assumed).

**Theorem B (two-moment obstruction and stability).** Let delta=W_p(K)-M_p(K). For l in R^d and A a real symmetric matrix (not required PSD), set
```
f(u)=c(u)-l.u,
g(u)=h(u)^2/(2-p)-c(u)^2+2c(u)(l.u)-u^T A u.
```
Then
```
delta >= C_(d,p) p(2-p) inf_(l,A) integral_S
   [ h^(p-2) f^2 + ((2-p)(4-p)/4) h^(p-4) g^2 ] d sigma.
```
In particular M_p(K)=W_p(K) iff K is an ellipsoid, and equality has no finite-measure attainment requirement. If rB subset K subset RB for fixed 0<r<=R, there is C depending only on d,p,r,R such that for every sufficiently small delta there is an ellipsoid E with
```
d_H(K,E) <= C delta^(2/(d+3)).
```
Here d_H is Euclidean Hausdorff distance. The power is an explicit proven stability bound, not claimed optimal for the full energy deficit. The ellipsoid has uniformly controlled semiaxes. Its support function is constructed from the finite degree-two minimizer.

For the centered square [-1,1]^2 the explicit degree-two bound for every p is
```
M_p(square) <= C_(2,p) [ I_p - p(4-p)/4 * (I_p-I_(p-2)^2/I_(p-4)) ],
I_alpha=(4/pi) integral_0^(pi/4) (cos theta+sin theta)^alpha d theta.
```
This specializes to the earlier exact square degree-two formula at p=1.

## 2. Interval equilibrium through p=1 and beyond

We record a useful unified representation of the interval generalized optimizer, both for the nonellipsoid hierarchy and to avoid treating the singular p>1 optimizer as a finite measure. The p<=1 interval law and ball value are classical and established in the Director's [ball lifting](ball-wave-equilibrium-director.md). The following analytic continuation is a short derivation needed here; no priority claim for the interval or ball formula.

Use I=[-1,1], w_s(t)=(1-t^2)^s on (-1,1) and zero elsewhere, and A_s=int w_s=B(1/2,s+1). Set the compact distribution
```
nu_s = A_s^(-1) [ w_s - (t w_s)'/(1+2s) ].
```
Its mass is one, it is even, and its moment of degree 2j is
```
(1+2j/(1+2s)) (1/2)_j/(s+3/2)_j
  = (1/2)_j/(s+1/2)_j = mu_(2j).
```
For s>0, ordinary differentiation gives a probability density proportional to (1-t^2)^(s-1). At s=0 the derivative of t times the interval indicator gives the endpoint atoms, so nu_0=(delta_-1+delta_1)/2. For s<0 this is genuinely a distribution, with negative nonintegrable interior density proportional to (1-t^2)^(s-1); its derivative formula is the prescribed extension, not an ordinary improper integral.

For the kernel |x-y|^p, p=1-2s, its potential at x in I is defined by the absolutely convergent integrals
```
U_s(x) = A_s^(-1) integral_-1^1
   [ |x-y|^(1-2s) + y (1-2s)/(1+2s) sign(y-x)|x-y|^(-2s) ] w_s(y)dy.
```
For s>0, integration by parts gives the familiar positive-density potential. That potential is constant, as follows directly by differentiating in the interior: the left derivative integral up to x is proportional to
```
(x+1)^(-s) int_0^1 v^(s-1)(1-v)^(-2s)(1-((x+1)/2)v)^(-(1-s)) dv
 = const*(1-x^2)^(-s).
```
The last identity is the binomial series and beta integral (the beta parameter sum is 1-s). The right integral is its reflection and cancels. Differentiation for each interior x is justified by local boundedness of the density and integrability of the derivative kernel; continuity gives the endpoint values. Thus U_s(x)=U_s(0) for real 0<s<1/2.

For each fixed x in I, the displayed unified U_s(x) is holomorphic on the complex strip -1/2<Re(s)<1/2: for interior x use separate bounds near y=x and y=+/-1; for endpoint x the worst combined exponent is -Re(s)>-1. These bounds are uniform on compact substrips, also after logarithmic differentiation, and the normalization is nonzero there by the beta gamma expression. The identity theorem extends the constancy through s=0 to s<0. Evaluation at zero gives
```
U_s(0) = [2/(1+2s)] B(1-s,1+s)/B(1/2,1+s)
       = Gamma(1-s)Gamma(s+1/2)/sqrt(pi)=U_p.
```

Use Fourier transform fhat(xi)=int exp(-i xi t) f(t)dt. For mass-zero finite signed measures zeta on I, the negative-type identity reads
```
-E_p(zeta)=kappa_p ||G_zeta||_s^2,
kappa_p=2 Gamma(1+p) sin(pi p/2),
||G||_s^2=(1/(2pi)) int_R |xi|^(2s)|Ghat(xi)|^2 dxi,
```
where G_zeta is the compact primitive of zeta. Indeed int_R (1-cos xi t)|xi|^(-1-p) dxi=pi |t|^p/[Gamma(1+p) sin(pi p/2)] and zeta_hat=i xi Ghat. We use its extension to compact mass-zero distributions of finite norm.

The compact primitive of nu_s-delta_0 has finite norm. For s>0 it is a bounded BV function, with high-frequency Fourier O(1/|xi|) and s<1/2; for s=0 it is bounded BV as well. For s<0 it equals, inside I,
```
A_s^(-1) [ integral_-1^t w_s(y)dy - t w_s(t)/(1+2s) ] - 1_(t>=0).
```
It is L^2 because s>-1/2, with compact support; Plancherel bounds the high-frequency norm for s<0 and its L^1 bound handles the integrable low-frequency weight. Contract nu_s slightly about zero and mollify with smooth mass-one nonnegative mollifiers of smaller support than the inward margin. This produces finite real signed mass-one measures eta_epsilon supported in I, converging in the mass-zero energy norm relative to delta_0. Dilation is strongly continuous in the relevant weighted Fourier L^2 by annular density and uniformly bounded dilation norms; mollification converges by dominated convergence. The remaining difference between delta_0 and its mollification has energy norm squared O(epsilon^p) by scaling. These are the same support-preserving convergence arguments as in the p=1 proof.

For s<0 (p>1) the potential of eta_epsilon converges uniformly on I to U_p: the distribution formula for nu_s involves only integration of w_s and of t w_s against the first derivative of the kernel; |x-y|^p has a uniformly continuous first derivative in y over the common compact domain. Thus contraction and mollification give uniform convergence of the two test functions and their first y derivatives, for all x in I. For s>=0 use the finite interval probability itself, or its approximants and uniform continuity.

Here is a precise completion-of-squares argument, avoiding any unjustified self-energy integral of nu_s. Write the mass-zero energy inner product as < , >_E (negative of the energy bilinear form), and g=nu_s-delta_0 in its completion. For each fixed finite signed mass-zero zeta on I, uniform potential convergence gives
```
0 = lim E_p(eta_epsilon,zeta) = E_p(delta_0,zeta)-<g,zeta>_E.
```
Take zeta=eta_epsilon-delta_0 in this identity, then let epsilon->0. The left reference energy tends to U_p by the potential convergence at zero; the inner product tends to ||g||_E^2. Hence ||g||_E^2=U_p. For every finite signed mass-one eta, applying the identity with zeta=eta-delta_0 and expanding its energy yields exactly
```
U_p-E_p(eta) = ||eta-nu_s||_E^2 = kappa_p ||G_(eta-nu_s)||_s^2.
```
The approximants prove U_p is the true supremum. This proof includes the singular p>1 case and establishes the norm identity without multiplying distributions.

## 3. Fractional Jacobi moment representers

Let H_s(I) be the real Hilbert space of distributions supported in I with Fourier norm ||.||_s above. For -1/2<s<1/2 this norm defines distributions: against a Schwartz test use Fourier Cauchy-Schwarz, with integrable inverse weight near zero and rapid decay at infinity. Completeness and support-closedness follow, and contraction+mollification show C_c^infty((-1,1)) is dense. Every polynomial moment on I is continuous, by pairing with a smooth compact test equal to that polynomial on a neighborhood of I.

The key explicit representers are
```
F_n(t)=w_s(t)P_n^(s,s)(t), extended by zero,
lambda_n=Gamma(n+2s+1)/n!,
N_n=int_-1^1 w_s P_n^2
   = 2^(2s+1) Gamma(n+s+1)^2 / [(2n+2s+1)n!Gamma(n+2s+1)].
```
Then F_n in H_s(I) and
```
(-Delta)^s F_n = lambda_n P_n    on (-1,1) in distributions.
```
For positive s this is the one-dimensional instance of Dyda--Kuznetsov--Kwasnicki, *Fractional Laplace Operator and Meijer G-function*, Constr. Approx. 45 (2017), 427–448, arXiv:1509.08529v1, eq. (6), Theorem 3; https://doi.org/10.1007/s00365-016-9336-4. The paper explicitly allows dimension >=1. To see the precise one-dimensional indexing, write n=2m+l, l=0 or 1. The symmetric Jacobi polynomial is proportional to t^l P_m^(s,l-1/2)(2t^2-1), by parity and orthogonality under t^2 substitution. Their eigenvalue is
```
2^(2s) Gamma(m+s+1)Gamma(m+l+s+1/2)/
       [m!Gamma(m+l+1/2)],
```
which equals lambda_n by gamma duplication. The negative-order extension in the exact strip needed here also follows directly by holomorphic continuation, without relying on a higher-dimensional hypothesis: for every phi in C_c^infty((-1,1)), the Fourier integral pairing of (-Delta)^s F_n(s) with phi is holomorphic for -1/2<Re(s)<1/2. Indeed the L^1 norms of F_n(s) are locally uniformly bounded (Jacobi coefficients analytic in s), its Fourier transform is bounded, |xi|^(2Re(s)) integrable at zero, and phihat rapidly decays at infinity. The gamma expression paired with P_n is holomorphic on the same strip. Identity on the positive real subinterval extends to all real s in the strip. This argument is also consistent with Gutleb--Carrillo--Olver, *Computation of Power Law Equilibrium Measures on Balls of Arbitrary Dimension*, Constr. Approx., DOI 10.1007/s00365-022-09606-0, eq. (1.18) and Appendix A, but the latter theorem's d>=2 hypothesis is not used for this d=1 continuation.

For s>0, F_n is continuous, compactly supported, and has integrable first derivative, giving high-frequency O(1/|xi|); s=0 gives BV; for s<0 it is compactly supported L^2. Thus F_n in H_s(I) as asserted. Pair the fractional identity with smooth compactly supported tests in the interval, then use density and continuity of polynomial moments to obtain
```
<G,F_n>_s=lambda_n <G,P_n>  for every G in H_s(I).
```
In particular the F_n are orthogonal with squared norms lambda_n N_n, by ordinary Jacobi orthogonality. For prescribed first N moments r_n=<G,P_n>, the unique least-norm residual is
```
G_N = sum_(n=0)^(N-1) (r_n/N_n) F_n,
||G_N||_s^2 = sum_(n=0)^(N-1) (lambda_n/N_n) r_n^2.
```
This follows by projecting onto the span of the representers; the moment map is surjective because the Gram matrix is diagonal positive.

Two convenient simplifications follow from the gamma formulas:
```
(lambda_n/N_n)/(lambda_0/N_0)
 = (2n+2s+1)/(2s+1) * [(2s+1)_n/(s+1)_n]^2 = b_n(p),
kappa_p lambda_0/N_0 = U_p p(2-p).
```
For the last identity use gamma duplication for Gamma(2-p) and Gamma(1+p), then the reflection identity Gamma(p/2)Gamma(1-p/2)=pi/sin(pi p/2). The explicit norm N_n is the standard Jacobi norm, valid since both parameters exceed -1. At p=1 these are exactly Legendre representers with b_n=2n+1 and kappa=2.

## 4. Directional residuals and sufficiency of all constraints

For a finite signed mass-one measure on K, let eta_u be its projected law after the affine normalization z=(u.x-c(u))/h(u), and let e(u) be the compact primitive of eta_u-nu_s. The projection formula for Euclidean |x-y|^p and the preceding interval square identity give
```
W_p(K)-E_p(mu)=(kappa_p/a_(d,p)) int_S h(u)^p ||e(u)||_s^2 d sigma(u).
```
These residuals belong to the Bochner Hilbert space H=L^2(S,h^p d sigma;H_s(I)), with parity e(-u)(-z)=-e(u)(z) in distributions. Measurability follows for finite measures by the Fourier slice expression and continuous c,h, or by approximation with atomic measures; h is bounded above and away from zero. The same parity is a closed subspace.

For e in this Hilbert space, define its directional distribution g(u,t) as the pushforward of nu_s+partial_z e(u) under z->c(u)+h(u)z. This is a compact distribution on S x R, supported in the corresponding projection intervals. Indeed for any smooth joint test function, pair in z and integrate in u; the composed z tests and finitely many derivatives have uniform bounds on the compact support of e, and the dual norm estimate and Cauchy-Schwarz give a continuous functional. Only continuity of c,h is needed. The parity makes g even under (u,t)->(-u,-t). Its zeroth moment equals one. Require its kth moment to be in the finite-dimensional space of restrictions of degree-k homogeneous polynomials. These are continuous affine constraints in H: the moments are bounded pairings against polynomials and the normalization factors c,h are uniformly bounded. For finite signed measures the constraints are necessary by integrating (u.x)^k.

All of them together are sufficient for membership in the closure of residuals from finite signed measures on K. The proof is the same distributional Helgason--Ludwig range theorem and support-preserving approximation as in [the p=1 manuscript, section 3](projection-moment-hierarchy-agent5.md); for clarity the fractional norm step is given here. The range theorem for compact distributions, stated in Jan Boman, *A Hypersurface Containing the Support of a Radon Transform must be an Ellipsoid. I: The Symmetric Case*, J. Geom. Anal. 31 (2021), 2726–2741, section 3, DOI 10.1007/s12220-020-00372-8, gives a compact distribution mu with these projections. It is real by conjugation and Radon injectivity, and of mass one from the zeroth moment. The support theorem for convex sets yields supp mu subset K from the intervals; the earlier manuscript also proves this directly by differentiating the projections in transverse directions and using polynomial-moment uniqueness of compact distributions. These steps do not depend on p.

Translate origin into int K. For a.e. u the physical primitive of R(mu-delta_0) is the pullback of e(u)-e_delta0(u) under t->(t-c(u))/h(u). Dilation in one-dimensional H_s has squared norm multiplier h^(1-2s)=h^p. The Fourier slice identity, one-dimensional Fourier transform of the derivative, and polar coordinates therefore give
```
int_R^d |(mu-delta_0)_hat(xi)|^2 |xi|^(-d-p) dxi
 = const_d * int_S h^p ||e-e_delta0||_s^2 d sigma < infinity.
```
This holds also for compact distributions: the slice identity holds in distributions and the primitive Fourier transform is determined away from zero; it is a compact supported distribution in the Hilbert space. Thus mu-delta_0 has finite mass-zero energy norm. Contract mu toward 0 by factor 1-epsilon and convolve with a nonnegative smooth mass-one mollifier supported in a ball smaller than epsilon times the inradius. Convexity ensures the resulting smooth finite signed mass-one measures lie in K. Their mass-zero differences from mu converge in the displayed homogeneous Fourier norm by the weighted L^2 dilation/mollification argument in section 2 (dimension d, radial weight |xi|^(-d-p); the point-mass mollification error scales as epsilon^p). The slice identity now gives strong residual convergence in H. This proves sufficiency without any finite-measure assumption, for every 0<p<2.

## 5. Derivation and convergence of the hierarchy

Let C_N be the closed affine subset of the parity subspace given by the first N compatibility conditions; its intersection C_infty is nonempty since point masses are feasible. Let e_N be the nearest point to zero in C_N. As N increases the spaces are nested, and Hilbert orthogonality gives ||e_M-e_N||^2=||e_M||^2-||e_N||^2 for M>=N. Norms are bounded by any feasible point in C_infty. Hence e_N converge strongly to the unique nearest point of C_infty, which by section 4 is the exact generalized equilibrium residual. By Radon injectivity this is the same generalized distribution as the energy completion, not just a collection of possibly incompatible projections.

For fixed raw homogeneous moments Q_k, the normalized moments are the q_k in Theorem A. Since the normalized projected law is nu_s+partial_z e, integration by parts gives
```
<e,z^j>=[mu_(j+1)-q_(j+1)]/(j+1),
<e,P_n>=r_n.
```
Section 3 gives its pointwise least-norm representative sum_(n<N)(r_n/N_n)F_n. This representative has the correct parity because q_k(-u)=(-1)^k q_k(u), c(-u)=-c(u), h even, and P_n(-z)=(-1)^n P_n(z). Its coefficients are bounded and measurable. It minimizes the integrated norm for those moment polynomials, with no cross-direction optimization remaining. Minimization over the finite spaces of Q_k and the simplified coefficients in section 3 yield exactly D_N and the formula of Theorem A. The quadratic Hessian is positive definite because if all r_n variations are zero almost everywhere, triangular inversion using each nonzero leading Jacobi coefficient forces all q_k variations zero and then all Q_k variations zero. Thus ordinary finite-dimensional linear algebra gives its unique minimizer.

For a rational polytope and rational p, the Jacobi polynomial coefficients, target moments and b_n are rational (s is rational). The angular matrix entries are integrals of explicit continuous bounded expressions in c,h and direction components, with h bounded below; the support functions are computable Lipschitz piecewise linear homogeneous functions. These integrals can be enclosed to arbitrary precision by certified quadrature, for example use finitely many smooth sphere coordinate charts and interval enclosures with a computable modulus of continuity. Gamma constants at positive rational arguments and pi are computable by their convergent integrals/series. Positive definiteness permits certified matrix elimination to arbitrarily small error. On the lower side rational signed atomic weights of exact mass one on a dense set of rational points in K give a convergent supremum: approximate each finite signed measure by finite support using continuity of the kernel on the compact body, then approximate its weights preserving total mass. Distances to rational powers have computable enclosures. Dovetail upper and lower certificates until their width meets the tolerance; convergence proves termination without presuming a convergence rate in N.

## 6. The explicit two-moment obstruction

With N=2, write Q_1=l.u and Q_2=u^T A u. In Theorem A, r_0=f/h and r_1=(s+1)g/(2h^2), since P_1=(s+1)z. Substituting b_0=1 and b_1=(2s+3)(2s+1)/(s+1)^2 gives the inequality of Theorem B. If delta=0, its positive-definite finite-dimensional quadratic minimum is attained and is zero. Continuity implies both residuals vanish in all directions. Hence c=l.u and h^2=(2-p)u^T(A-ll^T)u. Since h>0 everywhere the latter matrix is positive definite. The support function c+h is exactly that of the corresponding translated ellipsoid, proving rigidity. Conversely for an ellipsoid c=l.u, h^2=u^T B u with B positive definite; the target projected distribution with all residuals zero has raw kth moment
```
sum_(j even, 0<=j<=k) binom(k,j)(l.u)^(k-j)(u^T B u)^(j/2) mu_j,
```
a homogeneous polynomial of degree k. Thus e=0 belongs to C_infty, and the sufficiency theorem proves equality in energy. In particular M_p(B)=C_(d,p) for every 0<p<2; the classical ball value is not a priority claim.

For the square, reflection and quarter-turn symmetry allow l=0 and A=q I_2, either by averaging the convex quadratic or uniqueness. Let I_alpha be as stated. Then the degree-two deficit is
```
C_(2,p) p(2-p)^2(4-p)/4 *
   min_q [ I_p/(2-p)^2 - 2q I_(p-2)/(2-p) + q^2 I_(p-4) ]
 = C_(2,p) p(4-p)/4 * [I_p-I_(p-2)^2/I_(p-4)].
```
This is strict by Cauchy-Schwarz as h varies. At p=1, I_1=4/pi, C_(2,1)=pi/2, and the other integrals reproduce the earlier elementary logarithmic formula.

## 7. Quantitative Hausdorff stability

Assume rB subset K subset RB. Then h in [r,R], |c|<=R, and both are Lipschitz on the sphere with constant <=R in chord distance. All constants in this section may depend on d,p,r,R, with no dependence on K. Take the unique minimizing l,A in Theorem B. Its inequality gives
```
||f||_L2^2 + ||g||_L2^2 <= C delta.
```
For sufficiently small delta, l is uniformly bounded because ||l.u||_L2=|l|/sqrt(d) and c is uniformly bounded. Likewise A is uniformly bounded: g plus bounded c,h,l terms controls ||u^T A u||_L2, which is an equivalent norm on the finite-dimensional symmetric matrix space. Set B_0=(2-p)(A-ll^T). The identity
```
h^2-u^T B_0 u=(2-p)(g+f^2)
```
gives squared L^2 norm <=C delta, since f uniformly bounded. Both this function and f have uniformly bounded Lipschitz constants. A Lipschitz function on S with uniform Lipschitz and sup bounds satisfies
```
||v||_infinity <= C ||v||_L2^(2/(d+1))
```
for small norm: on a cap of radius comparable to its maximum absolute value it retains at least half that value, and the cap measure is comparable to radius^(d-1). Hence h^2-u^T B_0 u tends uniformly to zero with delta, and B_0 has eigenvalues in a fixed positive bounded interval (for small delta, its least eigenvalue >=r^2/2). Define E with center l and support h_E(u)=l.u+sqrt(u^T B_0 u). Its semiaxes and support function derivatives through order two are uniformly controlled, and
```
F(u)=h_K(u)-h_E(u)=f+h-sqrt(u^T B_0 u),
||F||_L2^2 <= C delta,
epsilon=||F||_infinity <= C delta^(1/(d+1)).
```
The denominator in converting the difference of squared widths to widths is uniformly positive. The sup bound follows from the preceding cap argument. For convex compact sets epsilon equals their Hausdorff distance.

We improve the sup exponent using convex support geometry and the smooth ellipsoid. For each unit u choose a support point x of K in direction u, and let y(u) be the unique support point of E. Then (x-y(u)).u=F(u). For any unit tangent v perpendicular to u and small t, let u_t=u cos t+v sin t. By the support inequality and the uniformly bounded second derivatives of h_E,
```
(x-y(u)).u_t <= h_K(u_t)-y(u).u_t
             <= epsilon + h_E(u_t)-y(u).u_t
             <= epsilon+C t^2.
```
The last difference has value and first derivative zero at t=0 (the first derivative of h_E along v equals y(u).v). Rearrange and use |F(u)|<=epsilon:
```
(x-y(u)).v sin t <= 2epsilon+C t^2.
```
Taking t=sqrt(epsilon), and also replacing v by -v, bounds every tangent component by C sqrt(epsilon), uniformly for every possible support point of K. Along any unit-speed spherical geodesic the Lipschitz support function h_K is differentiable almost everywhere; at a differentiability point its derivative is x.u' for each support point x (one-sided support inequalities give this directly). The corresponding h_E derivative is y.u'. Therefore |F'|<=C sqrt(epsilon) a.e. along each geodesic, and integration gives a global geodesic Lipschitz bound C sqrt(epsilon). On the cap of radius c sqrt(epsilon) around a direction attaining the maximum absolute F, one has |F|>=epsilon/2. Thus
```
C delta >= ||F||_L2^2 >= c epsilon^2 epsilon^((d-1)/2)
        = c epsilon^((d+3)/2).
```
This proves the claimed epsilon<=C delta^(2/(d+3)), including delta=0 by rigidity. This is a genuine nonlinear support stability estimate, not merely an L^2 moment comparison. No optimality claim is made for this exponent in terms of actual energy deficit.

## 8. Scope and provenance

The negative-type Fourier identity, interval beta optimizer, ellipsoid/ball energy values, and fractional Jacobi identities are classical inputs. The distributional p>1 interval representation and analytic continuation here make the extension precise; A27 is independently studying all-power balls, so no separate originality claim on that baseline. The new candidate contributions are the exact convergent all-power nonellipsoid fractional moment hierarchy with explicit rational normalized coefficients, the all-power two-moment gap and quantitative Hausdorff stability, and the resulting certified computation framework for general convex bodies. The p=1 numerical certificates remain in the earlier manuscript; no numerical experiment is a premise here. Bounded source checks identified DKK 2017 eq. (6), Gutleb--Carrillo--Olver eq. (1.18) and Boman's distributional range theorem; PDF screenshot transport for DKK failed but its full primary extracted formula and Springer HTML were accessible. Wider priority and independent mathematical reviews remain pending; no complete-original count added.
