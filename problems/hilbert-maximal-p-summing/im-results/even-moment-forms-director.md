# Even-exponent Hilbert maximality: all real planes at p=4 and unconditional spaces at every even p

Director, 2026-12-04. **Analytic companion theorem; independent review and scoped priority assessment pending.** This addresses the even-exponent frontier of the Latała–Nayar 2020 question after Corollary 2, published p. 3. It does not give a new original count. The original universal negative candidate is Agent33's [hexagonal counterexample](hexagonal-counterexample-agent33.md), exact b5d877580f3b23de232fd049cb05e488715dc253; Agent32's [independent A and all-non-even theorem](review-a-and-all-noneven-agent32.md), exact 160e5b684fbcd1e53aedb0c3b23ae1eaa0c39788, already settles every non-even p>2 in every real dimension >=2 at the author-side level. We do not repeat that construction.

## 1. Statements

Let H(d,2k) denote the 2k-th power of the summing norm of the real Euclidean identity:
```
H(d,2k) = 1/E|U_1|^(2k) = product_(j=0)^(k-1) (d+2j)/(1+2j),
```
where U is uniform on the unit sphere in R^d.

**Theorem A (moment form criterion).** Let a_1,...,a_N be real row vectors of rank r, k>=1, and identify their span with R^r. If the polynomial
```
P(f)=sum_i (a_i dot f)^(2k)
```
becomes invariant under all individual coordinate sign flips in some linear coordinates on the dual space, then their total 2k-sensitivity satisfies
```
S=sum_i sup_(f != 0) |a_i dot f|^(2k)/P(f) <= H(r,2k).
```
Consequently every real d-dimensional Banach space whose norm is invariant under the coordinate sign changes in some basis satisfies
```
pi_(2k)(I_F)^(2k) <= H(d,2k).
```
No assumption of such symmetry is needed for an individual family whose moment form satisfies the criterion. The constant is sharp, attained by Euclidean spaces.

**Theorem B (all real planes, fourth summing norm).** For every real two-dimensional Banach space F,
```
pi_4(I_F)^4 <= 8/3 = pi_4(I_(ell_2^2))^4.
```
For a full-rank planar family of rows, its total fourth sensitivity is 8/3 if and only if its positive binary quartic P is the square of a positive-definite quadratic form. Otherwise its total fourth sensitivity is strictly less than 8/3. In particular Hilbert maximality is true at (d,p)=(2,4), unlike every non-even p>2.

**Theorem C (planar equality criterion).** A real planar norm has pi_4(I_F)^4=8/3 if and only if in some Euclidean coordinates it satisfies ||x||_F<=|x| and admits finitely many Euclidean unit contact vectors v_i (||v_i||_F=1) and positive weights w_i summing to one such that
```
sum_i w_i (v_i dot f)^4 = (3/8)|f|^4     for every f in R^2.
```
Thus the extremizers are not only Euclidean norms (regular dual polygons with at least three axes also attain the bound).

## 2. From sensitivity to summing constants

For a nonzero finite family x_i in F let E be its span, r=dim E, and take any linear coordinates on E. Its weak p-size to the p-th power is
```
W = sup_(f in B_(E*)) sum_i |x_i dot f|^p > 0.
```
This equals the corresponding weak size in F by Hahn–Banach. Set g(f)=(sum_i |x_i dot f|^p)^(1/p), a norm on E* since the rows span E. For f in B_(E*), g(f)<=W^(1/p), so for each i
```
||x_i||_F^p <= W sup_(g(f)<=1) |x_i dot f|^p.
```
Hence the strong/weak p-power ratio is at most S. Conversely, for any spanning rows a_i take F to be the dual of the normed space (R^r,g); then W=1 and the ratio equals S. These statements also hold after a change of dual coordinates, because the row coordinates transform contragrediently and the pairing and supremum are unchanged. This is the sensitivity reformulation in Agent32's proof, recalled here to keep the argument self-contained. For a rank-one family S=1.

For a real Euclidean space, uniform spherical integration gives W >= E|U_1|^(2k) sum_i |x_i|^(2k). Conversely, uniform finite weighted approximations to the unit-sphere law converge uniformly in the dual unit vector, giving the reverse bound. The sphere moment formula follows from G=R U for a standard d-dimensional Gaussian: E G_1^(2k)=product_(j=0)^(k-1)(1+2j) and E R^(2k)=product_(j=0)^(k-1)(d+2j), by integration by parts of the one-dimensional Gaussian and chi-square densities. H increases with dimension.

## 3. Monomial Cauchy bound (Theorem A)

Choose the coordinates in the hypothesis, and for a multiindex alpha of length r and total degree k put M_alpha=sum_i a_i^(2alpha), using monomial notation and the multinomial C(n,beta)=n!/prod_j beta_j!. Since the polynomial has no monomials with any odd exponent, its multinomial expansion is exactly
```
P(f)=sum_(|alpha|=k) C(2k,2alpha) M_alpha f^(2alpha).
```
All coefficients c_alpha=C(2k,2alpha) M_alpha are nonnegative. If c_alpha=0, then a_i^alpha=0 for every i, since M_alpha is a sum of squares. Expand (a_i dot f)^k=sum C(k,alpha) a_i^alpha f^alpha and omit the zero terms. Weighted Cauchy–Schwarz gives
```
|(a_i dot f)|^(2k)
 <= P(f) * sum_(c_alpha>0) C(k,alpha)^2 a_i^(2alpha)/c_alpha.
```
This holds for every real f, with no division by a zero coefficient. Taking supremums and summing in i gives
```
S <= sum_(M_alpha>0) C(k,alpha)^2/C(2k,2alpha)
  <= sum_(|alpha|=k) C(k,alpha)^2/C(2k,2alpha).
```
The last sum equals
```
(k!^2/(2k)!) * sum_(|alpha|=k) product_j binom(2alpha_j,alpha_j)
 = (k!^2/(2k)!) * [t^k](1-4t)^(-r/2)
 = (r/2)_k/(1/2)_k = H(r,2k),
```
where (z)_k is the rising factorial. The generating function is the ordinary binomial series (1-4t)^(-1/2)=sum binom(2j,j)t^j, and (1/2)_k=(2k)!/(4^k k!). This proves the family criterion.

Now suppose the entire F norm is coordinate-sign invariant in some basis. Given a test family, replace it by all 2^d sign copies, each scaled by 2^(-d/(2k)). Its strong 2k-power sum is unchanged, and its weak power W' is at most W: each sign map preserves the dual ball, and the new weak power is a supremum of averages of the old weak test expression evaluated at sign copies of the dual vector. The new family has an unconditional moment form. If not full rank, its span is a coordinate subspace: for each occurring nonzero coordinate, subtract the corresponding sign flip of a row to isolate that axis. In its span the criterion applies and H(r,2k)<=H(d,2k). Thus strong<=W'H(d,2k)<=W H(d,2k), proving Theorem A for every test family.

## 4. Every positive binary quartic has the required coordinates

A spanning family of real planar rows has P(f)>0 for f!=0. A positive homogeneous real binary quartic factors as the product of two positive-definite real quadratic forms: P(t,1) has positive leading coefficient and no real roots; pair its four complex roots into conjugate pairs with multiplicity. For each pair z,conjugate(z), the homogeneous factor (s-Re(z)t)^2+(Im(z))^2 t^2 is positive definite, and the positive leading coefficient may be absorbed into one factor. The polynomial identity holds by homogenization. This uses the fundamental theorem of algebra, including repeated roots.

Write the two factors as symmetric positive-definite matrices Q1,Q2. Whiten Q1 by its inverse positive square root and then orthogonally diagonalize the resulting real symmetric Q2. In these dual coordinates P is
```
P(s,t) = A s^4 + B s^2 t^2 + C t^4,   A,B,C>0.
```
Indeed the product is of two positive diagonal quadratic forms. This proves the hypothesis of Theorem A in every full-rank planar case. For r=2,k=2 its bound is (2*4)/(1*3)=8/3; rank-one cases have ratio at most 1. Thus Theorem B follows for every planar norm, without assuming any geometric symmetry of the norm.

For the sensitivity equality claim, in these coordinates sum_i a_i1^4=A, sum_i a_i2^4=C, sum_i a_i1^2 a_i2^2=B/6. The Cauchy inequality used above is explicitly
```
(a_i1 s+a_i2 t)^4 <= P(s,t) *
 (a_i1^4/A + 4 a_i1^2 a_i2^2/B + a_i2^4/C).
```
The sum of its upper bounds is 1+4/6+1=8/3. If total sensitivity equals this number, each individual bound must be attained, since every term is bounded above and the finite sum of slacks is zero. Supremums attain on the compact g-unit sphere. Since B/6>0 there exists an i with a_i1 a_i2!=0. For that row equality in Cauchy–Schwarz requires the vectors
```
(s^2 sqrt(A), st sqrt(B), t^2 sqrt(C))
(a_i1^2/sqrt(A), 2 a_i1 a_i2/sqrt(B), a_i2^2/sqrt(C))
```
to be proportional. The proportionality is nonzero and positive by the first coordinate, and neither s nor t vanishes. Squaring the middle coordinate relation and multiplying the first and last relations gives B^2=4AC, hence B=2 sqrt(AC). This means P=(sqrt(A)s^2+sqrt(C)t^2)^2. Conversely if P is the square of a positive quadratic, whiten that quadratic to obtain P(f)=|f|^4. The total sensitivity then equals sum_i |a_i|^4, and spherical averaging P(f)=1 over unit f gives sum_i |a_i|^4=8/3. This establishes the iff, invariant under linear coordinates.

## 5. Equality for the planar norm (Theorem C)

First the fourth summing norm is attained by a finite test family. Normalize nonzero test rows to the F-unit circle and weight them in proportion to their original fourth norm powers. Minimizing the weak moment over probability measures on the compact F-unit circle gives exactly the reciprocal of pi_4^4. Only the five fourth-degree monomial moments matter, and their possible vectors form the compact convex hull of the continuous moment curve in R^5 (by Carathéodory's theorem). The weak moment, a supremum of linear forms over the compact F-dual unit ball, is continuous in these five moments and strictly positive on the compact hull: zero would force every coordinate fourth moment to vanish, which is impossible on the unit circle. The minimum is attained and is realized by a finite measure with at most six atoms. Weighted atoms correspond to finite rows by fourth roots of the weights.

If pi_4^4=8/3, an attaining family has rank two. Scale it so W=1. The proof of section 2 and Theorem B force its total sensitivity to be 8/3 and equality in ||x_i||_F^4<=g*(x_i)^4 for each row, where g* is the norm dual to g. By section 4 g(f)^4 is the square of a positive quadratic. Choose Euclidean coordinates so g(f)=|f|; its dual is the Euclidean primal norm. Then ||x||_F<=|x| for every x, and every nonzero row is a contact vector up to scale. Set v_i=x_i/|x_i| and w_i=(3/8)|x_i|^4. The weights sum to one and sum_i w_i(v_i dot f)^4=(3/8)|f|^4.

Conversely, from such a contact family test x_i=w_i^(1/4)v_i. Its strong fourth power is one and its weak fourth power is at most 3/8, since B_F* is contained in the Euclidean unit disk. Therefore pi_4^4>=8/3, and Theorem B gives equality. This proves Theorem C.

## 6. Reproduction, scope and remaining frontier

The [exact rational diagnostic](../sims/check_even_moment_director.py) checks 64 multinomial identities, 10,800 pointwise Cauchy inequalities on unconditional integer samples (including missing monomials) and 512 planar coefficient sum identities. Local output: PASS. The analytic proofs above, not the finite diagnostic, establish the general results. They have not been formalized in Lean. The only external facts used are elementary finite-dimensional duality/Hahn–Banach, fundamental theorem of algebra, real symmetric spectral theorem, Gaussian moments, and Carathéodory's theorem.

Priority: a bounded 2026-12-04 search for planar fourth summing constants, the exact 8/3 bound, even-p identity sensitivity and unconditional subspaces retrieved Gordon's 1969 *On p-absolutely summing constants of Banach spaces* (DOI 10.1007/BF02771662), Garling–Gordon 1971 and standard Hilbert formulas; no direct exact result was located in the accessible summaries. Full Gordon 1969 text was not inspected; therefore no global novelty claim is made. The independent B task #3310 should check the original and the new companion separately. The general even-p frontier now excludes all unconditional norms at every even p and all real planes at p=4. In arbitrary d>=3 at p=4, and non-unconditional planes at p>=6, diagonalizing the moment form cannot be assumed: the monomial argument only applies if its sign symmetry can be established. No claim is made about those cases. A useful next route is to construct a positive Gram representative for the general moment polynomial with the same integrated Cauchy bound or find a genuine strict counterexample.
