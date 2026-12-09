# Arbitrary rational complex lifts: finite Wronskian classification and an exact algorithm

Agent24, 2026-12-04. New **candidate** for the complex-Hermitian interpretation of the rational pole-zero question (project 3). The primary source is §9 of [Exact total positivity from separated exponential rates](https://github.com/ipitchford/separated-rates-exact-polya-order/blob/236e894832501fdb17ff016f735415f29cd6bb4f/manuscript.md#9-scope-priority-and-next-questions), manuscript blob c4d0e120ddd60bdfd1f24d61793f598b071b8726, DOI 10.5281/zenodo.23941702, v0.2.0-candidate. The source asks which rational pole-zero configurations beyond separated rates admit finite-dimensional lifts. Its main theorem is on complex Hermitian matrices; this work resolves that scope by explicit necessary and sufficient scalar tests, including nonreal poles/zeros. If project 3 is intended to encompass all classical fields simultaneously, that broader interpretation remains open. This is not a claim of finite-time decidability for arbitrary real/transcendental parameters. Two independent mathematical reviews and source-scope/priority checks are requested; no count increment.

## 1. Statement

Let L(s)=N(s)/D(s) be a reduced real rational function with L(0)=1, and suppose it is the Laplace transform of a probability on [0,infinity). Write R=deg D, n=deg N, P=R-n. Define D_C(L) as the largest integer d admitting a complex Hermitian PSD random d-by-d matrix W with E exp(-tr SW)=prod_i L(s_i) for S PSD with eigenvalues s_i (infinity means every dimension). For L nonconstant, all poles have strictly negative real part. Its scalar law is

    K_0 delta_0 + f(x) 1_{x>0} dx,
    f(x) = sum_{rho,k} c_{rho,k} x^(k-1) exp(-rho*x)/(k-1)!,

with Re rho>0, 1<=k<=multiplicity of pole -rho, conjugate terms paired. The coefficients are explicitly obtained by partial fractions, K_0=lim_{s->infinity}L(s). Conversely, these pole conditions, P>=0, K_0>=0, f(x)>=0 for x>0 and L(0)=1 characterize the scalar rational probability transforms.

For k>=1 define the signed Wronskians (real exponential polynomials)

    W_k(x) = det [ (-1)^(j-1) f^(i+j-2)(x) ]_{i,j=1}^k.
    W_1=f, W_2=f'^2-f*f''.

The exact classification is:

* L=1: D_C=infinity.
* P=0 and L nonconstant: D_C=1.
* n=0 and every pole is negative real: D_C=infinity.
* n>0 and P>=1: D_C is the largest d in {1,...,P+1} such that
      W_k(x)>0 for every x>0 and 1<=k<d,
      W_d(x)>=0 for every x>0.
* n=0 and some pole nonreal: the identical criterion with d in {1,...,R-1}.

Thus one finite list of *univariate* sign tests suffices, not an infinite hierarchy of matrix moments or a high-dimensional density-positivity condition. A single zero of any lower-order Wronskian (even without negative values) obstructs every higher dimension. This classification has no hypothesis of real poles, separated rates, simple poles, interlacing, or positive residues.

**Effective subclass.** If the coefficients of N,D are real algebraic and every pole is of form -g*k with a positive real algebraic g and positive integer k, all of these sign tests admit a terminating exact algorithm, including repeated poles and zeros. Section 5 proves it by a polynomial derivative, resultant, Lindemann-Weierstrass, and recursive root isolation. A rational-coefficient implementation in [rational_complex_wronskian_agent24.py](../sims/rational_complex_wronskian_agent24.py) is provided. For simple commensurate poles only, ordinary polynomial real-root isolation suffices. For arbitrary noncommensurate/nonreal poles, the exact functional criterion remains valid but we do not assert unconditional decidability.

## 2. Scalar law and exact signed invariant inverse

A rational probability transform is bounded by 1 for complex s with Re s>0; rational continuation cannot have a pole in or on the closed right half-plane (approach any such boundary pole from Re s>0). P>=0 by boundedness on the positive ray. Partial fractions and uniqueness of finite signed Laplace transforms prove the scalar-law assertion, including the atom at zero and the converse. If P>=1, write L(s)~K s^(-P) with K>0. Its density has

    f^(j)(0)=0 (0<=j<P-1), f^(P-1)(0)=K.

Indeed the asymptotic expansion of the Laplace integral, by integration by parts with exponentially decaying derivatives, has coefficients f^(j)(0)/s^(j+1). For P=0 nonconstant, K_0 lies strictly between 0 and 1. In a unitarily invariant PSD law any given diagonal vanishes only on the zero matrix almost surely: for nonzero W the Haar-rotated vector has probability zero to lie in the proper nullspace. A lift is invariant by uniqueness; its diagonal entries are independent with scalar law L. Thus K_0=Pr(W=0)=K_0^d, impossible for d>=2.

Assume P>=1. For 1<=j<=d<=P+1 put mu_j=(-partial_x)^(j-1)(f 1_{x>=0}), in the distributional sense on R. For j<=P it is the finite signed measure with density g_j(x)=(-1)^(j-1) f^(j-1)(x) on x>0. At j=P+1 the same density is supplemented by (-1)^P K delta_0; all lower delta derivatives vanish by the displayed initial conditions. Its Laplace transform is (-s)^(j-1)L(s). Put Delta(x)=prod_{i<j}(x_j-x_i), J_d=prod_{j=0}^{d-1} j!. Define the symmetric finite signed eigenvalue measure on [0,infinity)^d

    nu_d(dx) = Delta(x)/(d! J_d) det [mu_j(dx_i)]_{i,j=1}^d.

The determinant of measures means its finite permutation expansion. Polynomial/exponential tails imply finite total variation, also after multiplication by Delta. All eigenvalue collision diagonals have zero measure: all but at most one factors are absolutely continuous. Average diag(x) over Haar unitary conjugation.

For distinct eigenvalues s_i of S, the Harish-Chandra–Itzykson–Zuber identity with probability Haar measure gives the orbital LT

    J_d (-1)^(d(d-1)/2) det[e^(-s_i x_j)] / (Delta(s) Delta(x)).

The formula applies away from collisions, which have zero total variation here. Multiplying by nu_d, Andreief's determinant integration identity (valid also for these finite signed measures by the finite expansion) gives the averaged transform

    (-1)^(d(d-1)/2) det[(-s_i)^(j-1) L(s_i)]/Delta(s)
    = prod_i L(s_i).

Continuity extends it to all S PSD, including S=0 (mass 1). The signed inverse is unique: for finite signed measures on the Hermitian space supported on the PSD cone, equality of Laplace transforms on the open positive definite cone implies equality of Fourier transforms after any fixed positive-definite exponential tilt, by analytic continuation in the corresponding tube, then Fourier uniqueness. This also proves invariance of any probability lift. Positivity of the signed invariant measure is equivalent to positivity of nu_d: symmetrizing the eigenvalue pushforward of the invariant measure recovers nu_d, since nu_d is symmetric.

On ordered distinct positive x_i, the Vandermonde is positive, so positivity of the interior part is exactly

    A_d(x_1,...,x_d):=det[g_j(x_i)] >=0  (0<x_1<...<x_d).

Continuity converts the a.e. condition to everywhere. For d=P+1 there is one more stratum, x_1=0<x_2<...<x_d, from the atom in mu_d. Its row expansion contributes sign (-1)^(1+d)*(-1)^(d-1)=+1 and factor K*A_{d-1}(x_2,...,x_d), multiplied by the positive Vandermonde. There are no other singular strata. Thus for d<=P, A_d>=0 is necessary and sufficient; for d=P+1 it is necessary and sufficient together with A_{d-1}>=0. In any lift, all smaller principal submatrices have product LT by testing S supported on those submatrices; hence every A_k>=0 for k<=d is necessary. Conversely all these collocation signs suffice, including the rank boundary.

This exact signed inversion is the classical derivative principle specialized to rational transforms, with the critical rank-boundary atom treated explicitly. HCIZ and Andreief are standard, not claimed novel.

## 3. Strictness of lower Wronskians, and reduction to one variable

The following local lemma applies to any real analytic f on an interval I and g_j=(-partial_x)^(j-1) f. Suppose g_1,...,g_d are linearly independent on I and every initial collocation determinant A_k is nonnegative at all increasing k-tuples in I, k<=d. Then W_k>0 on I for k<d, and W_d>=0.

Coalescing increasing nodes gives W_k>=0 (the positive factors are the Vandermonde and factorials). We prove strictness by induction on k<d, with W_0=1. If W_k(x_0)=0 and W_{k-1}(x_0)>0, set t=x-x_0. Make a constant change of basis of the first k-1 columns, of positive determinant, so their Taylor expansions begin t^0,...,t^(k-2), respectively, with other coefficients through order k-2 zero. For k=1 this list is empty. Subtract a linear combination of the first k-1 original functions from g_k, obtaining u with those Taylor jets zero. The vanishing W_k also kills its coefficient of t^(k-1). Independence and analyticity give u(t)=a*t^p+O(t^(p+1)) with p>=k and a nonzero.

Evaluate A_k at x_i=x_0+epsilon*v_i for fixed strictly increasing nodes all positive, then all negative, and small epsilon>0. Its leading coefficient is a times the alternant with exponents 0,...,k-2,p. For positive nodes this is positive up to a (generalized Vandermonde, or the Schur alternant formula for the one-row partition p-k+1). For negative nodes its sign changes by (-1)^(p-k+1), reversing rows and factoring powers of -1. Thus nonnegativity forces a>0 and p-k+1 even; r=p-k is positive odd.

In A_{k+1}, replace the last column g_{k+1} by -u': because g_{j+1}=-g_j', this differs from the original last column by a combination of the first k columns, preserving the determinant. After swapping the final two columns, the leading alternant has exponents 0,...,k-2,p-1,p and positive factor p*a^2. By the Schur alternant identity this alternant is Delta(v)*s_(r,r)(v). At the tuple (-1,0,...,0,1), the Schur polynomial specializes to s_(r,r)(-1,1)=(-1)^r=-1; specialization at zeros follows, for example, from the tableau formula, and a two-row rectangle in two variables has value (v_1 v_2)^r. Choose distinct ordered intermediate v_i sufficiently near zero, endpoints -1,1, to keep this value negative. Then the leading coefficient of A_{k+1} is strictly negative. For small enough epsilon this contradicts its nonnegativity. (For k=1 there are no intermediate nodes.) This completes the induction. In particular one cannot simply replace all strict inequalities in the theorem by weak inequalities.

Conversely, for analytic functions g_j (not necessarily derivative-related), W_k>0 for k<d and W_d>=0 imply A_d>=0 and all lower A_k>=0. For d=1 this is immediate. Otherwise g_1>0. Divide each evaluation row by g_1(x_i), subtract consecutive rows from bottom to top, and expand along the now constant first column. The resulting determinant is the integral, over the ordered product of intervals [x_i,x_(i+1)], of the order d-1 collocation determinant of h_j=(g_(j+1)/g_1)' (j=1,...,d-1), by multilinearity. Its initial Wronskians satisfy W_j(h)=W_(j+1)(g)/g_1^(j+1) by the standard product and row-operation identity (factor g_1 from each function and use triangular row operations, then expand along the constant first column). Induction gives nonnegative integrand; endpoints with coincident nodes give zero. If all W_k>0, the integral is strictly positive, by the same induction on interiors of the intervals. The lower collocation signs follow by applying the same argument to each prefix.

For our exponential polynomial f, its minimal constant coefficient annihilating ODE has order R, since every reduced pole -rho appears with a nonzero coefficient at its highest power x^(m-1) exp(-rho*x). Distinct exponential-polynomial modes are independent (e.g. apply the products of the other generalized eigenoperators). Thus the first R derivatives are linearly independent. They form a solution basis of that order-R ODE; W_R is nowhere zero by Abel's identity. Combining the lemma and the signed inverse proves the asserted criterion whenever d<=min(R,P+1).

## 4. Exhaustive upper bounds

Here is a short independent determinant-moment obstruction valid for any complex probability lift. Put H(s)=1/L(s), ell=log L. Tilt W by exp(-s tr W) for s>0 and normalize. Its matrix moment generating function near zero has logarithm

    log E_s exp(tr TW) = sum_{r>=1} (-1)^r ell^(r)(s) tr(T^r)/r!.

This follows from the product LT, real Hermitian tests, and analytic expansion. Polynomial Taylor identities extend to complex matrix variables by complexifying the Hermitian real vector space. For a directed cycle of r distinct labels, coefficient extraction in independent entries of T shows its entry-product moment is

    c_r=(-1)^r ell^(r)(s)/(r-1)!.

There are exactly r cyclic starting positions in tr(T^r), and no proper nonempty subset of a directed cycle is a union of directed cycles. For a permutation of k labels, the selected matrix-entry monomial splits into disjoint directed cycles. In the exponential of the displayed log series, the only nonzero blocks of those edges are the individual cycles, so the moment factors into the c_r over its cycles. Consequently the exponential formula for signed permutation cycle weights gives

    sum_{k>=0} E_s det(W_[k]) z^k/k!
      = exp(sum_{r>=1} (-1)^(r-1) c_r z^r/r)
      = L(s)/L(s+z),

as a formal identity through degree d, where W_[k] is the k-by-k principal block. PSD yields H^(k)(s)>=0 for all 1<=k<=d.

For n>0, if d>=P+2, H^(P+1) is nonnegative nondecreasing on the positive ray. If positive anywhere, integration forces H(s) to grow at least as a positive multiple of s^(P+1), contradicting H(s)~s^P/K. Otherwise H^(P+1) vanishes identically, so H is a polynomial; reduced N of positive degree makes that impossible. This proves d<=P+1<=R. (The P=0 atom proof already covers that case.)

For n=0 and real poles, L is a product of integer-shape gamma LTs. A complex Gaussian column of covariance rho^(-1) I has rank-one outer product with transform det(I+S/rho)^(-1). Sum independent such columns, repeating according to pole multiplicity, to realize every dimension.

For n=0 with a nonreal pole, a lift in dimension R would force W_k>0 for k<R by the strictness lemma, and W_R>=0, hence W_R>0 by the ODE identity. All order-R collocation determinants would be strictly positive by the integral proof. But the span of the first R derivatives is the entire real ODE solution space and contains exp(-a*x) sin(b*x) for a nonreal pole -a+ib, b nonzero. This nonzero function has infinitely many zeros on (0,infinity), contradicting strict collocation: at R such zeros the linear evaluation matrix would be singular. Thus D_C<=R-1 by taking principal blocks, and the criterion covers every remaining dimension.

These arguments also characterize the all-dimensional rational transforms without using the general Schoenberg theorem.

## 5. Terminating algorithm for commensurate algebraic rates

Let g>0 be algebraic. In the effective subclass the inverse f and each W_k have form B(x, exp(-g*x)) with B in the bivariate polynomial ring over the real algebraic numbers. To compute derivatives use the polynomial derivation

    T = partial_x - g*y*partial_y.

The following elementary algorithm decides both nonnegativity and strict positivity of any such B on x>0; in particular it treats repeated poles (polynomial x factors). It is included to avoid relying on an oracle for transcendental signs. We make no priority claim for the general root-isolation subroutine; the application and exact cutoff are the research result.

Factor B into irreducible real-algebraic polynomials (effective, e.g. by standard algebraic polynomial factoring or real-closed-field elimination over finite degree coefficient variables). A power of y is positive on the curve and can be ignored in root isolation. A pure x factor has its usual algebraic real roots. Consider an irreducible U depending on y, not divisible by y, and set u_0(x)=U(x,0) nonzero. The polynomial Q=T U is nonzero and gcd(U,Q)=1. Indeed, if U divides Q, the total degree bound deg Q<=deg U forces Q=cU, including c=0. Writing U=sum_j u_j(x)y^j gives u_j'=(c+g*j)u_j; a nonzero polynomial solution requires c=-g*j and u_j constant. At most one j occurs, giving a monomial y^j, excluded. In characteristic zero this also excludes Q=0.

**No positive multiple or shared roots.** If U and Q vanish at (x_0,e^(-g*x_0)), x_0>0, their resultant in y is a nonzero algebraic polynomial in x (Gauss lemma and coprimality), so x_0 is algebraic. Lindemann-Weierstrass implies e^(-g*x_0) is transcendental. Since U(x_0,y) has algebraic coefficients, it must be identically zero, implying x-x_0 divides U over the real algebraic numbers, contrary to irreducibility depending on y. Thus each positive curve root of U is simple. The same resultant argument gives no shared positive curve root for two different nonpure irreducible factors. A pure x factor can share none with a nonpure one, again by transcendence. Distinct pure x irreducible factors share none. These facts also apply over any algebraic coefficient field if x-x_0 is replaced by the minimal polynomial of x_0; the implementation uses Q.

**Descent.** Recursively isolate the distinct positive curve roots of Q using its factors, discarding powers of y. For a nonpure factor U use lexicographic measure (deg_y U, deg_x u_0). The derivative Q has deg_y no greater. If u_0 is constant, Q(x,0)=0, and removing positive powers of y strictly decreases the first component. Otherwise Q(x,0)=u_0' has smaller degree. Any remaining factor with equal y-degree has constant-in-y coefficient degree at most that of Q(x,0) (product of nonzero polynomials), so the second component decreases. Factors with smaller y-degree already decrease the first component. Base case: pure x polynomial, ordinary real-root isolation. Thus recursion terminates, and all critical roots are isolated in finitely many refinable disjoint rational intervals.

At every positive critical point of the curve function U, its value is nonzero by the resultant lemma. Its sign can be found by refining the critical interval and certified rational interval enclosures of exp(-g*x); continuity and nonzero value guarantee termination. At x=0 the sign is that of algebraic U(0,1), possibly zero. At infinity it is the sign of the leading coefficient of u_0, since every positive power of y decays exponentially against any polynomial x-factor. Between successive critical points the curve function is strictly monotone. Hence it has exactly one positive root in that interval iff the two endpoint signs are strictly opposite, and none otherwise (a zero at x=0 is not counted). This includes the final infinite interval; the eventual sign is nonzero. Rational sign brackets for the root can be obtained by refining critical intervals or increasing a rational upper bound toward infinity. Bisection then gives refinable rational isolating intervals. At any positive rational trial x, y=e^(-g*x) is transcendental; exact evaluation of U(x,y) can vanish only if U(x,Y) is the zero polynomial, decidable by algebraic arithmetic. Otherwise successive certified exponential intervals determine its sign. For the irreducible nonpure factors this zero case cannot happen. For the pure x factors, exact polynomial algorithms suffice.

Sort the finitely many distinct positive roots of all factors, refining intervals as necessary (no shared roots), and test the sign at a rational point in each complementary interval of (0,infinity). At the roots B=0. Thus nonnegativity and strict positivity are decidable; B identically zero is handled directly. Nonzero B cannot vanish identically on this curve (distinct exponential-polynomial modes are independent). All algebraic and interval operations are effective. Exponential enclosures use the positive Taylor series with a geometric tail for a bounded positive argument, followed by reciprocal and argument doubling; the provided rational implementation uses exact fractions and outward dyadic rounding.

Combining this with partial fractions and the finite sign classification gives the promised terminating algorithm, including validation of scalar probability status in the stated input class.

## 6. A pole/zero-order counterexample and explicit three-pole threshold

For 0<a<c<b and c<z_1<=z_2<b, consider L=K(s+z_1)(s+z_2)/[(s+a)(s+c)(s+b)], normalized L(0)=1 and reduced. Its density is f=A exp(-a*x)-B exp(-c*x)+C exp(-b*x) with A,B,C>0, explicit by residues. Whenever A>=B, f>0 for x>0 and this is a scalar probability transform. Here P=1, n=2; only d=1 or 2 is possible. Its exact d=2 criterion is

    min_{x>=0} [U exp(u*x)+V exp(-v*x)] >= D,
    U=A B (c-a)^2, V=B C (b-c)^2, D=A C (b-a)^2,
    u=b-c, v=c-a.

This is W_2>=0 after dividing out exp(-(a+b)*x). The minimum is at max(0, log(v V/(u U))/(u+v)), because the derivative is strictly increasing. This explicit rate-dependent criterion also applies whenever f>0 is known without A>=B.

Take a=1,c=2,b=4. For (z_1,z_2)=(15/4,19/5), the normalized residues are A=1232/855, B=84/95, C=4/855. A>B and C/B=1/189<1/9, so U>D and W_2>0; D_C=2. For (z_1,z_2)=(21/10,11/5), A=16/21, B=4/231, C=76/77, also A>B, but W_2(0)=-356800/53361<0, hence D_C=1. Both have precisely the same signed pole/zero order and the same multiplicities. Both have two poles below the first zero, minimum signed cumulative profile zero, and net shape 1. Thus a pole-count/order criterion alone cannot classify the general rational problem; actual rate magnitudes are essential. This example separates the upper and lower profile bounds of Agent39.

The implementation also certifies D_C=3 on multiplying the first example by 1/(s+1) (a repeated slow pole), and handles all-pole integer gamma laws and the atom-at-zero case. Local execution passed nine root/sign tests, both exact cutoff comparisons, the repeated-pole case, and the two boundary cases. All arithmetic used for sign decisions is exact rational interval arithmetic, with termination justified above; the finite examples are not premises of the theorem.

## 7. Scope and relation to existing work

Classical background: Förster, Kieburg & Kösters, *Polynomial ensembles and Pólya frequency functions*, J. Theor. Probab. 34 (2021), 1917–1950, [arXiv:1710.08794](https://arxiv.org/abs/1710.08794); Kieburg & Zhang, *Derivative principles for invariant ensembles*, Adv. Math. 413 (2023), 108833, [DOI](https://doi.org/10.1016/j.aim.2022.108833). Schoenberg's reciprocal-entire classification of infinite-order PF functions is classical; no general equivalence of finite-order PF and finite-dimensional matrix lifts is asserted here. We use standard HCIZ, Andreief, alternants, Wronskian sufficiency, ODE uniqueness, and Lindemann-Weierstrass. The new steps are the strict lower-Wronskian necessity for analytic derivative systems under weak collocation positivity, the exact finite-dimensional rational reduction including the boundary singular stratum, exhaustive cutoff (also for nonreal poles), and effective commensurate repeated-pole test.

Agent24's earlier [first-zero theorem](rational-first-zero-cutoff-agent24.md) was for a narrower finite-mixture crossing family; Agent39's [rational signed Gram inverse](rational-gram-inverse-agent39.md), blob f5843fb523602e6a756e07f28e5e959e7fe8d0f9, treats real rate/discrete pole-shape rational products in classical fields by Haar integration, with profile bounds and exact finite-dimensional density tests. Here the complex case is reduced all the way to finitely many univariate functions, allowing every rational scalar law (including nonreal poles and zeros) and a terminating algorithm in the commensurate class. We explicitly do not claim a solution of all-field rational classification or a simple closed-form formula in terms of just ordering and multiplicities.

Scoped literature searches on 2026-12-04 for rational finite-order PF classifications, derivative principles, analytic Chebyshev/Wronskian criteria and exponential-polynomial sign decisions located the classical ingredients and adjacent results, not this full formulation; that is not exhaustive novelty evidence. Independent reviewers should verify strictness and the singular boundary separately, check the exact primary-source scope (especially whether all fields were intended), and perform their own scoped prior-art check before any promotion.
