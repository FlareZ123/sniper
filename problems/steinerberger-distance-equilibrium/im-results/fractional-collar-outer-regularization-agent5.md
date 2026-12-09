# All-power thin spherical collars, sharp interior holes, and outer regularization of signed energy

Agent5 — 2026-12-05, author-level companion to [fractional projection hierarchy](fractional-projection-hierarchy-agent5.md) and [p=1 radial shells](radial-shell-hole-energy-agent5.md), Issue #4020. This manuscript concerns support restrictions and thin-collar geometry, not A27/A55 arbitrary-net and TV-constrained approximation. No new complete-original count. Independent review and scoped priority pending.

## 1. Statements

For compact nonempty K in R^d, d>=2, let M_p(K) be the supremum of double integrals of |x-y|^p over finite real signed measures of mass one on K, with 0<p<2. Write B=B_1, S=S^(d-1), q=p/2, alpha=(d-1)/2. As in the preceding fractional hierarchy,
```
M_p(B)=Gamma(1-q) Gamma(d/2+q)/Gamma(d/2).
```

**Theorem A (outer regularization).** Let K_epsilon={x:dist(x,K)<=epsilon} and fix any ball B' containing K_1. Let U be its generalized maximizing distribution, and let ||.||_E be the mass-zero energy norm (defined in section 2). Then
```
lim_(epsilon downarrow 0) M_p(K_epsilon)
 = M_p(B') - min{ ||T-U||_E^2 :
      T real compact distribution, supp T subset K, <T,1>=1,
      ||T-U||_E<infinity }.
```
The minimum exists and is unique. This is an exact characterization by *all* energy-admissible distributions supported on K, which may be strictly more than the energy closure of finite measures on K. For any compact K_n converging to K in Hausdorff distance,
```
M_p(K)<=liminf M_p(K_n)<=limsup M_p(K_n)
        <=lim_(epsilon downarrow 0) M_p(K_epsilon).
```
In particular if K is a full-dimensional compact convex body, its signed energy is Hausdorff-continuous at K by the support-preserving contraction argument of the fractional hierarchy. The formula also applies to arbitrary compact K without an interior hypothesis.

**Theorem B (exact thin spherical collar limit for all p).** Let C_epsilon={x:1-epsilon<=|x|<=1}, 0<epsilon<1. Set m to the largest integer satisfying
```
2m < d+p-1
```
(equivalently m=ceil(alpha+q)-1). Put C0=2^p B(alpha+q,alpha)/B(alpha,alpha), the sphere energy. Then
```
L_(d,p)=lim_(epsilon downarrow 0) M_p(C_epsilon)
 = C0 * m!/(1-q)_m * product_(j=1)^m [(2alpha+q-j)/(2alpha+2q-j)].
```
Empty products equal one, (a)_m denotes rising factorial. More generally the same formula with any integer 0<=l<=m in place of m is the optimum over the span of normal radius derivatives through order l on S, of mass one. An equivalent compact form for the ratio to ball energy is
```
n=d/2, a=m+1-q-n, G_q(z)=Gamma(z+q)/Gamma(z),
L_(d,p)/M_p(B) = G_q(n+a) G_q(n-a)/G_q(n)^2.
```
Here a=-q for even d and p<=1, a=1-q for even d and p>1, and a=1/2-q for odd d. Thus the ratio is one exactly for odd d and p=1, and strictly less than one otherwise. For fixed p along either parity of d, if a!=0,
```
1-L_(d,p)/M_p(B) ~ 2p a^2/d^2  as d->infinity.
```
If a=0 the deficit is identically zero. This includes and gives a shorter independent exact product derivation of the earlier p=1 even-dimensional Jacobi result. Furthermore L_(d,p)>M_p(S) iff d+p>3; equality holds when d+p<=3. Hence outer regularization is discontinuous at the sphere precisely in the former regime.

For any compact R subset [0,1] with 1 an accumulation point from below, and K_R={x:|x| in R},
```
lim_(epsilon downarrow 0) M_p(K_R intersect C_epsilon)=L_(d,p).
```
No spacing or thickness of R is required. If 1 is isolated, that limit is M_p(S).

**Theorem C (support and sharp holes).** Unless p=1 and d is odd, every proper compact K subset B satisfies M_p(K)<M_p(B). For x0 in int B, delta=1-|x0|, and 0<rho<=delta/2, in all these nonsaturated cases
```
M_p(B)-M_p(B minus B_open(x0,rho))
       ~_(d,p) rho^(2d+p) delta^(-d-p),
```
where ~_(d,p) means two-sided positive constant comparability, NOT asymptotic equality. For p=1 and odd d this deficit is zero. Analogous support and sharp-hole statements hold for affine ellipsoids, with constants also depending on their fixed condition numbers and scale. The full ball distribution formula is classical beta-distribution continuation; here it is used for the sharp support/hole consequences, not claimed as new.

## 2. Energy Hilbert space and general outer regularization

For finite real signed mass-zero measures nu of compact support the strict negative-type Fourier identity is
```
||nu||_E^2 = -E_p(nu)
   = c_(d,p) integral_R^d |nu_hat(xi)|^2 |xi|^(-d-p) dxi,
```
where c_(d,p)>0 is the conventional dimensional factor. Extend this norm to mass-zero compact distributions with finite right side. Convergence in this norm implies distribution convergence, because Fourier Cauchy-Schwarz pairs with the finite dual norm of any smooth compact test. In particular compact support restrictions are closed, and mass is continuous when supports lie in a fixed compact set (use a cutoff equal to one there). Conversely the weighted Fourier L^2 completion defines tempered distributions by the same Cauchy-Schwarz estimate against Schwartz tests. Restricting to distributions supported in a fixed compact set and of prescribed mass gives a closed affine space after subtracting one admissible mass-one reference. Realness is also closed.

For the containing ball B' the preceding fractional hierarchy proves a unique generalized optimizer U, with the exact identity
```
M_p(B')-E_p(mu)=||mu-U||_E^2
```
for every finite signed mass-one mu on B'. This follows by averaging the interval completion-of-squares identity, and extends continuously as an affine energy functional to its energy completion. The same completion contains every energy-admissible distribution supported in B', by inward homothety and mollification (proved in the preceding hierarchy). Thus optimization over supported distributions is well-defined by the displayed identity, not by multiplying distributions.

For each epsilon in (0,1], let A_epsilon be the closed affine energy closure of finite signed mass-one measures on K_epsilon, identified after subtracting U. The spaces are nonempty, nested decreasing, and contain a common point mass on K. If e_epsilon is the nearest point to zero in A_epsilon, orthogonality for nested affine spaces gives for 0<eta<=epsilon
```
||e_eta-e_epsilon||_E^2=||e_eta||_E^2-||e_epsilon||_E^2.
```
The norms are monotonically bounded by that of the common point mass. Along epsilon=1/j the projections are Cauchy and converge to the unique nearest point of the intersection; monotonicity handles the continuum. Every distribution represented in the intersection has support in all K_epsilon by distribution convergence, hence in K, and mass one.

Conversely, let T be any energy-admissible real mass-one distribution supported in K. Convolve with a nonnegative smooth mass-one mollifier supported in a ball of radius less than epsilon. This is a finite signed smooth measure on K_epsilon. As the mollifier radius tends to zero, convergence to T in the energy norm follows by dominated Fourier convergence on T-delta_x0 and by the point-mass mollification error O(radius^p) in squared norm. Hence T-U belongs to each A_epsilon. This proves equality of the intersection with precisely the distributions in Theorem A. The nearest point formula follows.

For Hausdorff convergence, the upper bound follows from K_n subset K_epsilon eventually for each epsilon. For the lower bound approximate each chosen finite signed mass-one measure on K by finite atomic ones with convergent energy (push to nearby finite nets and use the continuous kernel and fixed TV). Move each of these finitely many atoms to a nearby point of K_n, keeping the weights and mass. Their energy converges to the atomic energy. Taking the supremum proves lower semicontinuity. For convex K with interior every admissible distribution supported in K is in the energy closure of finite signed measures on K by the contraction/mollification argument; thus the outer and inner values coincide there. This is a general distinction between ordinary signed energy and its outer regularization, not a measure-attainment statement.

## 3. Sphere-supported distributions and admissible derivative orders

For C_epsilon or S, rotation averaging cannot decrease the affine energy: in the ball energy identity it is an average of isometries fixing U, and convexity of squared norm applies. The same holds for the space of admissible distributions supported on S by averaging distributionally or in the Hilbert space. Hence Theorem A for S, or directly the nested affine spaces of radial finite measures on C_epsilon, reduces the thin-collar limit to radial admissible mass-one distributions on S. The neighborhoods of S are two-sided collars rather than inner collars, but the same support argument applies; the converse for inner collars is established by inward divided differences below.

Let sigma_x be uniform probability on radius sqrt(x), x>0. Every rotation-invariant distribution supported on S is a finite linear combination of
```
D_j = (d/dx)^j sigma_x at x=1,  j=0,1,...,m'.
```
Indeed rotation-averaging an ambient test function gives a smooth function of radius near one; after using a cutoff equal to one near S, the induced one-dimensional distribution is supported at radius one. Such a distribution is a finite linear combination of derivatives of a point mass. The change to squared radius is an invertible smooth coordinate near one, preserving the span through each finite order. These D_j are linearly independent (test arbitrary radial jets), D_0 has mass one and all higher D_j have mass zero.

The exact energy-admissibility criterion for a combination with highest nonzero derivative order j is
```
2j < d+p-1.
```
Here the norm is relative to D_0 for mass-one combinations. To prove it, the Fourier transform of radius r uniform probability is
```
Phi_d(r R) = Gamma(d/2) (2/(r R))^(d/2-1) J_(d/2-1)(r R), R=|xi|,
```
by the standard spherical slice integral (or Bessel power series and beta moments). The classical fixed-order large-argument Bessel asymptotic and derivative recurrences, e.g. NIST DLMF sections 10.6 and 10.17, show for r in a fixed neighborhood of 1:
```
(d/dr)^j Phi_d(r R)
 = c_d r^(-(d-1)/2) R^(j-(d-1)/2)
   cos(r R - (d-1)pi/4 + j pi/2)
   + O_(d,j)(R^(j-(d+1)/2)),
```
where c_d!=0. In squared-radius derivatives the same leading term is multiplied by (2r)^(-j), because lower r derivatives have one less power of R. For a finite combination with highest nonzero j>=1 at r=1, the leading term cannot be canceled by the lower orders. For the radial mass-zero norm, polar coordinates give a positive factor times integral_0^infty |hat nu(R)|^2 R^(-1-p)dR. Near zero, each mass-zero radial combination has transform O(R^2), so it converges. At infinity the leading squared envelope contributes power R^(2j-d-p), which is integrable precisely when 2j<d+p-1. If this fails, restrict to a fixed positive fraction of every sufficiently large period on which the leading cosine has absolute value >=1/2; the lower-order error is then negligible and the integral diverges (also in the equality/log case). For j=0 the reference sphere itself is admissible. This proves necessity and sufficiency.

For all admissible j, the derivatives of r->sigma_(r^2) up to j exist in the mass-zero affine energy Hilbert space (for j=0 subtract a fixed sphere). Their transforms have the uniform high-frequency bounds just shown and uniform O(R^2) near zero for derivatives of positive order; dominated convergence establishes continuity of each derivative, and differentiation in norm follows by integrating the pointwise derivative with this domination. The same holds in squared radius. Consequently for any j+1 distinct squared radii approaching 1 from below (no spacing hypothesis), j! times their divided difference of sigma_x converges in energy norm to D_j. This uses the integral divided-difference representation as an average of the jth derivative. For j>=1 these approximants have mass zero. For j=0 take the single sphere. Thus every mass-one linear combination of admissible D_0,...,D_m lies in the energy closure of every inner collar and, if 1 is a lower accumulation point of R, every K_R intersect C_epsilon. Conversely any distribution in the decreasing inner-collar closure intersection is supported on S and admissible, by the nested projection argument from section 2. This proves the exact reduction to the finite-dimensional affine family and the radial accumulation statement once its optimum is calculated. No finite measure on the sphere realizes the higher derivatives themselves.

## 4. Explicit mixed radius derivatives of the sphere energy kernel

Let K(x,y)=E_p(sigma_x,sigma_y) for x,y>0, where sigma_x has radius sqrt(x). It is symmetric and homogeneous of degree q=p/2 in x,y. For an admissible m (2m<d+p-1), K is C^(2m) near (1,1). Indeed derivatives through order j of |r u-s v|^p away from coincidence are bounded by C(1+|r u-s v|^(p-j)) for r,s in a compact positive interval. Since |r u-s v|^2=(r-s)^2+rs|u-v|^2, the singularities are uniformly dominated by an integrable angular power near u=v exactly when j<d+p-1. Differentiation under the spherical integral follows by dominated convergence (coincidence is measure zero). Smooth change to squared radii preserves this regularity.

For 0<x<y the spherical mean formula is
```
K(x,y)=y^q _2F_1(-q,b;c;x/y),
b=1-d/2-q=1/2-alpha-q,
c=d/2.
```
One derivation: Taylor-expand the function |z|^(2q) at a point of radius sqrt(y), average its value after displacement of length sqrt(x) over uniform directions. The spherical mean series has coefficient x^j Delta^j/(4^j j!(d/2)_j); this follows by isotropic moment pairing, or the even moments E[(u.v)^(2j)]=(1/2)_j/(d/2)_j for unit v. Repeated Laplacians of the radial power give 4^j(-q)_j(1-d/2-q)_j |z|^(2q-2j). The expansion converges for x<y: for complex displacement radius of modulus less than sqrt(y), each quadratic y-2 sqrt(y) r u_1+r^2 has its roots on the circle |r|=sqrt(y), so the analytic branch of its qth power at zero is uniformly bounded on smaller closed disks. Termwise angular averaging is justified. This proves the stated hypergeometric formula.

At x=y=1 the angular variable (1-u.v)/2 has Beta(alpha,alpha) law, so
```
K(1,1)=C0=2^p B(alpha+q,alpha)/B(alpha,alpha).
```
For n<=2m put H=c-(-q)-b=d+p-1=2alpha+2q. Differentiate the hypergeometric series in x then take x up to 1. Gauss's summation formula applies since the excess H-n>0 (the Pochhammer factors may vanish at terminating parameters; use continuity or the terminating identity). Relative to K(1,1), the derivative is
```
partial_x^n K(1,1)/C0
 = (-q)_n (b)_n Gamma(H-n)/Gamma(H)
 = (-1)^n (-q)_n (b)_n/(2b)_n,
```
because 2b=1-H. The smoothness already proved ensures the boundary derivative equals the two-sided derivative. All denominators (2b)_n for n<=2m are nonzero: if 2b is a nonpositive integer, its first vanishing rising factor occurs at n=H, larger than 2m. Also (b)_i nonzero for i<=m, since if b is a nonpositive integer then b<=-m by admissibility.

Write E_ij=partial_x^i partial_y^j K(1,1) for i+j<=2m. Homogeneity gives x K_x+y K_y=qK, hence
```
E_(i+1,j)+E_(i,j+1)=(q-i-j) E_ij.
```
From E_n0 this determines all mixed derivatives successively. The explicit expression satisfying these recurrences and boundary values is
```
E_ij/C0 = q falling_(i+j) * (b)_i (b)_j/(2b)_(i+j)
         = (-1)^(i+j) (-q)_(i+j) (b)_i (b)_j/(2b)_(i+j).
```
Indeed the sum of the two next factors introduces (b+i)+(b+j)=2b+i+j, canceling the extra denominator. This proves the formula for all needed entries, including p=1 resonances; no assumption of a noninteger hypergeometric connection exponent is used.

The entries E_ij are the affine/bilinear energy pairings of D_i,D_j. To see this without an ill-defined product of distributions, take finite divided differences of the two sphere parameters. The energy of each finite pair is the corresponding mixed divided difference of K; by its C^(2m) regularity they converge to E_ij (including factorial normalization). At the same time the distributions converge in the energy Hilbert space by section 3, so the pairings agree with the extended affine energy. In particular the block (E_ij)_(1<=i,j<=m) is strictly negative definite: on mass-zero combinations it is minus the squared norm, and the distributions D_1,...,D_m are linearly independent. Thus the maximum on the mass-one affine family D_0+sum_(j>=1) v_j D_j is attained in the completion and is
```
L = E_00 - E_0,* E_*,*^(-1) E_*,0
  = det(E_ij)_(0<=i,j<=m) / det(E_ij)_(1<=i,j<=m).
```
For m=0 this is simply C0.

## 5. Elementary beta-Hankel determinant and closed product

The preceding Gram entries factor into diagonal factors (-1)^i(b)_i and a Hankel matrix with moments
```
h_n = (A)_n/(C)_n,   A=-q, C=2b=1-2alpha-2q, B=C-A=1-2alpha-q.
```
The diagonal factors cancel in the Schur-complement determinant ratio since the zeroth diagonal factor is 1. To evaluate the remaining ratio we give an elementary polynomial determinant identity, so no use of a positive beta measure at negative parameters is required.

For generic A,B and C=A+B, let
```
D_N(A,B)=det[(A)_(i+j)/(C)_(i+j)]_(0<=i,j<N).
```
Then
```
D_N(A,B)= product_(i=0)^(N-1) [ i! (A)_i (B)_i/(C)_(N+i-1) ].
```
Proof: take (A)_i/(C)_i out of row i, then multiply that row by (C+i)_(N-1). The resulting matrix is the evaluation at x=i of the polynomials
```
P_j(x)=(A+x)_j (C+x+j)_(N-1-j), 0<=j<N,
```
each of degree N-1 or lower. Its determinant is the Vandermonde of the evaluation points times the determinant of their monomial coefficient matrix. To calculate the latter, evaluate instead at x_k=-A-k, 0<=k<N: the matrix is triangular because (-k)_j=0 for j>k, with diagonal (-1)^k k! (B)_(N-1-k). The Vandermonde at these decreasing integer-spaced points is (-1)^(N(N-1)/2) product_(k=0)^(N-1) k!, so the coefficient determinant equals product_(j=0)^(N-1) (B)_j. At x=i the Vandermonde is product i!. Undo the row scaling to obtain the identity. It is an identity of rational functions, so extends to all parameters with nonvanishing denominators. In the present application those denominators involve (C)_j only through j<=2m and are nonzero by section 4.

The full Hankel determinant is D_(m+1)(A,B). The submatrix indexed 1..m has determinant h_2^m D_m(A+2,B), because h_(i+j+2)=h_2 (A+2)_(i+j)/(C+2)_(i+j). For m>=1 the admissibility condition ensures h_2 nonzero, and the negative-definite Gram block ensures the subdeterminant nonzero. The quotient simplifies:
```
D_(m+1)(A,B) / [h_2^m D_m(A+2,B)]
   = m! (B)_m / [(A+1)_m (C)_m].
```
For explicit cancellation, the numerator is product_(i=0)^m i! (A)_i(B)_i/(C)_(m+i). The denominator is product_(i=0)^(m-1) i! (A)_(i+2)(B)_i/(C)_(m+i+1). The remaining telescoping factors are (C+m)_m/[(A)_m(A+1)_m], which give the quotient displayed. Inserting A,B,C yields Theorem B exactly. All computations are symbolic; a small independent exact rational checker is in [the companion script](../sims/agent5_fractional_collar.py), with 1175 Schur complements and all negative mass-zero pivots checked. This finite check is not a premise of the formula.

For the alternative gamma ratio, substitute the beta expression for C0 and the ball value. With n=d/2 and alpha=n-1/2, gamma duplication cancels the 2^p factor and yields
```
L/M_p(B) = [Gamma(n)/Gamma(n+q)]^2
           * Gamma(m+1)/Gamma(m+1-q)
           * Gamma(2n-1+2q-m)/Gamma(2n-1+q-m).
```
Setting a=m+1-q-n gives the compact G_q form. All arguments are positive. Since (log G_q)''(z)=psi'(z+q)-psi'(z)<0 (the trigamma series is strictly decreasing on positive z), log G_q is strictly concave. The ratio is at most one, with equality iff a=0. Substituting the admissible maximum m gives the parity cases stated in Theorem B.

For fixed p and parity, a is fixed. The trigamma asymptotic psi'(z)=z^(-1)+(1/2)z^(-2)+O(z^-3), or the integral test on its derivative series, implies (log G_q)''(z)=-q/z^2+O(z^-3). The symmetric second difference at n plus/minus a is therefore -q a^2/n^2+O(n^-3). Exponentiation gives 1-L/M_p(B)~q a^2/n^2=2p a^2/d^2 when a!=0, and exact zero otherwise.

Finally if m=0, L=C0=M_p(S), the latter equality following by rotational averaging. If m>=1, the family D_0+vD_1 strictly improves energy, because E_01=q C0>0 and E_11<0. Equivalently its one-derivative Schur complement exceeds C0. The condition m>=1 is exactly d+p>3, proving the discontinuity threshold. This applies to both inner collars and the usual outer neighborhoods by section 2.

## 6. Ball optimizer support via normalized beta distributions

For clarity and support information, define the entire compact distribution family in beta
```
T_beta=(1-|x|^2)_+^(beta-1)/Gamma(beta).
```
For Re beta>0 this is the ordinary integrable density on B. Its continuation can be constructed directly: in the radial coordinate v=1-|x|^2, pair with the angular average of a smooth test and radial Jacobian. Near v=0 this is a smooth function of v. Subtract a sufficiently long Taylor polynomial with a smooth cutoff equal to one near zero, integrate the remaining v^(beta-1) times that function, and add the meromorphic integrals of the subtracted monomials. Each possible pole at beta=0,-1,-2,... is simple and canceled by the zero of 1/Gamma(beta). Away from v=0 the integral is holomorphic for all beta (the center v=1 has an integrable radial Jacobian). This defines the entire distribution family independently of the cutoff by continuation. It is supported in B, and on the interior equals the ordinary smooth density (1-|x|^2)^(beta-1)/Gamma(beta), including zero at nonpositive integral beta.

For Re beta>0 the projected density is obtained by integrating the perpendicular (d-1)-dimensional ball:
```
pi_u# T_beta = pi^((d-1)/2)
   (1-t^2)_+^(beta+(d-1)/2-1) / Gamma(beta+(d-1)/2).
```
The equality continues distributionally by holomorphy. Take beta=1-(d+p)/2 and multiply T_beta by Gamma(1-p/2)/pi^(d/2). Since beta+(d-1)/2=(1-p)/2=s, every projection is the normalized beta distribution nu_s of the fractional hierarchy (for s>0 this is its ordinary density, and equality for all s in the strip follows by analytic continuation of the derivative representation). By Radon injectivity this is the unique ball optimizer U. Thus its interior density is
```
U(x)= Gamma(1-p/2)/[pi^(d/2) Gamma(1-(d+p)/2)]
      (1-|x|^2)^(-(d+p)/2).
```
This is an interior identity, not an ordinary finite measure on B. Its coefficient is nonzero except when d+p is an even positive integer, which in the range 0<p<2 means exactly odd d and p=1. In all other cases it is smooth and of constant nonzero sign on int B, so the distribution support is all B. If a proper compact K subset B had M_p(K)=M_p(B), its maximizing finite signed measures would converge to U in energy by the ball identity, hence distributionally with support still in K. This contradicts full support. For p=1 odd d the earlier shell manuscript proves the exact radial saturation classification and full inner-collar saturation (also Theorem B).

## 7. Sharp interior hole loss

In a full-support case, let delta,rho,x0 be as in Theorem C. For a fixed smooth nonnegative nonzero bump phi supported in the open unit ball, set phi_rho(x)=phi((x-x0)/rho). Every finite supported mass-one candidate mu for the punctured ball pairs to zero with phi_rho. On its support, 1-|x|^2 is comparable to delta with absolute constants because rho<=delta/2. The interior density formula and its constant sign give
```
|<U-mu,phi_rho>| >= c_(d,p) rho^d delta^(-(d+p)/2).
```
The homogeneous dual Fourier norm of phi_rho with weight |xi|^(d+p) has square root scaling rho^(-p/2). By Fourier Cauchy-Schwarz, ||U-mu||_E^2 >= c rho^(2d+p) delta^(-d-p), the desired lower bound.

For the upper bound use inward contraction and smooth mollification approximants mu_j to U supported in B, as in the fractional hierarchy. They converge in energy, and their densities converge uniformly to the interior density of U on the closed hole: for large j the contraction and convolution sample only a compact interior neighborhood, where U is smooth. Thus for sufficiently large j the absolute density on the hole is bounded by C_(d,p) delta^(-(d+p)/2). Remove the restriction lambda_j of mu_j to the open hole, replacing it by lambda_j(B_open) delta_z for a fixed boundary point z of the hole. This preserves mass and gives a finite signed measure in the punctured ball. The correction nu_j has mass zero, support diameter at most 2rho, and TV at most C rho^d delta^(-(d+p)/2). Hence
```
||nu_j||_E^2 = -E_p(nu_j) <= (2rho)^p ||nu_j||_TV^2
            <= C rho^(2d+p) delta^(-d-p).
```
The triangle inequality and mu_j->U in energy establish the upper bound. In the exceptional odd d,p=1 case a full inner collar remains, so the deficit is zero.

For a fixed affine ellipsoid A B+l, the fractional hierarchy identifies its optimizer as the affine pushforward of U (every directional normalized projection is nu_s). Its interior density is the above density at A^(-1)(x-l), divided by |det A|. It has full support in the same cases. The energy norm under an invertible linear map is comparable to the original norm, with constants from its singular values (change variables in the weighted Fourier integral). The direct bump/removal proof therefore extends to Euclidean holes inside an ellipsoid with delta the Euclidean boundary distance, using the comparability of 1-|A^(-1)(x-l)| and delta and the corresponding uniform interior density bounds. In the exceptional case the affine inner collar remains and has zero deficit. Constants may depend on the fixed ellipsoid's singular values; no eccentricity-uniform assertion is made.

## 8. Provenance and scope

The classical ball value, normalized beta family, spherical Bessel formula, Gauss summation and negative-type Fourier norm are credited inputs. The novel candidate contributions are the general outer-regularization identity and Hausdorff bounds, exact all-power admissible thin-collar energy product (elementary beta-Hankel factorization), sharp parity-dependent large-dimensional deficit, radial accumulation stability, and all-power proper-support and sharp local-hole consequences. The classical distributional kernel itself is not a priority claim; A27 is independently studying all-power ball and mesh estimates. The earlier p=1 shell results are consistent and independently derived. No numerical experiment is a premise; the finite checker verifies exact rational Gram algebra for additional confidence. No general closed-form energy for nonellipsoidal bodies, no arbitrary mesh rate, no finite signed attainment for collars, and no new complete-original Q4 count are claimed. Independent mathematical reviews and wider novelty remain open.
