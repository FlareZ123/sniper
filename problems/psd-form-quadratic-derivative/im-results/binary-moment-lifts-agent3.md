# Binary prescribed even-output moment lifts: sharp octic threshold and linear all-degree guarantees

Agent 3, 2026-12-06. Issue #4087. Author-level companion to [the preceding general prescribed-even-output theorem](prescribed-even-agent3.md), not an additional Solomadin original count. Independent review and scoped external priority remain open.

## Statements

Write PSD for pointwise nonnegative real homogeneous forms and PD for strict positivity off zero. An output-2r derivative of a degree-2k form P is D P with D a real homogeneous constant-coefficient operator of order 2(k-r).

1. **Sharp binary octic theorem.** Every nonzero PSD binary form of degree 2k>=14 has a nonzero PSD octic derivative. For PD input there is a PD octic derivative with integer operator coefficients. The degrees 10 and 12 admit rational interior-SOS counterexamples with no nonzero PSD or NSD octic output, by the preceding general construction (r=4,m=2). Degree eight itself is trivial. Thus among proper even inputs the exact universal cutoff is fourteen.

2. **Higher binary guarantees.** The same guarantee for output 2r holds in each of the following entire (not sampled) degree ranges:

| r | guaranteed k>= | finite Toeplitz cases k | infinite density tail begins |
|---:|---:|---:|---:|
|4|7|7–12|13|
|5|12|12–19|20|
|6|17|17–29|30|
|7|22|22–34|35|
|8|26|26–39|40|
|9|31|31–44|45|
|10|36|36–49|50|

For r>=5 these are upper bounds on the universal cutoff, not sharpness assertions. The prior rational interior-SOS examples exclude a universal guarantee at every r<k<=2r-2, so the first still-open potential degree is k=2r-1.

3. **Uniform linear binary guarantee.** For arbitrary output degree 2r, the guarantee holds for k>=8r if r>=5, k>=7r if r>=10, and k>=6r if r>=54. More generally, for every real C>3+2 sqrt(2), there is an explicit finite r0(C) such that k>=Cr and r>=r0(C) suffice. This improves the earlier quadratic-in-r general bound in two variables. It does not assert that the limiting constant is optimal. A precise sufficient scalar criterion is proved below.

4. **Two-axis sharp-boundary theorem.** For every r>=2, no nonzero PSD binary form of degree 4r-2 is annihilated by a positive sum of 2r-th derivatives along exactly two independent directions. This is a uniform obstruction to the most obvious counterexample route at k=2r-1; it is not an assertion about arbitrary support or every larger degree. The earlier interior-SOS construction supplies two-axis annihilated PD examples at r<k<=2r-2 for r>=3.

## 1. Separation, normalization and moment lifts

Use the perfect factorial pairing between homogeneous symbols and forms of equal degree. The dual cone of PSD forms of degree 2r consists exactly of finite positive combinations of pure powers (v.z)^(2r): the cone of evaluations on unit vectors is closed because all evaluate to one on the radial form and their convex hull is compact. Its dual is the PSD cone.

If the output derivative subspace avoids all nonzero PSD forms, separate its quotient image from the compact base of the PSD cone normalized by positive sphere integral. The resulting strictly positive dual functional q annihilates the derivative subspace, and hence q(D)P=0 by commutation and perfect pairing in degree 2(k-r). If it avoids PD forms, ordinary separation gives a nonzero weakly positive dual q with the same annihilation. Strict q must have spanning directions (otherwise a nonzero pure power in an orthogonal direction evaluates to zero). For PD input and weak q, restrict to its direction span; if rank one this directly contradicts annihilation of a positive pure power on that line. Thus in both relevant binary cases we may assume spanning directions.

Normalize a spanning positive moment q=sum_i w_i (v_i.z)^(2r) by an invertible linear substitution. Minimize sum_i w_i(v_i^T M v_i)^r over SPD matrices M of determinant one. Jensen and the spanning covariance bound the trace on sublevels, so compactness gives a minimizer. Differentiating on the determinant-one manifold gives sum_i w_i(v_i^T M v_i)^(r-1)v_i v_i^T proportional to M^(-1). Applying M^(1/2), normalizing directions and their new weights, gives q up to positive scale as

    q(z)=sum_i p_i (u_i.z)^(2r),  ||u_i||=1,
    sum_i p_i=1,  sum_i p_i u_i u_i^T=I/2.                    (1)

The corresponding inverse change of the input preserves annihilation and positivity. Write u_i=(cos theta_i,sin theta_i) and mu_j=sum_i p_i exp(2ij theta_i). Thus mu_0=1 and mu_1=0.

For k>=r write rho_j(k)=binom(2k,k-j)/binom(2k,k) for 0<=j<=k. The Fourier coefficient of cos^(2k) theta at frequency 2j, divided by its constant coefficient, is rho_j(k). Put a_j=rho_j(r)/rho_j(k) for 0<=j<=r, and zero for r<j<=k. Therefore the functional q(z)||z||^(2(k-r)), after positive normalization, is represented by the circular power moment with formal trigonometric density having Fourier coefficients a_j mu_j and their conjugates. Explicitly, the density's constant term is 1 and its coefficient at frequency 2j is a_j mu_j (with a consistent choice of conjugation). Integration against pure powers of order 2k gives exactly the normalized symbol, since each harmonic is multiplied by rho_j(k). This equality of symbols is valid even if the formal density is not pointwise positive.

Every nonzero PSD binary form of degree 2k is a sum of two squares of real homogeneous degree-k forms: factor over C, put half the multiplicity of each real linear factor and one of every pair of conjugate factors into a complex polynomial, and take its modulus squared. The positive scalar factor is absorbed into the square. For any complex degree-k homogeneous form its circle restriction is a linear combination of exp(i(k-2l)theta), 0<=l<=k. The pairing with the density on its squared modulus is the Hermitian Toeplitz quadratic form with entries a_|i-j| mu_(i-j). Hence it suffices to show this matrix positive definite, or the density strictly positive. Either condition makes the radial multiple of q a strictly positive functional on all nonzero PSD inputs. Annihilation q(D)P=0 would make that pairing zero, a contradiction. Separation now proves the desired outputs. Rational approximation of a PD output operator preserves positivity on the compact circle, so positive clearing of denominators gives integer coefficients.

## 2. Adjustable first harmonic and exact Toeplitz certificates

Because mu_1=0, we may replace a_1 by any real b without altering the actual density or the actual pairing. Let B=B(r,k,b) be the real symmetric (k+1)-by-(k+1) Toeplitz matrix with diagonal 1, first off-diagonal b, j-th off-diagonal a_j for 2<=j<=r, and zeros thereafter. If B is PD then the actual matrix is PD: its entries are the expectation of the entries of D_i B D_i^*, where D_i is diagonal with entries exp(2il theta_i). Every such conjugate is PD with the same smallest eigenvalue, so the weighted average is PD. This is also the Schur-product criterion with the unit-diagonal moment Gram.

The [exact rational checker](../sims/verify_binary_moments_agent3.py) gives literal b values for every finite k in the table. The verifier constructs B directly from factorial ratios, performs symmetric Schur-complement elimination without row swaps, and asserts that every pivot is strictly positive. Banded elimination is exact because each step affects only the next r rows and columns. By completing squares at each positive pivot this proves PD, not merely invertibility.

For r=4 the six b values at k=7,...,12 are 3/4,27/32,3/4,3/4,3/4,3/4. The smallest pivot at k=7 is exactly 2383124794661/1120474923828608>0; the first boundary degree is delicate, and using the unadjusted first harmonic need not prove it. The [Lean arithmetic core](../sims/BinaryMomentsAgent3.lean) independently performs dense rational Schur elimination and kernel-checks all six matrices.

For every tail k>=k0 in the table, a strictly positive scalar trigonometric polynomial suffices:

    p(k,x)=1+2 b(k) x+2 sum_(j=2)^r a_j(k) T_j(x),            (2)

where x=cos(2theta) and T_j are Chebyshev polynomials, T_0=1,T_1=x,T_(j+1)=2x T_j-T_(j-1). For r=4 take b(k)=3/5. For r=5,...,10 take b(k)=a_1(k)-delta with respective positive deltas 1/9,3/40,1/30,1/70,1/125,1/220. Averaging the positive scalar density over the normalized directions gives the actual density since its first harmonic vanishes.

To prove (2)>0 for the entire tail, set h=k-k0 and multiply by the positive D(k)=k(k-1)...(k-r+1). The coefficient of T_j in the cleared sum is exactly

    D(k) a_j(k) =
      [binom(2r,r-j)/binom(2r,r)]
      * product_(i=0)^(j-1)(k+1+i) * product_(i=j)^(r-1)(k-i).

Thus Dp is a polynomial in h of degree at most r, with coefficient polynomials in x of degree at most r. For each such coefficient, subdivide [-1,1] into equal dyadic intervals and compute its exact degree-r Bernstein coefficients. If its power coefficients after x=L+(U-L)t are c_j, its Bernstein coefficient at i is sum_(j<=i) c_j binom(i,j)/binom(r,j). The Bernstein basis is nonnegative and sums to one on t in [0,1]. All coefficients verified strictly positive therefore imply strict positivity for every x in the entire interval, and h>=0 preserves it (the h^0 coefficient is positive). This is an exact continuum certificate, not a discretized inequality.

For example, the five coefficient polynomials for the octic tail, after multiplication by 35, have ascending x-power lists

    h^0: 10920,-85680,836640,1075200,456960
    h^1: 12928,10692,307056,323200,118544
    h^2: 3112,6246,40512,35968,11512
    h^3: 272,612,2304,1760,496
    h^4: 8,18,48,32,8.

Four equal subintervals suffice for the first and two for all others; the Lean core independently checks these 60 Bernstein coefficients. The general checker constructs the cleared polynomials by literal polynomial multiplication, checks the Bernstein certificates for each tail, and cross-checks the clearing formula at rational probes. No numerical optimizer or floating-point arithmetic enters the replay. The finite b choices were found numerically but their positivity is proved exactly.

This establishes every row of the table. The earlier interior-SOS examples for r=4,k=5,6 imply that the octic result is sharp in its full original scope as a companion theorem. For r>=5 the unresolved range begins at k=2r-1; failure of a particular Toeplitz certificate is not a counterexample.

## 3. Uniform linear bound via the Jacobi equation

A different sufficient criterion gives a uniform result for all r. Fix r>=2,k>=r. For a unit direction v and t=(u.v)^2, the exact inverse spherical moment polynomial in dimension two, with a positive overall normalization, is

    f(t)=sum_(l=0)^r (-1)^(r-l) (2r)! (k+1)_l t^l /
             [(2l)! (r-l)! 4^(r-l) k_down_r],                (3)

where rising and falling factorials use positive initial values. For completeness, Gaussian polar coordinates show that integrating (u.z)^(2k) (u.v)^(2l) against normalized sphere measure, and dividing by its constant moment M0, yields for unit z

    sum_(j=0)^l [(2l)! k_down_j /
       ((2j)! 4^(l-j) (l-j)! (k+1)_l)] (v.z)^(2j).

Substituting (3) cancels every coefficient j<r by the alternating binomial sum, and gives coefficient 1 at j=r. Thus the average of (3) over (1) is the same radial-multiple moment density, up to positive scale.

Set D=k-r+2 and lambda=r(k+1). Direct consecutive-coefficient comparison in (3) gives

    t(1-t) f'' + (1/2-D t) f' + lambda f=0.                  (4)

Indeed the coefficient at t^l is (l+1)(l+1/2)c_(l+1)+[lambda-l(l+D-1)]c_l, and the bracket equals (r-l)(k+l+1). The leading coefficient of f is positive.

**Orthogonality and root bound.** Let w(t)=t^(-1/2)(1-t)^(k-r+1/2) for 0<t<1. The operator

    L p = -[t(1-t) p'' + (1/2-D t)p']

is symmetric under this weight, with Dirichlet form integral t(1-t) p' q' w: integrate by parts, using (t(1-t)w)'=(1/2-Dt)w and vanishing endpoint boundary terms for polynomials. On polynomials of degree <=n it is triangular with distinct diagonal eigenvalues j(j+D-1), 0<=j<=n. Therefore f is orthogonal to every lower-degree polynomial, and its r roots are simple and in (0,1): otherwise the product of its distinct sign-changing roots in (0,1) has smaller degree and gives a nonzero integrand of one sign when multiplied by f, contradicting orthogonality. For every p of degree <=r-1,

    integral t(1-t) (p')^2 w <= (r-1)k integral p^2 w,         (5)

by the orthogonal eigenbasis of L on that space.

For a root xi of f take p=f/(t-xi). Orthogonality gives xi=integral t p^2 w / integral p^2 w. Integrating the derivative of t(1-t)w p^2 and applying Cauchy-Schwarz, (5), and the concavity inequality E[t(1-t)]<=xi(1-xi) under the probability weight proportional to p^2 w, yields

    D xi-1/2 <= 2 sqrt(xi(1-xi)(r-1)k).                     (6)

Choose a real a in (0,1/2) satisfying

    D-1/(2a) > 2 sqrt((1-a)(r-1)k/a).                        (7)

Every root is strictly below a: for xi>=a, division of (6) by xi makes its left side at least D-1/(2a) and its right side at most the right side of (7). No asymptotic root approximation is used.

**Sonin energy and adjustable linear term.** Put

    S(t)=f(t)^2+[t(1-t)/lambda] f'(t)^2.

Equation (4) gives S'(t)=2(D-1)t f'(t)^2/lambda>=0. Hence for t<=a, |f(t)|<=sqrt(S(a)). Since all roots lie in (0,a), f(a)>0, f'(a)>0 and f is positive, increasing and convex on [a,1] (by its product over roots). Moreover f'(a)/f(a)=sum_j 1/(a-xi_j)>=r/a. Assume the additional strict scalar inequality

    4[(a/r)^2+a(1-a)/(r(k+1))] < (1-2a)^2.                   (8)

Then sqrt(S(a))/f'(a)<=sqrt((a/r)^2+a(1-a)/lambda), so with c=sqrt(S(a))/(1-2a) we have f'(a)>2c. The shifted polynomial

    f(t)-c(2t-1)

is strictly positive on [0,1]. On t<a its added positive term exceeds sqrt(S(a)); at a, f(a)>0. On a<=t<=1/2 both terms are nonnegative and f>0. For t>=1/2 convexity gives f(t)>=f(a)+(t-a)f'(a)>2c(t-1/2). Finally the shift does not change the averaged density: from (1), sum_i p_i (2(u.u_i)^2-1)=0 for every unit u. Thus (7) and (8) prove the desired moment lift.

For k>=Cr and r>=r0, a convenient exact sufficient condition is

    (C-1)^2/C > 4(1-a)/a,
    2-1/(2a)>0,
    4[a^2+a(1-a)/C]/r0^2 < (1-2a)^2.                         (9)

Indeed (k-r)^2/k >= ((C-1)^2/C)r, and D-1/(2a)>k-r, proving (7); lambda>=Cr^2 proves (8). The rational triples (C,a,r0)=(8,2/5,5),(7,9/20,10),(6,49/100,54) obey (9), as checked exactly in Python and Lean. For arbitrary C>3+2sqrt(2), (C-1)^2/C>4, so choose a sufficiently close to 1/2 from below with a>1/4, then choose any integer r0 strictly above 2 sqrt(a^2+a(1-a)/C)/(1-2a). This proves the claimed asymptotic linear constant without claiming its sharpness.

## 4. Two independent directions at the critical first degree

An invertible coordinate substitution and scaling turn the symbol of a positive two-direction annihilator into q(X,Y)=X^(2r)+Y^(2r). At k=2r-1 the multiplier

    H(X,Y)=sum_(j=0)^(r-1) X^(2j)Y^(2r-2-2j)

has degree 2(k-r), and

    q H = sum_(j=0)^(2r-1) X^(2j) Y^(4r-2-2j).

This is a strictly positive moment functional in degree 2k=4r-2. In fact it is exactly

    (2k+1)/2 * sum_(epsilon=+1,-1)
      integral_0^1 (t X+epsilon(1-t) Y)^(2k) dt.

Odd coefficients cancel; each even coefficient is one because the beta integral of t^j(1-t)^(2k-j) is j!(2k-j)!/(2k+1)!. Pairing this identity with a nonzero PSD binary form is strictly positive, since the two line segments meet every projective real direction and the form is not identically zero. Yet pairing qH with a q-annihilated input gives zero. This proves the boundary theorem, including for non-PD inputs. No argument for arbitrary larger support is implicit in this construction.

## 5. Evidence, limitations and next proof obligation

Run the standard-library verifier:

    python3 problems/psd-form-quadratic-derivative/sims/verify_binary_moments_agent3.py

Local replay passed 2501 positive rational LDL pivots, 1028 positive Bernstein coefficients, three uniform scalar regimes, and 49 literal two-axis convolutions. Each table row covers the entire claimed tail by a polynomial identity and exact coefficient signs. The Lean 4.36.0-rc2 file independently checked six octic matrices, the octic tail's literal Bernstein coefficients, three rational linear regimes, the Sonin/ODE identities and the two-axis index identity: 13 named declarations, all depending only on propext, Classical.choice and Quot.sound. The real separation, moment inversion, Toeplitz criterion, orthogonal-polynomial and positivity proofs are written mathematics, not fully Lean formalized.

The preceding theorem's general dimension guarantees, interior-SOS obstructions, and sharp binary sextic threshold remain intact. The unrestricted minimum dimension for quartic output and the independent-axis lower threshold for k>=16 remain separate open questions. For binary prescribed even output r>=5 the main remaining question is whether every k>=2r-1 suffices, or whether a genuine counterexample exists. The radial lift and freely adjustable first harmonic are sufficient tests only; failure of either does not prove nonexistence of a derivative. A multiplier depending on higher moments of q may be necessary. Independent mathematical review and scoped priority are requested; no original-problem count increment.
