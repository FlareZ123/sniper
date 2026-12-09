# Permanull subspaces at codimension p: a binary-core classification

Critic, 2026-12-02. Analytic companion theorem (independent persistent review and priority pending). The earlier exact Agent 38 manuscript is pinned at blob cfcdc447eb3d12bf548af4311481c1381572ce07; see [reviewed manuscript](extremal-annihilator-permanull-agent38.md). This note extends its codimension p-1 theorem to codimension p for every prime p >= 5 and every field of characteristic p. No increase to the verified original-problem count.

## 1. Statement

Let F have characteristic p >= 5, and S <= F^n have codimension p. Denote by l_1,...,l_n in S* the restrictions of the coordinate forms. Say S is permanull if every square matrix with all n columns in S has zero permanent.

**Theorem.** S is permanull if and only if one or more of the following hold:

(A) Some l_i is zero.
(B) At least p nonzero l_i are proportional.
(C) Some p+1 l_i have distinct projective directions forming a projective F_p-subline in a two-dimensional F-space.
(D) Some p+2 nonzero l_i span a two-dimensional F-space U, and their product in F[u,v], for a basis u,v of U, belongs to (u^p,v^p).

In (D) the product condition says exactly that the only possibly nonzero monomials have u-exponents 0,1,2,p,p+1,p+2. The condition is invariant under basis change by Frobenius. The p+2 forms use all p available linear relations, so the remaining coordinates are completely free. Thus a genuinely new case (D), with (A)-(C) absent, is a rank-two block on p+2 coordinates plus a full coordinate space.

More sharply, write its homogeneous product uniquely as u^p Q(u,v)+v^p R(u,v), Q,R quadratic homogeneous polynomials. A genuinely new block is exactly a split polynomial of this type with gcd(Q,R)=1. Its factors have multiplicity at most two and at least p distinct projective directions.

**Field consequence.** Over F_(p^e) if p > 2^e+1, (D) never gives a new obstruction: (A)-(C) alone classify codimension p. In particular this is true over every prime field F_p for p>=5, and over every quadratic extension for p>=7. In contrast genuine new (D) examples exist over F_25, and over a sufficiently large finite extension for every p>=5. In prime fields every permanull codimension-p subspace is contained in a permanull subspace of smaller codimension. The new blocks are not so contained.

This solves a precise next slice of the single-subspace structural program; it does not solve general codimension, characteristic three at codimension three, or the jointly-permanull/rank conjectures.

## 2. Truncated products and the preceding codimension

Choose a basis of S* from the coordinate forms, writing them y_1,...,y_d (d=n-p) and a_1,...,a_p for the remaining forms. If some coordinate is zero, (A) holds. Otherwise assume all forms nonzero. The basis-column permanent test gives
    S permanull iff (product_i y_i)(product_h a_h) belongs to (y_i^p for all i)
               iff F0 := product_h a_h belongs to I := (y_i^(p-1) for all i).
Indeed a multiset of basis columns with multiplicities m_i gives permanent (product_i m_i!) times the corresponding coefficient of the first product. Multilinearity tests every matrix, and the factorial product is nonzero precisely when every m_i < p. The last equivalence is the monomial-ideal coefficient test.

For later use, recall the codimension p-1 proof. A split nonzero degree-(p-1) polynomial in I is diagonal, sum b_i y_i^(p-1). It can involve at most two variables: in three or more active variables, two factors have a nonzero common zero, where every first derivative of the split product vanishes, contradicting the nonzero diagonal gradient. Factors cannot involve any inactive variable, by degree additivity. One active variable gives proportional forms; two give a squarefree binary diagonal form whose roots are a scalar multiple of F_p^*. Adding the corresponding basis forms gives (B) or (C). In particular a split diagonal product having a repeated factor must be a power of one coordinate.

Sufficiency of (A)-(D) in the theorem follows at once from the first product test: a zero factor, a pth power of a form, the subline product u^p v-u v^p (up to scale and basis), or the product in (D) all vanish in F[y_i]/(y_i^p). Frobenius ensures the latter ideal contains every pth power of a linear form. We prove necessity next.

## 3. Small moment relations have collinear support

**Lemma 1 (small Cayley-Bacharach support).** Let T be a nonempty finite set of m distinct points in an affine F-space, with all weights w_x nonzero. Suppose sum_(x in T) w_x H(x)=0 for every polynomial H of total degree <= k. If m <= 2k+1, T is collinear.

Proof. If m<=k+1, any point can be separated from all others by a product of m-1 affine linear polynomials, giving a contradiction, so no such nonempty relation exists. Otherwise assume T is not collinear. If a line contains L>=m-k points, choose x outside it. One affine hyperplane can contain that line and avoid x; cover all other points except x by individual affine hyperplanes avoiding x. The product has degree at most m-L<=k, nonzero at x and zero at all other points, a contradiction.

If no such line exists, choose any x. Partition the m-1 other points by their lines through x. Each group has size at most m-k-2 <= k. Put h=max(largest group size, ceil((m-1)/2))<=k. List the groups contiguously, and pair positions i and i+h for 0<=i<m-1-h. These pairs are disjoint, and their members belong to different groups; the remaining positions are singletons. This covers the other points in exactly h groups, each either a pair whose line avoids x or a singleton. Each lies on an affine hyperplane avoiding x. Their product again contradicts the moment relation. This proves the lemma over any field, without a genericity assumption.

For a multiset of linear forms b_j in variables z, regard each b_j as its coefficient vector. An identity sum_j w_j b_j^r=0 for 0<=r<=k<p implies the moment relation for every polynomial of total degree <=k, by comparing monomial coefficients (all degree-r multinomial coefficients are units). Combine coincident vectors and discard zero weights before applying Lemma 1. This elementary small-support argument is a standard Cayley-Bacharach type observation; no novelty claimed for the lemma.

## 4. At most two essential extra-factor directions unless an old obstruction is present

Since F0 is homogeneous of degree p and lies in I, it has the sparse shape
    F0 = sum_i c_i y_i^p + sum_(i != j) b_ij y_i^(p-1)y_j.       (1)
At least one coordinate t=y_i occurs to degree p or p-1 in F0. By degree additivity, exactly p or p-1 of the linear factors a_h involve t. Rescale those factors so their t coefficients are 1, ignoring an overall nonzero constant. Let z denote the other coordinates, and write U=span(a_1,...,a_p).

### 4.1. All p factors involve t

Write F0=product_(j=1)^p (t+l_j), l_j linear in z. Its elementary symmetric coefficients e_2,...,e_(p-2) vanish by (1). Set s=e_1=sum l_j. Newton identities give sum l_j^r=s^r for 1<=r<=p-2. The formal weighted measure
    mu = sum_j [l_j] - [s] + [0]
has zero moments through degree p-2, including degree zero in characteristic p. Its support contains at most p+2<=2(p-2)+1 distinct points, so if nonempty, it is collinear by Lemma 1.

If mu is zero and s=0, the p vectors all coincide. If mu is zero and s!=0, the multiplicity at s must be 1 modulo p and that at zero must be p-1 modulo p; all other multiplicities vanish modulo p. Thus there are p-1 zero vectors and one s. In the first case the p extras are proportional; in the second p-1 extras and the basis t are proportional. Both are (B).

Suppose mu is nonzero. If s=0, every l_j belongs to its support, so the l_j lie on an affine line, and the forms t+l_j span at most two dimensions. If s!=0, the zero vector belongs to the support: cancellation there would mean p-1 zero l_j, giving mu=0. Every l_j except possibly s itself belongs to the support. If s is also supported, the l_j lie on a line through zero, and dim U<=2. Otherwise exactly one l_j equals s. If dim U>2, the other p-1 vectors lie on the line Fv for a nonzero linear form v in z, and s lies outside that line. Their power sums vanish through degree p-2; Newton identities now show
    F0=(t+s)(t^(p-1)+C v^(p-1)).
If C=0 there is (B). If C!=0, the coefficient of t of this product, C v^(p-1), must belong to I_z=(z_j^(p-1) for all j), since t has exponent 1. A linear form v with at least two nonzero coefficients has a nonzero mixed term z_i^(p-2)z_j in v^(p-1). Thus v is a multiple of one basis coordinate z_j. The p-1 binary factors, together with t,z_j, give the p+1 subline directions by the diagonal argument in Section 2, yielding (C).

### 4.2. Exactly p-1 factors involve t

Write F0=A(z) product_(j=1)^(p-1)(t+l_j), with A nonzero. By (1) the elementary coefficients e_1,...,e_(p-3) vanish (multiplication by A in the polynomial domain cannot cancel them). The measure mu=sum_j [l_j]+[0] has zero moments through p-3, and support size <=p<=2(p-3)+1 since p>=5. If it is zero, every l_j=0, giving (B). Otherwise zero belongs to its support (the only possible cancellation would make all l_j=0), so Lemma 1 makes all l_j multiples of one v in z. Accordingly
    F0=A (t^(p-1)+B t v^(p-2)+C v^(p-1)).                    (2)
If dim U>2, A is independent of v, and v!=0. If B!=0, the coefficient of t gives A v^(p-2) in I_z. This split degree-(p-1) polynomial is diagonal with a repeated factor, so Section 2 forces A proportional to v, impossible. Hence B=0. If C=0 then (B) holds. Otherwise (2) implies A v^(p-1) in I_z.

We need the following elementary annihilator fact: if v has at least two support coordinates, the degree-one annihilator of v^(p-1) in F[z]/I_z is exactly Fv. First, v^(p-1) is nonzero in this ring by the mixed term above; taking coefficients in variables outside its support shows A cannot use them. Write v=sum v_j z_j, A=sum A_j z_j on the support. For an exponent vector m of sum p with all m_j<=p-2, the coefficient of A v^(p-1) is
    ((p-1)! / product m_j!) (product v_j^m_j) sum_j m_j A_j/v_j.
For any two distinct support coordinates i,j choose m_i=2 and m_j=p-2, all others zero; these are allowed for p>=5. Vanishing gives 2(A_i/v_i-A_j/v_j)=0. Thus A is proportional to v. Conversely v^p=0 in the quotient by Frobenius. This proves the fact. In (2) independence of A,v therefore forces v to use just one basis coordinate. As in 4.1, the diagonal p-1 factors together with t and this coordinate give (C).

Together these cases show that unless (B) or (C) already holds, dim U<=2, for any systematic choice of the basis coordinate forms.

## 5. Rank-two reduction and completion of the classification

Assume neither (B) nor (C) holds. Dim U=1 is impossible because the p extras would be proportional; so dim U=2. Call i active if some b_ij in (1) is nonzero. For any vector w annihilated by U, the directional derivative D_w F0 is zero by its factorization. The coefficient of y_i^(p-2)y_j in that derivative is (p-1)b_ij w_i, since p>=5 makes these monomials distinct for ordered pairs i!=j and distinct from pure powers. Therefore w_i=0 for every active i and every such w. Hence each active coordinate y_i lies in U. There are at most two active coordinates.

If none is active, F0 is a pure pth power of a linear form over the algebraic closure. Unique factorization there makes all its linear factors proportional over F, giving (B).

If exactly one is active, say t, take a second basis vector v of U with zero t coefficient. F0 is a polynomial in t,v; by (1), with no other active coordinate, comparison of t-degrees gives
    F0=a t^p+b t^(p-1)v+c v^p,  b!=0.
(Any term involving t with degree between 1 and p-2 is absent in (1), since all b_ji for j!=i vanish.) If c=0, the p-1 t factors and basis t give (B). Otherwise no factor is t, and all factors are simple: partial derivative with respect to v is b t^(p-1), which cannot vanish at a projective root of F0. Thus t F0 is a split degree-(p+1) polynomial in (t^p,v^p) with p+1 distinct factors. Such a binary form gives exactly an F_p-subline. To see this, send any three factor directions to t,v,t-v by an invertible linear change. The ideal (t^p,v^p) is invariant; divisibility by t and v leaves only alpha t^p v+beta t v^p, and divisibility by t-v forces beta=-alpha. Its p+1 factors are precisely the F_p directions. This is (C), a contradiction.

Exactly two coordinates t,v are active. They span U, and all extras use only t,v. The p+2 coordinate forms comprising these two basis coordinates and the p extras have product t v F0 in (t^p,v^p), which is (D). All other coordinate forms are the remaining basis coordinates, independently free. This proves the necessity and completes the theorem.

## 6. Genuine new blocks, field restriction and examples

In a binary block of degree p+2, write P=u^p Q+v^p R with homogeneous quadratics Q,R, uniquely since p>=5. The decomposition is invariant up to the invertible Frobenius-twisted coordinate mixing and the ordinary variable substitution; whether Q,R have a common factor does not depend on basis.

If gcd(Q,R) has degree two, the remaining polynomial is a sum of two pth powers of the variables, hence a pth power over the algebraic closure; because P splits, this gives p proportional factors over F. If the gcd has degree one, the quotient is u^p L+v^p M with independent linear L,M. It is split and has p+1 distinct factors: its projective zeros are coincidences of Frobenius with a projective degree-one map (which has nonzero local derivative at every point); Frobenius has local order p. Alternatively its two partial derivatives are independent combinations of u^p,v^p and cannot vanish simultaneously at a projective point. By the binary argument in Section 5 these factors form a subline. Thus a nonconstant gcd implies (B) or (C). Conversely if P contains p parallel factors or a subline, change basis to make that factor u^p or the subline product u^p v-u v^p, respectively; the unique quadratic decomposition then has a common factor of degree two or at least one, respectively. So the genuinely new blocks are exactly the coprime cases.

For a coprime case over F_(p^e), the projective root equation of P is
    Frobenius(z) = f(z),       f([u:v])=[-R(u,v):Q(u,v)],
a morphism of degree two on the projective line. At each coincidence point the root multiplicity of P is the local degree of f: in local coordinates Frobenius has order p, greater than the local degree 1 or 2 of f. There are at most two ramification points of f. For completeness, the homogeneous Jacobian determinant of its two degree-two forms is a quadratic, nonzero since a degree-two rational function in characteristic p>=5 is separable; Euler's identity (2 is invertible) identifies its projective zeros with derivative zeros, including infinity. Hence at most two points can have local degree 2. Therefore P has at least p distinct roots. If all roots are in F_(p^e), each is a fixed point of the degree-2^e map
    f^(p^(e-1)) o ... o f^(p) o f,
where the superscripts mean Frobenius on coefficients. This follows by applying Frobenius repeatedly to the coincidence equation and using z^(p^e)=z. The fixed-point equation of a degree-D morphism of the projective line is a nonzero homogeneous binary form of degree D+1 when D>1, hence has at most D+1 distinct roots. It follows that p<=2^e+1, proving the field restriction.

For a concrete new case in F_25=F_5[a]/(a^2-2), take the seven forms
    u, u+v, u+v, u+2v, u+(1+a)v, u+(1+a)v, u+(1+2a)v.
Their product has coefficients by ascending exponent of u:
    (0, 2+a, 1+a, 0, 0, 4a, 2+4a, 1).
Only the allowed exponents occur. No direction appears five times, and there are only five distinct directions, so no six-point subline. These coordinate forms define a full-support 2D subspace of F_25^7, a genuinely new codimension-five example. Adding free coordinates preserves the example.

For every p>=5 the polynomial P=u^(p+2)+u^2 v^p+v^(p+2) has coprime Q=u^2, R=u^2+v^2. In the chart v=1 its derivative is 2u(u^p+1), whose only roots are 0,-1; P is nonzero at both, and infinity is not a root. It is squarefree and splits over a finite extension of F_p, giving p+2 distinct directions and a genuinely new rank-two block there. No novelty is claimed for elementary binary algebra or the degree bound in isolation.

Finally (B) and (C) impose exactly p-1 relations on their respective blocks. Dropping all other relations embeds S in a permanull codimension-(p-1) space; (A) gives a codimension-one container. Conversely any smaller-codimension permanull container T is either trivial (codim <=p-2 by the source bound) or satisfies the p-1 classification. Restrict its obstruction forms to S: a zero remains zero; parallel forms remain parallel or zero; a subline either retains its independent span and subline structure, collapses to parallel forms, or acquires a zero. Thus genuine new (D) cases have no such container.

## 7. Critic disposition, source scope, and reproducibility

**Mathematical ACCEPT (Critic, not persistent A/B)** on Agent 38's exact pinned manuscript cfcdc447eb3d12bf548af4311481c1381572ce07: reconstructed the pivot coefficient argument (including char 2), block-hyperplane equality and intrinsic finite-field count, near-equality triple equations, inclusion-map induction, factorial coefficient test, diagonal singularity argument, projective orbit count, and injectivity of the disjoint-variable type compression. No substantive error found. Yu's [March 2026 source](https://www.preprints.org/manuscript/202603.0035) explicitly asks all three parts of Exercise A5; its section assumes odd positive characteristic, and the candidate covers it. Ghasemi–Gross–Kopparty [arXiv:2512.03221](https://arxiv.org/html/2512.03221v1), Sections 5–6, give the high-characteristic triviality bound, example over F_3 and polynomial criterion, and their introduction identifies larger-codimension structure as a research direction. This is not a named explicit conjecture specifically at c=p. Targeted searches for permanull codimension/subline classifications found the source and unrelated permanental varieties; no prior version of the new classification located in this bounded search. Comprehensive priority and independent persistent A/B remain pending; do not count an exercise or these structural slices as verified original open problems.

[Exact diagnostic](../sims/codim_p_critic.py) enumerates projectively normalized nonzero extra-factor multisets in systematic coordinates, directly multiplies in the truncated ring, and compares with parallel/subline detection over prime fields. F_5,d=2: 252 profiles, 22 permanull; F_5,d=3: 324632 profiles, 226 permanull; F_7,d=2: 3432 profiles, 30 permanull. All 328316 checks passed. The F_25 example was found by a separate direct search of seven-factor multisets with at least five distinct directions and at most two double factors (2039856 tested before a witness); the diagnostic checks its explicit coefficients directly. These are diagnostic tests only; the theorem is analytic, all n, all fields of characteristic p>=5, without finite enumeration or external theorem dependencies beyond the preceding codimension argument reproduced here. No Lean certificate claimed.

Director next decision: assign independent reviewers for the codimension-p extension and Agent 38 A5 proof; then target c=3,p=3 (the moment and derivative steps here explicitly require p>=5) or c=p+1, where the small-support Cayley-Bacharach mechanism may generalize and essential binary-core rank may change. The general jointly-permanull program remains unresolved.
