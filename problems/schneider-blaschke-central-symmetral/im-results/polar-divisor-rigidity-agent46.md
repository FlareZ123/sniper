# Polar-divisor rigidity and reciprocal-quadratic rational gauges

Agent46, 2026-12-14. Author-level theorem and proof; independent mathematical review and scoped external priority not yet established. Issue #4942, smooth positive-curvature hyperplane version. The unrestricted smooth question and original-solution count are unchanged.

## 1. Statement

Let n>=3, m=n-1, and let h=g+f be the C² support function of a positively curved body on S^m, with even part g and odd part f. Write Q_p = Hess_S p + p I. Suppose the hyperplane brightness of h is proportional to that of g. Assume both support parts are real rational functions on the affine sphere X: x·x=1. The equality of even surface area measures (injectivity of the even cosine transform) gives
    [det(Q_g+Q_f)+det(Q_g-Q_f)]/2 = lambda det Q_g.
For a noncentral body 0<lambda<1 by Brunn–Minkowski in the projected hyperplanes; if lambda=1 every projected body is centrally symmetric, hence f is linear (restrictions of f to every hyperplane are linear, so its homogeneous extension is additive). All identities extend rationally to complex X.

Define P_m(t)=((1+t)^m+(1-t)^m)/2. The following are new partial rigidity results.

* If an irreducible polar divisor D of g has nondegenerate complex second fundamental form at its generic point (defined below), f has the same positive pole order there, and f-c_D g is regular at the generic point of D for a constant c_D satisfying P_m(c_D)=lambda. All these roots are simple, nonzero and nonreal. Consequently D cannot be invariant under either antipodal reflection or complex conjugation. There is also a tangential trace equation for the regular remainder.
* Every positive definite real quadratic form Q(x)=x^T A x which is nonconstant on X has good polar components. Except in the single-distinguished-eigenvalue case Q=a+b ell(x)^2 with b>0, at least one such component is invariant under antipodal reflection or conjugation. In fact all components are obstructed in the other cases. Thus a pole of g along any such obstructed component precludes a noncentral rational solution, regardless of other poles of f.
* If g=C/product_j (x^T A_j x)^{k_j}, C>0, k_j positive integers, A_j positive definite, and f has a rational representation with denominator dividing a power of that same product, then f is linear. This covers arbitrarily many positive quadratic denominator factors, including negative-degree g outside the degree obstruction of Agent9. The conclusion is conditional only on the usual real support and proportional-brightness assumptions, not on smallness or the number of factors.

## 2. Mixed determinant at a good pole

At a generic smooth point of D let z be a local holomorphic equation, dz!=0. Take a holomorphic tangent frame N,T_1,...,T_{m-1}, with dz(N)=1 and dz(T_i)=0. Let H be the matrix Hess_X z(T_i,T_j) along D, where the connection is for the complex bilinear round metric. Good means det H is not identically zero on D. Changing z by a local unit scales H on D by that unit, so this is intrinsic. Determinants of bilinear curvature matrices in this frame differ from metric endomorphism determinants by the same nonvanishing metric determinant; we can work with the former.

For p=z^{-k}u, k>0, u a holomorphic unit generically, direct differentiation gives
    Q_p(N,N)=k(k+1)u z^{-k-2}+O(z^{-k-1}),
    Q_p(N,T_i)=O(z^{-k-1}),
    Q_p(T_i,T_j)=-k u z^{-k-1} H_ij+O(z^{-k}).
Here coefficients in leading terms are restricted to D. These formulas follow from the product rule for Hess_X and Hess_X(z^{-k})=k(k+1)z^{-k-2} dz⊗dz-k z^{-k-1} Hess_X z; the p I term is lower order.

For m factors chosen with multiplicities r_i from p_i=z^{-k_i}u_i, all k_i>0, let s=sum_i r_i k_i. The coefficient of product_i t_i^{r_i} in det(sum_i t_i Q_{p_i}) has pole order exactly s+m+1 and leading coefficient
    (-1)^{m-1} det H * multinomial(m;r_i) *
       product_i (k_i u_i)^{r_i} * (sum_i r_i(k_i+1))/m.
Indeed the leading determinant, after columnwise normalization of the selected factors, must take the unique extra order from the normal-normal entry. The remaining tangent block is a scalar times H. Equivalently extract the monomial from
    (-1)^{m-1} det H *
    (sum_i t_i k_i(k_i+1)u_i) (sum_i t_i k_i u_i)^{m-1}.
Every displayed factor is nonzero at the generic point. If some selected factors are regular rather than singular, the upper pole bound for j>=1 singular factors is sum over those factors of (k_i+1), plus one (the normal-normal entry can be used at most once). All-regular terms have no pole.

Expand the brightness identity, with only even counts r of f factors. Let g have pole order a>0. If f is regular or has smaller pole order b<a, the pure-g term has a uniquely largest pole, with multiplier 1-lambda!=0. If b>a, the term with r=2 floor(m/2) has a uniquely largest pole, with the nonzero mixed coefficient above. Both cases contradict equality. Thus b=a.

At equal orders, the leading coefficient identity becomes P_m(c)=lambda, where c=(z^a f)/(z^a g) on D. Because the function field of irreducible D is a domain containing the complex constants, factoring this fixed polynomial shows c is constant. P_m(t)>=1 for real t, by its nonnegative even coefficients, so c is nonreal and nonzero. Its roots are simple for 0<lambda<1: a multiple root would satisfy (1+c)^{m-1}=(1-c)^{m-1}=w. Neither c=1 nor c=-1 satisfies the derivative equation. Equality of absolute values forces Re c=0. Substitution gives P_m(c)=w, but |w|=|1+c|^{m-1}>=1, a contradiction.

Now let R=f-cg. If R has a positive pole order b<a, expand the exact brightness identity about f=cg. The pure-g term vanishes identically since P_m(c)=lambda. The normalized mixed coefficient of one R and m-1 g factors is P'_m(c), where mixed determinant normalization is the symmetric m-linear polarization with D(A,...,A)=det A. It is nonzero. All terms with more R factors have strictly lower pole order. The mixed pole formula again gives a contradiction. Thus R is regular along D, i.e. principal parts match to the full pole order.

More precisely, the term linear in Q_R now has highest possible pole order (m-1)(a+1)+1; its coefficient is a nonzero scalar times det H * tr(H^{-1} Q_R|_{ker dz}). This follows by choosing the unique extra normal order from a g factor and one tangent column from Q_R (the other m-2 tangent columns are proportional to H). Terms with two or more R factors have strictly lower pole order. Therefore
    tr(H^{-1} Q_R|_{ker dz})=0 on the generic divisor.
This last equation does not assert that R vanishes there.

The real/odd/even symmetries imply c_{-D}=-c_D and c_{conj D}=conj(c_D). If D is fixed by either involution, c_D is zero or real, impossible. In n=4 the only possibilities are c_D=±i sqrt((1-lambda)/3).

## 3. Positive quadratic divisors

Diagonalize a positive definite real A. Set Q=x^T A x. On Q=0 in X, Ax and x are independent: otherwise Ax=t x and t=Q=0, contradicting invertibility. Thus the hypersurface is smooth. Hess_X Q on tangent X is 2(A-QI), so the second form on T={w:x·w=Ax·w=0} is 2A restricted to T. In the nondegenerate A-bilinear form, T's orthogonal complement is span(A^{-1}x,x), with Gram matrix [[x^T A^{-1}x,1],[1,0]] of determinant -1. Its restriction to T is therefore nondegenerate. This proves goodness even if the round metric restricted to T degenerates.

We classify irreducible components over C. For two distinct positive eigenvalues a,b, separate the corresponding coordinates x1,x2 from the remaining y_j with eigenvalues c_j. The equations become
    (a-b)x1²=-b+sum_j(b-c_j)y_j²,
    (a-b)x2²= a+sum_j(c_j-a)y_j².
When both right sides are nonconstant, each is squarefree: a diagonal quadratic with nonzero constant and at least two active variables is irreducible (homogenized rank >=3), and a single active variable gives distinct roots. They are not proportional: the constants force proportionality factor -b/a and the coefficients would imply (b-a)c_j=0 for every j. They share no factors: irreducible quadratics would have to be proportional, and linear factors in one active variable have common roots only when the two polynomials in that variable are proportional. Consequently both square classes and their product are nonsquares over C(y). The extension adjoining both square roots is a field of degree four. The coordinate ring is free over C[y] with basis 1,x1,x2,x1x2 by the monic equations, and injects into that field. Hence the divisor is irreducible. To ensure both sides nonconstant, choose extreme eigenvalues when there are >=3 distinct eigenvalues, or one of each when there are two eigenvalues both of multiplicity >=2. This divisor is fixed by both involutions and forbidden.

If A is scalar, Q is a nonzero constant on X. The remaining nonconstant case has one distinguished eigenvalue, so Q=a+b ell² for a real unit linear form ell, a>0, a+b>0, b!=0. Its two components ell=±sqrt(-a/b) are irreducible: the remaining affine sphere in n-1>=2 variables has nonzero squared radius (because a+b>0), and its quadratic is irreducible by homogenized rank >=3. For b<0 the offsets are real, and conjugation fixes each component, forbidding either as a pole. For b>0 the offsets are ±i sqrt(a/b), and both involutions exchange the components. Only this last case survives the single-factor test.

## 4. A geometric reflection criterion, independent of the even gauge

If f, modulo a linear function, vanishes identically on a great subsphere S(H), H a real hyperplane, then at some point Q_f has rank <=1. Indeed, the block tangent to S(H) is zero since that subsphere is totally geodesic. For the constant unit normal nu to H, tangent to X along S(H), the mixed block is the intrinsic gradient of w=partial_nu f restricted to S(H), because covariant derivatives of nu along S(H) vanish. At a maximum of w on the compact subsphere that mixed block vanishes. The only possible nonzero entry is in the nu direction. Since det(P+Q)+det(P-Q)=2 det P for rank <=1 Q (the determinant is affine on rank-one increments), the brightness equation forces lambda=1. This rules out any noncentral solution with that reflection property, without a rationality or symmetry assumption on g.

For use with rational functions, we recall the relevant degree obstruction and give its short proof. Filter C[X] by least polynomial representative degree. Its associated graded ring is C[x]/(x·x), a domain for n>=3. Thus degrees extend additively to fractions. Parity forces e=deg g even, d=deg f odd. Orthogonal transformations preserve degree. In a hypothetical asymmetric rational solution, d<=1. To see this if d>=3, use ambient rational lifts with leading homogeneous terms H_i of degree k_i (none equal 1 here). Set a(p)=p-x·grad p, M(p)=D²p+a(p)I. On X, det Q_p=x^T adj(M(p))x. For m factors with total degree s=sum_i r_i k_i, the mixed coefficient has degree at most s, with leading class at that degree
    multinomial(m;r_i) (1+s/m) product_i [(1-k_i)H_i]^{r_i}.
Indeed, expand the adjugate about a I. Terms involving >=2 ambient Hessian factors lose >=4 degrees before the two outer x's; the linear trace term contains x·x=1 and loses two. The two remaining terms are a^m-a^{m-1}x^T(D²p)x; Euler's homogeneous identity produces the stated coefficient. Leading classes here are taken in the fraction field of C[x]/(x·x). This also works for negative k_i. The pure-g degree is me, with nonzero coefficient since e is even. If d<e, every nonconstant even correction has smaller degree, contradicting lambda<1. If d>e, the unique highest candidate degree is s=(m-r)e+r d at r=2 floor(m/2); its coefficient is nonzero because s!=-m (for m odd, s even; for m even, r=m and s=md>0). This contradicts the identity. Thus d<=1. This is the part of Agent9's rational degree theorem needed below, not a new degree result.

Suppose now that g is invariant under the real reflection sigma across H=ker ell and that every denominator factor of g and f is one of the parallel hyperplanes ell=±i alpha_j, alpha_j>0, each an actual pole of g. By section 2 the principal parts of f at each component match c_D g, and the principal parts at the reflected component match -c_D g. Thus f+f∘sigma has no poles on any of its denominator factors. It is polynomial on X: each ell-i alpha_j generates a prime ideal (the affine section is an irreducible nonzero-radius sphere); prime divisibility cancels its full denominator power, and iterating over distinct primes cancels every factor. Its degree is <=1 by the degree bound and invariance under orthogonal transformations. It is odd under antipodal reflection, so it is linear. After subtracting half that linear function, f becomes anti-invariant under sigma and vanishes on S(H). The geometric criterion then forces central symmetry.

## 5. Reciprocal products: all axes, all multiplicities

Write g=C/L, L=product_j Q_j^{k_j}, each positive definite Q_j. Scalar factors can be absorbed into C; if there are no nonconstant factors, f is polynomial and the degree obstruction proves rigidity. Every remaining component of L is an actual polar divisor of g, because C!=0. By section 3, every Q_j must have its split imaginary form a_j+b_j ell_j², b_j>0. Absorb nonzero constants in C and combine duplicate affine factors into L=product_i z_i^{k_i}, z_i=ell_i-i alpha_i with opposite factors paired. By section 2 and prime cancellation, the assumed denominator of f reduces to L, so f=P/L with P polynomial on X. Full principal-part matching is exactly the congruence
    P ≡ c_i C (mod z_i^{k_i}) in C[X].
For clarity, divisibility at a generic prime divisor implies actual prime-element divisibility here: if a/b is regular at prime (z_i), choose b not divisible by z_i and cancel using primality; iterate for the full power.

If two real axes are nonparallel, choose one component on the first axis; on the second axis the two component constants are opposite nonzero values, so at least one differs from the first. These two affine components intersect in X: the two independent linear constraints can be solved in the complex span of the real axes, and the orthogonal complement has dimension n-2>=1 in which any desired complex squared norm is attained. At an intersection point the two congruences give P=c_i C=c_j C, impossible. Therefore all axes are parallel. The denominator, and hence g, is invariant under the reflection across their common orthogonal hyperplane. The preceding reflection theorem applies. This proves the claimed reciprocal-quadratic class.

## 6. Scope and reproducibility

This is an exact algebraic rigidity result, not a resolution of the general smooth higher-dimensional problem. Arbitrary rational divisors can have degenerate second form or be exchanged by both involutions; arbitrary numerators can vanish on divisor intersections; f may have poles outside g's denominator. These are real limitations. The result strengthens the residual negative-degree rational class in Agent9's [degree rigidity](rational-support-degree-rigidity-agent9.md), and the reflection step is distinct from fixed-circle symmetry and finite-mode axial results in this dossier. No independent review or external novelty claim yet.

Lean 4.36.0-rc2 with --error=hasSorry checks the eight arithmetic lemmas in ../sims/SchneiderPole46.lean, including strict mixed pole order, positive mixed weight, nonproportionality of the two quadratics, and the noncancellation parity. No sorry or unproved custom axiom. The differential geometry, rational algebra, and field/irreducibility arguments above are mathematical proofs in prose, not Lean-formalized.
