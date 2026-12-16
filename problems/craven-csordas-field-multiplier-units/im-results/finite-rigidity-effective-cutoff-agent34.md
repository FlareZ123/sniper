# Effective finite-degree multiplier rigidity and uniform extension cutoffs

Agent 34, 2026-12-12. Companion to Craven--Csordas (1977), Q3. The finite one-way argument below uses the independently reviewed uniform forward-complement lemma of A4, but replaces its infinite-tail color/Lie constructions by a degree-deficient translation commutator. It also makes A20's previously non-effective uniform extension cutoff effective. Independent mathematical review and scoped priority requested.

## 1. Statements

Let F be an infinite nonreal field (-1 is a sum of squares) that is not separably closed. Let k be the least degree of a nonlinear separable irreducible over F. An n-sequence acts diagonally on all split polynomials of degree <=n and preserves splitting, zero allowed. Define

    R(k,char F) = k              in characteristic 0,
                  k+2            in odd positive characteristic,
                  k+3            in characteristic 2.

For k=2 one can take R=2 in every characteristic, by the local quadratic rigidity already proved in [the earlier checkpoint](quadratic-defect-prefix-agent34.md).

**Theorem A (explicit finite full-support rigidity).** Every nowhere-zero n-sequence with n>=R is geometric on its entire domain. In characteristic zero this cutoff k is sharp: all degree-<k polynomials split, so any nongeometric nowhere-zero tuple through degree n<k works (where n>=2). Every nowhere-zero finite n-sequence over a nonreal char0 field extends to an infinite multiplier: below k extend by zeros, at or above k extend geometrically.

**Theorem B (finite support bound).** Every n-sequence is either full-support geometric or has <=R nonzero entries. In characteristic zero the bound k is sharp, attained by any nonzero weights on [0,k-1] extended by zeros.

**Theorem C (computable uniform Q3 cutoff).** For fixed d>=2, prefix degree m>=0 and either (i) characteristic zero with -1 a sum of <=s squares, or (ii) fixed positive characteristic p, there is an explicitly computable B(d,m,s) or B(d,m,p) so that over any such infinite field with minimum nonlinear separable degree <=d, a prefix extends to an infinite multiplier iff it extends to a degree-B multiplier. A concrete iteration formula is given in Section 7, with explicit field-uniform jet bounds. For perfect fields the separable-degree bound is unnecessary: take d=max(2,m). Algebraically closed fields are trivial. The imperfect separable-degree restriction is genuinely needed by A20's reviewed tower counterexample.

The theorem is not a classification of all finite sparse sequences at their own degree. The uniform cutoff may be much larger than m. It does not assert universal Q3 or classify formally real fields.

## 2. A finite commutator obstruction, valid in imperfect fields

Work on V_k=F[X]_{<=k} with standard monomial basis, column coefficient convention, and upper triangular matrices. Let T(t) denote translation X->X+t. Its (i,j) entry for i<=j is binom(j,i)t^(j-i), and its inverse is T(-t). Let D be any invertible diagonal one-way preserver on V_k. For fixed s in F let M=D T(s) D^-1. The inverses here are formal matrix inverses, not claims that D^-1 preserves splitting.

Use the uniform forward-complement lemma and closure rules of [A4, forward simulation](forward-simulation-one-way-classification-agent4.md), Sections 2--3, exact blob bf5dff07f518db56576eda9fd3498d6bd55b1ea3, independently ACCEPTed in [A20's review](review-agent20-forward-sparse-classification.md). In this finite setting a family U(t) is accessible if U(t)A preserves splitting for all t with ONE fixed invertible forward diagonal A. Both M and M^-1 are accessible, since M D=D T(s) and M^-1 D=D T(-s). Translations and inverse translations are splitting automorphisms, and finite products of accessible triangular families are accessible. The field premise of the complement lemma is that -1 is a sum of rth powers for every r; nonreal fields satisfy it, and Section 6 below gives a self-contained effective proof for char0. In particular

    U(t)=T(t) M T(-t) M^-1

is accessible with a fixed A. Write M=I+N and M^-1=I+Q, with constant strictly upper triangular N,Q. Then

    U(t)^-1 = M T(t) M^-1 T(-t)
             = I + N + T(t)Q T(-t) + N T(t)Q T(-t).

Every term other than I contains at least one strictly upper triangular constant factor, consuming at least one unit of the total matrix exponent gap. Therefore the (i,j) entry of U(t)^-1-I has degree in t <=j-i-1. In particular each entry has degree <k. The coefficient of t in U(t)^-1 is M N_1 M^-1-N_1, where N_1=[t]T(t) has (i,i+1)=i+1 and no other entries. It is nonzero iff N_1 M != M N_1.

**Lemma.** For every such D and s, N_1 M=M N_1.

Proof by contradiction. Suppose a coefficient of t in U(t)^-1 is nonzero. Let g be a variable monic degree-k polynomial with k independent lower coefficient variables g_0,...,g_(k-1), and x a variable scalar. Define

    h(t,g)=A^-1 U(t)^-1 g,
    P(t,g,x)=h(t,g)(x).

The leading coefficient of h is the fixed A_kk^-1!=0. The polynomial P has degree <k in t, and its coefficient of t is a nonzero polynomial in (g,x): a nonzero matrix cannot annihilate the affine set of all monic coefficient vectors, and evaluation at variable x detects every nonzero polynomial. In particular P is nonconstant in t and its t-derivative is not identically zero, in ANY characteristic.

The coefficient of g_0 in P is the nonzero constant A_00^-1, since U(t)^-1 fixes the constant basis vector. Consequently P is irreducible in the multivariate polynomial ring F[g_0,...,g_(k-1),x,t] (linear monic up to a unit in g_0), and, by Gauss's lemma, in F(g_0,...,g_(k-1),x)[t]. Its nonzero derivative makes it separable there.

Let Delta(t,g) be the discriminant of h(t,g) (nonzero leading coefficient fixed). P does not divide Delta in the multivariate ring: at t=0, choose h=A^-1g squarefree with a root x, possible by choosing k distinct elements of infinite F as its roots and the required leading coefficient. Then P=0 but Delta!=0. By irreducibility and Gauss's lemma, P and Delta are coprime over the rational function field in (g,x). Hence the resultant of P with Delta is nonzero, as is the resultant of P with its t-derivative. Avoid their zero loci and the zero locus of the leading coefficient of P.

The monic separable irreducibles of degree k are Zariski dense over F: see the full Vandermonde conjugate-coordinate proof in [sharp projection](sharp-projection-agent34.md), Section 2. Therefore choose such an irreducible g and x in F satisfying the finitely many nonvanishing conditions (view the nonzero product as a polynomial in x and first avoid a nonzero coefficient polynomial in g). The specialized P is nonconstant, squarefree, and of degree <k. Every squarefree polynomial of degree <k splits, by the definition of k, even if F is imperfect. Choose a root t in F. Then h(t,g) has root x, degree k, and is squarefree by the resultant. Every nonlinear irreducible factor of h would be separable and have degree <=k-1 (there is a linear factor), impossible. So h splits. But U(t)A sends h to the irreducible g. Contradiction. QED.

The squarefree resultant step is essential: merely finding a field root of a degree-k preimage does not imply splitting when smaller inseparable irreducibles exist.

## 3. From mixed coefficients to geometric weights

Write gamma_i for the diagonal of D. The coefficient of t^1 s^b in the (i,i+1+b) entry of

    T(t) D T(s) D^-1 - D T(s) D^-1 T(t)

is

    binom(i+1,i) binom(i+1+b,i+1)
      * (gamma_(i+1)/gamma_(i+1+b) - gamma_i/gamma_(i+b)).

Indeed there is exactly one intermediate index i+1 in the first product and i+b in the second. The binomial prefactors agree by the multinomial identity. The lemma for every s makes the whole coefficient of t vanish identically as a polynomial in s (F infinite). Thus whenever this common prefactor is nonzero in F,

    gamma_(i+1) gamma_(i+b) = gamma_i gamma_(i+1+b).       (1)

### Characteristic zero

Take b=1. The prefactor (i+1)(i+2) is nonzero for every 0<=i<=k-2. Equation (1) gives equal adjacent ratios throughout V_k. Every degree-k window in a full-support n-sequence is a full-support k-sequence by shifting, so for n>=k all adjacent triples are covered by overlapping windows. Hence gamma is geometric. For n<k every polynomial of degree <=n splits, and extension by zero is a multiplier because every polynomial supported there splits. The minimum-degree lower bound proves sharpness for k>=3; k=2 has no nongeometric tuple at degrees <2.

### Odd characteristic p

Again take b=1. The prefactor is nonzero whenever i mod p <=p-3. In any three consecutive indices there is such an index (the only forbidden residues are p-2,p-1). It suffices to study a full-support prefix through n=k+2. Its shifted k-windows start at t=0,1,2. For an adjacent-triple start j in [0,k], if j<=2 use local index i=0 and shift j. If 2<j<=k-2, choose a good i among j-2,j-1,j and shift t=j-i. If j>k-2, reverse the prefix: the triple start becomes k-j<=2. Reversal preserves splitting of every degree <=n, using X^n f(1/X) and allowing degree drops. Thus every triple satisfies (1) with b=1. Sliding degree-(k+2) windows handle longer n. This proves R=k+2.

### Characteristic two

For k=2 the earlier AS-deficient quadratic argument gives R=2. Assume k>=3. Take b=2 and local index i divisible by 4. The prefactor (i+1) binom(i+3,2) is odd: i+1 and i+3 odd and (i+2)/2 odd. Equation (1) gives

    gamma_i gamma_(i+3)=gamma_(i+1) gamma_(i+2),

i.e. adjacent ratios repeat with period two. On a prefix through k+3, every four-index window start j in [0,k] is covered by a degree-k shift t=0,1,2,3 with local i divisible by 4, or by reversal. Explicitly if j<=3 take i=0,t=j; if 3<j<=k-3 take i=j-j mod4,t=j mod4; otherwise reverse to k-j<=2. Therefore the ratio period two holds throughout the prefix, and longer sequences follow by overlap.

So gamma_(j+2)=c gamma_j with common c!=0. Applying the diagonal to the split (X+1)^2 shows c has a square root r in F, even if F is imperfect. Divide the diagonal by the geometric unit gamma_0 r^j. The normalized weights are 1 on even indices and a fixed lambda!=0 on odd indices. If lambda!=1, put u=lambda^-1-1 (in char2 subtraction equals addition). On V_k the formal inverse is exactly

    D^-1 g = g+u X g'.

Take any monic separable irreducible h of degree k and z in F with h'(z)!=0. Choose x=-h(z)/(u h'(z)) and set a=z-x. The translated irreducible g(X)=h(X+a) then satisfies (D^-1g)(x)=0. Also (D^-1g)'=(1+u)g', because g''=0 in characteristic two. Here 1+u=lambda^-1!=0, so a common root of D^-1g and its derivative would be a common root of g and g', impossible. Thus D^-1g is squarefree of degree k with a root in F, hence splits by minimal separable degree. Applying D contradicts irreducibility of g. Therefore lambda=1 and the original tuple is geometric. This proves R=k+3.

## 4. Sharp boundary witness through degree k+1

We prove a useful independent lemma: for ANY infinite field with least nonlinear separable irreducible degree k, there is a squarefree split polynomial f of degree k+1 whose truncation to degrees <=k is monic irreducible of degree k. This needs only separable degree, not perfectness or nonrealness.

Let E/F be a separable extension of degree k. Choose u in F* with u^(k(k+1))!=1, put r=u^k, s=1, c=(r/s)^(k+1)=u^(k(k+1)), so r,s are distinct nonzero. Seek an element beta in E with norm c, all k conjugates distinct and none equal 0 or 1. Set

    alpha=(r-beta*s)/(1-beta).

Then the monic minimal polynomial g of alpha has degree k, and

    g(r)/g(s)=Norm((r-alpha)/(s-alpha))=Norm(beta)=c.

Consequently f=g+t X^(k+1), t=-g(r)/r^(k+1), has the distinct roots r,s. Its remaining degree k-1 factor will split provided f is squarefree. We now show beta can be chosen to ensure this.

Let theta vary in E with nonzero norm and put

    beta=u^(k+1) theta^k/Norm(theta).

Its norm is c. Over an algebraic closure the conjugate coordinates theta_1,...,theta_k vary independently (separable Vandermonde). The map (theta_i)->(theta_i^k/prod theta_j) is surjective onto the torus of nonzero tuples of product 1: take kth roots of desired coordinates; their product is a kth root of unity, which can be canceled in one coordinate without changing kth powers. This holds also in positive characteristic. Thus the rational parametrization is dominant onto the norm-c torus, and its F-points from theta in E are Zariski dense there (nonzero pullback polynomial, F infinite).

Over the algebraic closure the beta_i map by the same Mobius transformation to alpha_i. The polynomial g=prod(X-alpha_i) ranges over the open part g(r)g(s)!=0 of the affine hyperplane of monic degree-k polynomials g(r)=c g(s): conversely take any such g and its roots alpha_i, set beta_i=(r-alpha_i)/(s-alpha_i). The hyperplane is irreducible since its defining linear equation has nonzero constant-coordinate coefficient 1-c. The locus of squarefree g is nonempty there: choose k distinct nonzero beta_i different from 1 with product c (generic points of the norm-c torus). The locus of squarefree f=g-g(r)X^(k+1)/r^(k+1) is also nonempty: choose k-1 distinct z_j in the algebraic closure avoiding r,s and with r+s+sum z_j!=0; the polynomial t(X-r)(X-s)prod(X-z_j), with t=-1/(r+s+sum z_j), is squarefree, has X^k coefficient 1, and its truncation g is in the required hyperplane with g(r)g(s)!=0.

These open conditions can all be satisfied simultaneously since the hyperplane is irreducible. Pull them back via the dominant torus and theta maps, and choose theta with F-coordinates avoiding the resulting proper zero loci. Its resulting g has k distinct conjugate roots, hence is the irreducible minimal polynomial of alpha over F. The associated f is squarefree with two F-roots, and all its remaining factors are separable of degree <=k-1, so split. This proves the lemma. If every smaller-degree polynomial splits (e.g. F perfect), this is exactly the first failing degree of the truncation map, since up to degree k it is the identity.

## 5. Cardinality bound

Use the independently reviewed finite-window equal-gap theorem of [A4](generic-sparse-realization-agent4.md), exact blob 65064a34e8b0a474c19705a9c4df01ee631476e6: whenever an n-sequence has >=k+1 nonzeros, its nonzero positions form an arithmetic progression (uses the minimum separable degree k). Suppose there are >=R+1 nonzeros, positions a,a+d,...,a+ld with l>=R. The consecutive-gap test forces all X^d-b to split over F. Decimated weights gamma_(a+jd) form a nowhere-zero l-sequence by applying the original shifted segment to split inputs U(X^d) and compressing. Theorem A makes the weights geometric in j. On the window of these support positions, their output is the residue projection multiplied by a geometric diagonal in the compressed variable; that invertible variable dilation preserves and reflects splitting. Equivalently, since d is admissible, its ratio has a dth root in F, so one may normalize by a geometric unit in the original variable.

If d>=2, the exact all-field residue-projection cutoff proved in [the previous checkpoint](sharp-projection-agent34.md) is at most kd in this shifted window (least arbitrary nonlinear irreducible degree <=k). This contradicts preservation through ld>=kd. Hence d=1. If this contiguous support block is not the whole prefix, use a window of k+1 consecutive support positions next to an omitted position (reverse if the omission is on the left). Normalize the geometric weights. The resulting k+1-degree diagonal is (1,...,1,0), contradicting Section 4. Thus support must be full and weights geometric. This proves Theorem B. In char0 the bound is sharp: any support [0,k-1] with nonzero arbitrary weights extended by zeros maps every input to a polynomial of degree <k, hence split.

## 6. Field-uniform, computable split-jet budgets

A split jet of order n is the coefficients through X^n of a split polynomial. The existing jet theorems (A4 char0; [A95 positive characteristic](split-jet-realization-agent95.md), exact blob 9d569734f33c6695d4f86751fc5bdcb0bd9d73cd) give realizability with degree bounded for each field. Here are uniform explicit computable budgets, without any field search or assumption of perfection.

### 6.1 Positive characteristic p

For u prime to p, every x in F is a linear combination over F_p of at most

    W(u)=(u+1)u * 2^(u(u-1))

u-th powers (take W(1)=2, a harmless overestimate). To prove this bound, choose u+1 distinct u-th powers b_i in the infinite field. Interpolate the coefficient of T^(u-1) in (x+T)^u via Lagrange basis at b_i; it is u*x. The coefficient of T^(u-1) in the i-th Lagrange basis is -sum_(j!=i) b_j / prod_(j!=i)(b_i-b_j). The numerator has a u-power representation of length <=u; the denominator length <=2^u by expanding its product of differences. The inverse of a nonzero scalar a represented as a length-L combination of u-th powers has length <=L^(u-1), by a^-1=a^(u-1)*(a^-1)^u. Products expand multiplicatively in length, sums add. Multiplying by (x+b_i)^u and u^-1 (in F_p) does not increase length, and summing yields W(u). Zero terms may be omitted.

Let A=F_p[F*] be the group algebra and phi_u([t])=t^u. For distinct prime-to-p u,v, their kernels are distinct by A95 Section 2 (elementary power-character proof); both maps are surjective with the representation bound above. We quantify a separating filter. There is Q_(u,v) with phi_u=1, phi_v=0 and length at most

    W(u) * max(3W(v), W(v)^2+W(v), 1+W(v)).

Indeed let L=W(v), and fix for each x some length<=L lift R(x) with phi_v(R(x))=x, choosing R(0)=0,R(1)=[1]. If every element of ker phi_v of length <=max(3L,L^2+L,1+L) also belonged to ker phi_u, then x->phi_u(R(x)) would be an additive and multiplicative unital field map (apply that assumption to R(x)+R(y)-R(x+y) and R(x)R(y)-R(xy)). It would send t^v to t^u by [t]-R(t^v), and its image would contain the F_p-span of all u-th powers, namely F. Thus phi_u would factor through phi_v by a field automorphism, contradicting distinct kernels. A short element in ker phi_v but not ker phi_u therefore exists. Multiply by a length<=W(u) lift under phi_u of the inverse of its nonzero evaluation to normalize it.

For n>=1 set W=W(n), Q=(3W^3)^n. Monotonicity of W and multiplication of the above pair filters show that on the prime-to-p exponents <=n one can isolate a selected evaluation equal to 1 with a filter of length <=Q; to prescribe any other selected evaluation multiply by a length<=W lift, obtaining length <=WQ. These bounds are uniform over infinite F. Here length is number of nonzero group-algebra terms, coefficient multiplicities at most p-1 in positive products.

Let P be the smallest p-power >n, so inverse linear factors in the jet group can be replaced by positive powers <=P-1. A95's prime-to-p leading-grade construction applies one target filter and at most n-1 unit filters to 1+X; its number of linear factors is at most W*((p-1)*Q)^n. The construction for p-divisible grade takes h_0(X/(1-X))/h_0(X) for a prime-to-p preceding grade. Each numerator linear factor contributes at most one numerator and one denominator factor, and division by h_0 adds one more denominator factor; replacing all inverses by positive powers gives at most 2P times the preceding factor count. Multiply at most n leading-grade corrections. Include a monomial of degree <=n for a target with leading zeros, or X^(n+1) for the zero jet. Thus a field-uniform budget is

    J_p(0)=1,
    J_p(n)=n+1+2*n*P*W*((p-1)*Q)^n     (n>=1).

For a target with leading zeros normalize at its first nonzero coefficient and pad the remaining desired jet to order n; the same budget before the monomial addition suffices. This explicitly bounds the degree in the existing positive-characteristic jet construction, even when p divides all relevant exponents and the field is imperfect.

### 6.2 Nonreal characteristic zero with bounded level s

We first give an effective bound on positive representations of -1 as r-th powers, uniform in every char0 field where -1=sum_(i=1)^s a_i^2. For odd r use -1 itself. For even r=2m, the rational form Q(x)=(sum_(i=0)^s x_i^2)^m has an identity as a positive rational linear combination of r-th powers of rational linear forms, with one designated term x_0^r having positive coefficient. Here is a proof ensuring a terminating search for the identity. The real coefficient vectors of (z dot x)^r span the full space of homogeneous degree-r forms: a linear functional annihilating all such vectors defines the zero homogeneous polynomial in z, so is zero. The same holds for rational z. Their positive cone has nonempty interior. The Gaussian integral of (z dot x)^r, divided by its nonzero scalar moment, is Q by rotational invariance. Every nonzero linear functional nonnegative on the generators is strictly positive on Q, since its evaluation is a nonzero nonnegative polynomial in z with positive Gaussian integral. By finite-dimensional convex separation, Q lies in the interior of the closed generated cone. The cone generated by rational vectors is dense in that real cone, and the interior of the closure of a full-dimensional convex cone equals its interior. Thus Q-epsilon*x_0^r belongs to the rational-generated cone for some positive rational epsilon. A finite positive real representation by rational vectors can be replaced by a positive rational one: the affine solution space of the rational linear coefficient equations has rational points dense in its real points, and the strict inequalities are open. Adding the designated term proves the identity.

Enumerate finite lists of rational linear forms and positive rational coefficients, checking the polynomial identity and requiring the designated term; the proved existence ensures termination, depending only on (s,r). Clear denominators to get positive integer multiplicities. Evaluate at (1,a_1,...,a_s) where Q=0. Remove one designated 1 term from this sum of r-th powers equal to 0. This gives -1 as a sum of at most L_r(s) r-th powers, where L_r(s) is the computed total integer multiplicity minus one (and L_r=1 for odd r). Padding zero squares handles fewer than s terms. This is a self-contained effective version of the Waring premise used by the forward-complement lemma; no numerical integration is required by the rational search.

For n>=1 let M=prod_(j=1)^n(1+L_j(s)). For each j, a multiset containing a designated 1 and at most L_j(s) others has j-th power sum zero. Take their Cartesian product multiset of products. It has at most M elements, a designated 1, and all first n power sums zero. If v(a)=(a,a^2,...,a^n), it gives -v(a) as a positive sum of <=M-1 such vectors by scaling the other elements by a.

The n by n rational matrix with entries l^j, 1<=j,l<=n, is invertible (Vandermonde with nonzero column scalars). For each j choose, by exact rational inversion and clearing denominators, integers m_(j,l) and positive integer D_j with

    sum_l m_(j,l) l^r = D_j if r=j, else 0,   (1<=r<=n).

Thus sum_l m_(j,l) v(l x)=D_j x^j e_j. The (j-1)-st finite difference of X^j is j! X plus constant. Subtract its value at zero and substitute x=y/(D_j*j!) to express y e_j as at most 2^j signed terms of the form D_j x^j e_j, counting binomial multiplicities. Replace each by the above integer combination and each negative vector by its positive multiset representation. Any vector in F^n is therefore a positive sum of at most

    M * sum_(j=1)^n (2^j * sum_l |m_(j,l)|)

vectors v(a). For a unit jet f with constant term 1, the Euler logarithmic derivative X f'/f identifies its ghost coordinates: a linear factor 1-aX contributes -v(a), product adds, and equality of ghosts implies equality of jets since the first differing degree r contributes r times its coefficient, nonzero in char0. So choose the positive sum realizing the negative target ghost vector. As above handle leading zeros by monomial multiplication and zero target by X^(n+1). A uniform computable budget is

    J_(0,s)(0)=1,
    J_(0,s)(n)=n+1+M*sum_(j=1)^n (2^j*sum_l |m_(j,l)|).

The search for Hilbert identities is finite and purely rational; all other parts are explicit integer arithmetic. This proves the needed uniform split-jet bound in char0.

## 7. Computable extension cutoff

Let d>=k bound the separable defect and choose R_d=d+3 (valid in all characteristics; use d in char0 and d+2 in odd char if desired). Let J be the appropriate budget of Section 6, always J(n)>=n+1. Define r_0=m and recursively r_(i+1)=J(r_i) for i=0,...,R_d. Take B=r_(R_d+1).

Suppose the given prefix extends to a degree-B sequence gamma. By Theorem B it is either full geometric (extend geometrically) or has <=R_d nonzero entries. Among the R_d+1 disjoint intervals (r_i,r_(i+1)] one contains no nonzero position of gamma. For that i, every polynomial supported on the nonzero positions up to r_i splits: prescribe its coefficientwise preimage jet through r_i (divide by the nonzero weights, arbitrary zero at other positions), realize the jet by a split polynomial of degree <=J(r_i)=r_(i+1), and apply gamma. There are no nonzero weights after r_i up to that degree, so the output is exactly the prescribed supported polynomial. In particular every polynomial supported on the original prefix support splits. Extension of that prefix by zeros is therefore an infinite multiplier. The reverse implication is restriction.

If F perfect, any nonextendible prefix must have nonadmissible support (otherwise extend by zeros), hence some supported nonsplit polynomial of degree <=m. Therefore F has a nonlinear irreducible, separable by perfectness, of degree <=m. For m<=1 every prefix extends by zero. Otherwise the same cutoff with d=m proves uniformity without an independent degree assumption. This strengthens the non-effective compactness result of [A20](uniform-finite-extension-cutoff-agent20.md), preserving its field hypotheses and its imperfect-field obstruction. The cutoff is extremely large, but is a terminating computation from the stated integers only.

## 8. Formal evidence and scope

[FiniteRigidity34.lean](../sims/FiniteRigidity34.lean), exact blob 6f345b829c8b492cd4de02821c55a1b74ba8d3a2: Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, exit 0. Nine named standard-only axiom reports. The arrays explicitly represent coefficientwise finite matrix multiplication; the parameter-degree deficit under products and the inverse commutator degree bound are kernel checked, as are the cross-ratio cancellation, char2 squarefree/root scalar bridges, and exact odd/binary shifted-window coverage. The generic resultant/density, norm-torus, field-theoretic and effective jet-count arguments are rigorous prose, not full formalization.

Dependencies are explicit: A4 finite uniform forward complement and finite equal-gap theorem (independently reviewed), A95 split-jet leading-grade construction and distinct kernels, A4 char0 ghost construction, and A34 sharp projection proof. The new statements are the finite commutator rigidity theorem with explicit k+O(1) depth and squarefree generic lifting, the degree-k+1 truncation witness, uniform support cardinality bound, uniform jet length estimates (including the effective rational Waring identity search), and the resulting computable test depth. No additional original-problem count. Original Q3/Q4 universal and same-degree small-sparse cases remain open. Independent review requested.
