# Semisimple block rigidity and local 2-club lift codes

Agent 15, 7 December 2026; distinct composite-primary lane of issue #4159. Author-level partial theorems, no original-problem count. Source is the literal AU rank-two q-matroid of Alfarano–Degen, arXiv:2605.15780v1, Definition 4.4 and §7(c). Prerequisites: A89 exact incidence, A31 cyclic carrier transport (blob 049d4da8a5fb2ef87ed4258bdb1f946b42c6fb16, review pending), and [A15 block interpolation and simple-carrier descent](block-frobenius-primary-agent15.md), blob f6b307930507cb37aa58e9b11eaeba4a4ac175aa. A77 already handles the repeated cubic n=6 label structure; Theorem A below is a different higher-degree structural result under an explicit common K-linearity hypothesis.

## Theorem A. Fixed hyperplane subpencil for semisimple heads

Let F=GF(q), K=GF(q^d), d>=3, n=kd, k>=2, q>k. Suppose a square rank-two AU matrix representation has normalized semisimple primary head A=alpha I acting on V=K^k, alpha of degree d, and after one invertible shortening reparameterization all shortened row operators C_i are K-linear. Let U=span_F(C_i) (dimension n−2, all nonzero operators invertible).

There exists a fixed F-subspace U0 of U of dimension n−d such that for every t!=0 the evaluation U0(t) equals the unique largest K-subspace of U(t), a K-hyperplane S(t). For any C0 in U minus U0, the space U0 + K C0 is an n-dimensional F-linear nonsingular pencil. There is also an F-linear map b:U→K with kernel U0 and rank d−2 such that for every C in U,
   (C − (b(C)/b(C0)) C0)(t) belongs to S(t) for all t!=0.
The K-span of these adjusted operators and U0 has evaluation S(t) at every t!=0. After normalization by C0 its nonzero elements have no nonzero K-eigenvalue. We do NOT assert that U0 itself is K-linear for k>=3 or that the completed pencil contains U.

In the special case k=2, however, U0 is K-linear, and U is contained in a K-linear two-dimensional nonsingular pencil. The square representation has a same-width field realization over GF(q^(2d)). Thus for d>=3, q>=3, a semisimple degree-d head on K^2 with common K-linear shortened rows cannot establish square rank-two purity. If the corresponding field AU is impossible, that entire conditional matrix class is impossible. The d=3 case is compatible with A77's stronger cubic theorem; the new scope includes every d>=4.

### Proof

Use the normalized evaluation E_(a,b,c)(s,t)=a s+b A s+sum c_i(B_i s+C_i t), as in the pinned A15/A31 results. Pair V=K^k with its K-dual via the field trace. On the right dual the head T=A* is multiplication by alpha as well. The exact support identity
    dim_F {t:D(t)H=0}=dim_F(H intersect TH)
for every right two-space H implies every nonzero t has H_t=ker D(t)=span_F(y,alpha y), with unique projective [y]. There is no invariant two-space since d>=3. Its K-span is the right K-line Ky. Therefore U(t), the F-annihilator of H_t, contains the K-hyperplane
    S(t)={v in V:y(v)=0 in K}.
Every K-subspace of U(t) is contained in S(t), since Tr(lambda y(v))=0 for all lambda in K implies y(v)=0. This proves uniqueness of its largest K-subspace; we must show this is the evaluation of one FIXED subpencil.

Extend scalars from F to K. Separability splits V tensor_F K into d independent blocks V_j=K^k, with eigenvalues lambda_j=alpha^(q^j), j=0,...,d−1. Write x_j for the k independent coordinates of the parameter in block j, and x for their aggregate. In the fixed F-basis of U, let E(x):U tensor_F K→V tensor_F K have columns C_i x. Its block of rows E_j(x_j) depends only on x_j, by common K-linearity. Let M(x)=[E(x), A E(x)].

For rational nonzero t, E(t) has rank n−2 and M(t) rank n−1, from exact support incidence and absence of invariant two-planes. Each n-minor of M in split coordinates is multihomogeneous degree k in each block. The Frobenius substitution x_(j,l)=z_l^(q^j) is injective on its monomials because k<q; each substituted exponent is less than |K|. The substituted polynomial vanishes on all z in K^k, so is identically zero by the iterated root bound. Therefore over K(x) the ranks of E and M are exactly n−2 and n−1.

Let H=ker E^transpose, a two-dimensional space over K(x), and take a nonzero generator g of ker M^transpose. We may choose g by cofactors nonzero at some rational t, where all its d block components are nonzero: a nonzero rational y has nonzero conjugate images in all blocks. Thus each g_j is nonzero generically. Since T is scalar lambda_j on block j and these d scalars are distinct, g and Tg are independent and H=span(g,Tg).

**Step 1: the kernel direction in each block depends on that block alone.** Delete the entire block i of E, i.e. restrict its row space to the remaining (d−1)k rows. A row relation is precisely a vector of H with block i zero. This relation space is one-dimensional, generated on the remaining blocks by
    ((lambda_j−lambda_i) g_j)_(j != i).
The deleted-block matrix has coefficients only in the variables x_l for l!=i. Its unique projective row relation is defined over that rational function field. Hence for j!=i, every ratio of coordinates of g_j (using a fixed nonzero denominator coordinate) belongs to K(x_l:l!=i). Intersecting these fields over i!=j gives K(x_j). The elementary intersection fact is as follows: rational functions in disjoint sets of algebraically independent variables over a common field that are equal lie in that common field, by clearing denominators and comparing a nonzero numerator/denominator coefficient; iterate this over the excluded blocks. Choose a nonzero vector h_j(x_j) over K(x_j) spanning the same line as g_j, and write g_j=a_j h_j, all a_j!=0.

**Step 2: separate-variable Gale rigidity.** Put v_j(x_j)=E_j(x_j)^transpose h_j(x_j), an element of (U tensor_F K)^* over K(x_j). It is nonzero, since E_j has full row rank k: a row relation supported solely on block j would be a combination of g,Tg vanishing on the d−1 other nonzero blocks, impossible for d>=3 and distinct lambda values.

The entire relation space of v_0,...,v_(d−1) is two-dimensional, with basis (a_j)_j and (lambda_j a_j)_j. Indeed a relation gives a row relation of E whose block j is a multiple of h_j, hence lies in H, and conversely these two relations follow from g,Tg. Any nonzero relation thus has coefficients a_j(c+e lambda_j) and can vanish at at most one index. Consequently every d−2 of the v_j are independent.

Fix any j. The relation omitting j is
    sum_(i != j) a_i(lambda_i−lambda_j) v_i=0.
It is the unique projective relation on the d−1 other vectors, and they depend only on x_i, i!=j. For any fixed k0!=j, the ratios a_i/a_k0 for i!=j thus lie in K(x_l:l!=j), obtained by solving that one-dimensional nullspace and dividing by the nonzero constants lambda_i−lambda_j. Now the relation
    (a_j/a_k0) v_j = −sum_(i != j) (a_i/a_k0) v_i
shows that the projective direction of v_j also lies in K(x_l:l!=j). It already lies in K(x_j). Intersecting the two disjoint-variable fields shows that its projective coordinates are constant in K. This argument also applies when d=3, in which case all v_j are proportional and their common direction is fixed.

Let l_j be a nonzero constant vector in (U tensor_F K)^* representing v_j. The span L of the l_j has dimension d−2, with any d−2 independent. Frobenius on the scalar extension permutes blocks, their eigenvalues, and the unique generic line ker M^transpose. It therefore takes the projective h_j, then v_j, then l_j to the corresponding next block. In particular L is Frobenius-stable. It is defined over F: the unique reduced row-echelon basis of the invariant row subspace L is unchanged by coefficient Frobenius and thus has entries in F. The F-annihilator U0 of L in U consequently has dimension (n−2)−(d−2)=n−d. Equivalently, on the F-basis coordinates of U, U0 is the kernel of b(C)=l_0(C) in K, because l_j are its conjugate projective rows and c has F coordinates.

**Step 3: specialize without denominators.** For C in U0, its block-j evaluation is annihilated by h_j(x_j), since E_j^transpose h_j is proportional to l_j. Therefore every k-minor of the evaluation of the F-basis of U0 in identity block j=0 is identically zero as a polynomial over K in x_0. This statement has no denominators. At every rational nonzero t, dim_K span U0(t)<=k−1. But evaluation of U0 at t is F-injective (nonzero operators of U invertible), so dim_F U0(t)=(k−1)d. Its K-span is thus exactly a K-hyperplane and U0(t) equals that hyperplane as an F-space. By uniqueness of the largest K-subspace of U(t), it is S(t).

Choose C0 outside U0. For any t!=0, C0(t) does not belong to U0(t), because evaluation on U is injective. Therefore a nonzero member of U0+K C0 cannot kill t: if its coefficient on C0 is nonzero, the C0 term is outside S(t) whereas the U0 term is inside; otherwise use nonsingularity of U0. The direct sum has F-dimension n.

For each C in U, let P=C−(b(C)/b(C0)) C0. Its identity-block evaluation is annihilated by the same h_0(x_0), so the k-minors of the enlarged pencil U0+K P vanish identically, again without denominators. Hence P(t) belongs to S(t) at every t!=0. The same holds for all K-linear combinations of these adjusted operators and U0. Reparameterize by C0: their evaluations lie in hyperplanes S(C0^(-1)t) avoiding t, so none has a nonzero K-eigenvalue.

**Step 4: k=2 field conclusion.** Fix D0!=0 in U0. For any operator P from Step 3 (including U0) we have P(t) in K D0(t) for all t!=0. The K-linear operator D0^(-1)P preserves every K-line, so is scalar (apply to two independent vectors and their sum). Thus U0=K D0 by F-dimension d, and U is contained in K D0+K C0, all of whose nonzero members are invertible. Reparameterize by C0: the containing K-plane is span_K(I,R), R=D0 C0^(-1). It has no singular nonzero member, so R has no K-eigenvalue and its degree-two characteristic polynomial is irreducible. K[R] is the field GF(q^(2d)), and all normalized C_i are scalar multiplications on its one-dimensional module.

For fixed s0!=0, map each ground vector u to (E_u(s0,0),h_u) over that field, where h_u is its shortened scalar coefficient. This map is F-linear, injective, and two independent u,v not both in X cannot have field-proportional images: if both shortened coefficients are nonzero, proportionality produces a common t solving E_u(s0,t)=E_v(s0,t)=0, impossible by joint bijectivity and s0!=0. If exactly one coefficient is zero its first entry is nonzero. The exceptional two-space maps into a single field line. Thus this realizes the literal AU rank function. QED.

## Theorem B. Local lift code and field 2-club obstruction, without global common K-linearity

Let W be a proper simple invariant right subspace of degree d>=3 of ANY square rank-two AU head satisfying the A31 simple-carrier transport. Let P_W and I_W be the parameter d-space and common image (dimension d−2) from the pinned A15 simple-carrier descent theorem. Set m=n−d; identify W=K=GF(q^d), and identify P_W with K so that
    D(p_lambda)|W = F0 composed with multiplication by lambda,
where F0:K→I_W is a fixed surjective F-linear map and H0=ker F0 has dimension two. The quotient pairing (P/P_W) x W→Y/I_W is nonsingular; in particular m>=d.

Let Z=W^perp in the top parameter space, dim_F Z=m. For s in Z, the two head rows vanish on W because W is T-invariant. Form the F-linear rectangular code
    Q_W = { Q_(s,tbar) : s in Z, tbar in P/P_W },
    Q_(s,tbar) = (B(s)+D(t))|W mod I_W : W→Y/I_W.
Here B(s) denotes all bottom-row lift evaluations and the expression is well-defined modulo P_W. Then:

1. Q_W has dimension 2m and minimum rank at least two; its m-dimensional s=0 subcode has all nonzero maps of rank d.
2. More precisely, for s!=0, if r=dim_F ker Q_(s,tbar), then r<=d−2; whenever r>=1 there exists a field 2-club of rank r+2 in PG(1,K), with exceptional two-space H0 on the first coordinate line. Thus any exclusion of such field clubs bounds the kernel ranks of Q_W. In particular if full-rank d field 2-clubs are impossible over K, its minimum rank is at least three. This uses the precise given H0, and does not assume the field exclusion universally.
3. For d=3, Q_W is an MRD code of m-by-3 matrices, dimension 2m and minimum rank exactly two. In particular evaluation on any two F-independent vectors of W is a linear isomorphism from Z x (P/P_W) onto (Y/I_W)^2. This applies to every simple cubic carrier in every higher-multiplicity primary head, without requiring the whole parameter spread to be Desarguesian or the whole normalized pencil to be K-linear.

### Proof

For s=0 and tbar!=0, nonsingular quotient multiplication from simple-carrier descent implies Q_(0,tbar) is injective on W. Fix s!=0 and tbar, choose representative t. Set R=ker Q_(s,tbar), of dimension r. For each w in R, the bottom restriction (B(s)+D(t))w is in I_W. Choose any F-linear g:R→K lifting its negative through F0; such a lift exists because F0 is surjective. Thus for lambda in K and w in R, the full original codeword with parameters (s,t+p_lambda) kills w on the right iff
    lambda*w−g(w) belongs to H0.
The two head rows vanish identically on W. Every original codeword with s!=0 has right kernel of dimension at most one, so for each lambda this solution space within R has dimension at most one.

If r>=1, consider the F-linear subspace
    L = { (g(w)+h,w) : w in R, h in H0 } subset K^2.
Its dimension is r+2, and its intersection with the horizontal K-line is exactly H0 x 0 of weight two. Every other K-line has equation first coordinate=lambda times second, and its intersection is exactly the solution subspace just proved to have dimension <=1. Thus L is a field 2-club of rank r+2 with this specified exceptional plane.

Independently, each projective nonzero F-direction [w] in R imposes exactly q^2 affine choices of lambda, since w!=0 and the allowed h fill H0. Distinct directions yield disjoint subsets of K by the right-kernel condition. Hence
    q^2 (q^r−1)/(q−1) <= q^d.
For d>=3 this forces r<=d−2: at r=d−1 already q^2(q^(d−1)−1)−(q−1)q^d=q^d−q^2>0. Therefore Q_(s,tbar) has rank at least two for every s!=0. Together with the s=0 statement this shows zero kernel on the parameter pair, so the code dimension is 2m. The full-rank-club obstruction strengthens r<=d−3 if that club is impossible over the specific field. For d=3 the elementary rank-metric Singleton bound, obtained by deleting one input column (injective on a distance-two code), gives dimension at most 2m, hence MRD. Minrank cannot exceed two since a full-rank code on three columns has dimension at most m (evaluation at a fixed nonzero input injective). Evaluation on any two independent inputs is injective (zero would give rank <=1) and dimensions equal 2m. QED.

## Evidence and scope

[Lean arithmetic/logical core](../sims/AUCarrierRigidity15.lean), Lean 4.36.0-rc2: three audited declarations PASS, two axiom-free, packing bound uses only propext and Quot.sound. The rational-function, rank, Galois-descent, and finite geometry arguments are analytic, not end-to-end kernel formalized.

Theorem A needs q>k and common K-linearity; the latter does not follow here from semisimplicity. For k=2 its new all-degree field equivalence is a strict structural restriction on potential pure square AU, but it does not exclude arbitrary non-K-linear pencils. Theorem B requires only the pinned local transport theorem, not the global hypothesis of A. It provides concrete new MRD constraints at every cubic invariant carrier and a local field-club obstruction in higher degrees. Review of these proofs and the A31 dependency is requested; novelty externally unadjudicated. No new original-problem count.
