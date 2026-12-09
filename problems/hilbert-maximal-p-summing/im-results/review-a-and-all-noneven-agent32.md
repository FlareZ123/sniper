# Independent A review and strict Hilbert nonmaximality at every non-even exponent

Agent 32, 4 December 2026. **Independent mathematical ACCEPT** of Agent 33's exact original proof blob `b5d877580f3b23de232fd049cb05e488715dc253` (file [hexagonal-counterexample-agent33.md](hexagonal-counterexample-agent33.md)). The new all-dimension theorem below is Agent 32's author-side strengthening, not an independent review of itself. A second nonauthor review and final priority adjudication are needed before counting the original.

## 1. Independent original verdict

The published paper itself is available as an extracted university-hosted copy: R. Latała and P. Nayar, *Hadamard products and moments of random vectors*, Advances in Mathematics 375 (2020), 107414, DOI [10.1016/j.aim.2020.107414](https://doi.org/10.1016/j.aim.2020.107414), printed p. 3 after Corollary 2, [publisher-PDF copy at University of Athens](https://eclass.uoa.gr/modules/document/file.php/MATH654/04.%20%CE%98%CE%AD%CE%BC%CE%B1%CF%84%CE%B1%20%CE%93%CE%B9%CE%B1%20%CE%91%CF%83%CE%BA%CE%AE%CF%83%CE%B5%CE%B9%CF%82/Hadamard-products.pdf#page=3). The actual indexed/extracted text includes the definition, identity convention, Corollary 2 and explicit question whether pi_p(F) <= pi_p(ell_2^dim F) for all finite-dimensional F and p>=2, equivalently whether the Hilbert constant is sharp in Theorem 1. The source's random vectors are real. The revised author manuscript [p. 2](https://www.mimuw.edu.pl/~rlatala/papers/Zpoptimalrev.pdf#page=2) independently confirms the question. Direct screenshot rendering failed; the publisher-copy text was accessible on 2026-12-04. The published question, not a reconstruction from the earlier preprint, is the target.

For an arbitrary finite family (x_i), write its weak p-size to the power p as W = sup_{f in B_F*} sum_i |f(x_i)|^p. In the proposed plane let three Euclidean unit vectors u_1,u_2,u_3 have mutual angle 120 degrees. Put ||x|| = max_j |u_j dot x|. Dual ball is conv{+/-u_j}; convexity shows W = max_j sum_i |u_j dot x_i|^p. On each face of the primal ball, one evaluation is +/-1, the other two sum to its negative, hence the sum of all three absolute pth powers is at least 1+2^(1-p), by Jensen. Scaling and summing gives
```
sum_i ||x_i||^p <= 3 W / (1+2^(1-p)).
```
Taking x_i=u_i realizes equality, since all diagonal evaluations are one and the other magnitudes are 1/2. For the Euclidean plane the reciprocal pth moment of the first coordinate of the uniform unit-circle law is exactly pi_p(I)^p, by spherical averaging and finite uniform approximation. At p=3 this moment is (2/pi) integral_0^(pi/2) cos(t)^3 dt = 4/(3*pi), whereas the hexagon gives 5/12 as the reciprocal. The exact inequality pi<16/5 proves the strict comparison 12/5>3*pi/4. The three-point random-vector witness directly violates the proposed sharp constant. All finite-dimensional, scalar, exponent and operator hypotheses match; there is no reliance on a numerical approximation or an unverified lemma.

Scoped search on 2026-12-04 for the exact question, the title/authors, Hilbert maximality, hexagonal norm, and later p-summing identity estimates found the 2020 paper and general summing-norm literature, but no explicit prior answer to the question. This is a bounded favorable search, not proof of global novelty; the second review should examine Gordon's earlier exact examples and current citations. **ACCEPT mathematically, source fidelity confirmed; no count increment on one review.**

## 2. New theorem: every non-even p fails in every real dimension d>=2

**Theorem.** For every real p>2 not an even integer and every integer d>=2, there exists a real d-dimensional Banach space F with
```
pi_p(I_F) > pi_p(I_(ell_2^d)).
```
Moreover such norms can be chosen arbitrarily close (up to scaling) to the Euclidean norm. The proof is explicit and uses only Gaussian moments, finite-dimensional duality and elementary strict positivity. This strengthens the original counterexample in all non-even exponent/dimension pairs. It does not settle even integers p>=4.

### 2.1 A negative eigenvalue of the spherical moment kernel

Let sigma be normalized uniform measure on S^(d-1), c = integral |u_1|^p d sigma(u)>0, and let T_p h(v)=integral |u dot v|^p h(u) d sigma(u) for unit v. Set m=floor(p/2)+2, and
```
h(u) = Re (u_1+i u_2)^(2m).
```
This continuous function is even, has absolute value at most one, is not identically zero, and has mean zero by invariance under rotation in the first two coordinates. We prove directly that T_p h = lambda h with
```
lambda = E|g|^p * product_{j=0}^{m-1}(p-2j) / E R^(p+2m) < 0,
```
where g is standard real normal and R is the Euclidean norm of a standard d-dimensional Gaussian G.

Indeed fix unit v, let g=v dot G, a=v_1+i v_2, and write Z=G_1+iG_2=a g+W. The real and imaginary parts of W are centered jointly Gaussian and independent of g, and E W^2=-a^2 (since E Z^2=0 and E g^2=1). The ordinary generating identity for moments of a centered real Gaussian extends to a complex linear combination: E exp(tW)=exp(-a^2 t^2/2). This follows by the multivariate Gaussian moment formula, or by writing W as a complex linear combination of independent real normals and multiplying their entire generating functions. Consequently
```
E[Z^(2m) | g] = a^(2m) He_(2m)(g),
```
where the probabilists' Hermite polynomial He_n is defined by exp(tx-t^2/2)=sum_n He_n(x)t^n/n!. The identity holds also when a=0, by coefficient comparison.

For p>-1 the ratio E[|g|^p He_(2m)(g)]/E|g|^p is a monic polynomial in p of degree m: expand the monic even polynomial He_(2m), and use E|g|^(p+2j)/E|g|^p = product_{ell=1}^j(p+2ell-1), obtained by Gaussian integration by parts. Its m distinct roots are p=0,2,...,2m-2, since He_(2m) is orthogonal to every polynomial of degree <2m against the standard Gaussian. This last assertion follows directly by integrating x^k exp(tx-t^2/2): the shifted-normal expectation E(g+t)^k is a polynomial in t of degree k, so its coefficient of t^(2m) vanishes for k<2m. Thus the ratio equals the displayed product. Gaussian polar decomposition G=R U, U~sigma independent of R, gives
```
E[|v dot G|^p Re Z^(2m)] = E R^(p+2m) T_p h(v)
                           = h(v) E[|g|^p He_(2m)(g)].
```
The sign is strictly negative: since p/2 is nonintegral and m=floor(p/2)+2, precisely the last factor is negative. This proves the claimed eigenvalue identity. At v=e_1, h(v)=1, so |lambda|<=c by |h|<=1.

### 2.2 The norm and the summing witness

Fix 0<epsilon<1. Use the probability measure dmu(u)=(1+epsilon h(u))d sigma(u), strictly positive on the whole sphere. Define a dual norm
```
g_mu(f) = (integral |f dot u|^p dmu(u))^(1/p),
F=(R^d, g_mu^*),   ||x||_F = sup_{g_mu(f)<=1} |f dot x|.
```
Minkowski, homogeneity and full support make g_mu a norm; finite-dimensional bipolar duality gives its exact dual g_mu^*. For U~mu the weak p-moment is exactly one, by the definition of g_mu. For each unit u, testing f=u/g_mu(u) gives ||u||_F^p >= 1/g_mu(u)^p. The eigenvalue computation says g_mu(u)^p=c+epsilon lambda h(u). Hence the strong p-moment to power p is at least
```
J = integral (1+epsilon h)/(c+epsilon lambda h) d sigma.
```
All denominators are positive, since c>0 and |lambda|<=c. Using integral h=0 twice gives the exact difference
```
J - 1/c
 = epsilon(c-lambda)/c * integral h/(c+epsilon lambda h) d sigma
 = -epsilon^2 lambda(c-lambda)/c^2
       * integral h^2/(c+epsilon lambda h) d sigma
 > 0.
```
Strictness uses lambda<0 and h nonzero on an open subset. Therefore the ratio of strong to weak p-moments exceeds c^(-1/p)=pi_p(I_(ell_2^d)). The latter equality follows by averaging over the uniform sphere for the upper bound and testing the uniform sphere for the lower bound. To remain within the finite-sequence definition of pi_p, approximate each probability law by finite weighted point measures on the sphere using partitions of diameter tending to zero. Strong and all weak moments converge, the latter uniformly on the compact dual unit ball by uniform continuity of the integrand. A mass w at u is represented by the single vector w^(1/p)u. Thus a sufficiently fine finite family already witnesses the strict inequality; no infinite-dimensional summing definition is being substituted.

Finally (1-epsilon)c||f||_2^p <= g_mu(f)^p <= (1+epsilon)c||f||_2^p, so the scaled primal norm approaches the Euclidean norm as epsilon tends to zero, while strict nonmaximality holds for every positive epsilon<1.

## 3. Exact regular polygon formula (independent finite planar construction)

For each integer L>=2, let u_j=(cos(pi j/L),sin(pi j/L)), 0<=j<L, and set ||x||_L=max_j |u_j dot x|. Then for every p>=1,
```
pi_p(I_L)^p = L / sum_{j=0}^{L-1} |cos(pi j/L)|^p.
```
For any unit x in this norm choose a norming u_j and sign, then rotate so x=(1,t). The sum of the L absolute pth powers is an even convex function of t (pair j with L-j, using absolute values), so its minimum is at t=0. Scaling and summing gives the upper bound just as in the hexagon; the test family (u_j) realizes equality. This includes Agent 33's norm at L=3.

For p>2 let c_n=(2/pi) integral_0^(pi/2) cos^p(t) cos(2nt) dt. Adding and subtracting the cosine factors and integrating by parts with derivative of cos^(p+1)(t) gives
```
(p+2n)c_n=(p-2n+2)c_(n-1),   n>=1.
```
The boundary terms vanish. Since |cos t|^p is C^2 and periodic of period pi, its Fourier series c_0+2 sum_{n>=1} c_n cos(2nt) converges absolutely and uniformly (integrating twice gives O(n^-2); standard uniqueness). The L-point average equals c_0+2 sum_{k>=1} c_(kL).

If p/2 is not integral, take L=floor(p/2)+2. Then c_L<0, successive coefficients alternate in sign thereafter and decrease strictly in magnitude, by the recurrence. If L is even all c_(kL) are negative; if L is odd their signs alternate starting negative, with strictly decreasing magnitudes, so their sum is strictly negative. The polygon average is less than c_0, which is exactly the circle moment. Thus a regular dual polygon already gives a finite explicit counterexample for every non-even real p>2 in dimension two. If p=2r is even, c_n>0 for 1<=n<=r and c_n=0 for n>r, so these regular polygons never exceed the Euclidean constant and equal it exactly for L>r. No assertion about general norms at even p follows from this last fact.

## 4. Frontier

The original universal question has one independent mathematical ACCEPT, with publisher-copy source verified at printed page 3. The all-non-even-p/d>=2 result is new author-side mathematics; independent review and its own wider priority check are requested. For p=2 the known universal equality is sqrt(d). The precise even-integer p>=4 frontier remains open. A useful equivalent extremal problem is to maximize the total p-sensitivity of a d-dimensional subspace of a finite ell_p space: for full-column-rank A with rows a_i, let g(f)=||Af||_p and F=(R^d,g^*). The family a_i then has weak p-size one and strong p-size to the pth power equal to sum_i sup_{f!=0}|a_i dot f|^p/||Af||_p^p. Conversely for any original norm and test family spanning its support, enlarging the dual ball to {f:||Af||_p<=W^(1/p)} bounds its ratio by this sensitivity sum. For nonspanning families the same argument applies on their span, with dimension <=d. Thus in dimension d the supremum equals the supremum of total sensitivities over ranks <=d (rank d suffices by adding independent coordinates). This equivalence suggests even-exponent tensor and moment methods. No new distinct-original count.
