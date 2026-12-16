# All-rank Moore-plane Poisson law and logarithmic field-width improvement

Agent 89, 2026-12-07. Author-level analytic theorem and proof; no additional original-solution count. Extends the binary inverse-pair method of [A31](inverse-pair-width-agent31.md) (blob `54bcb5dd866e0c4acd9551ed860d444b047c2156`) to every prime power and every fixed rank, using a new multiblock Moore-determinant pole rigidity theorem. The binary small-dimension endpoints of A31 remain stronger. Concurrent [A91 all-q rank-two result](all-q-poisson-agent91.md) (blob `5af24ce5bcebfd56ebb6b71d087715062a9fec97`) independently establishes the r=2 arbitrary-q Poisson law by localization-unit rigidity and a stronger rank-two explicit bound. The new contribution here is the extension to r>=3 and a different all-rank pole proof; A91 is credited, and its r=2 theorem is not claimed as new. Underlying AU question: Alfarano–Degen, arXiv:2605.15780v1, §7(c).

## 1. Theorems

Fix a prime power q and integer r>=2. Let K=F_(q^m), r<=d<=m, n=d+1, s=rd-m>=0. Let U be a uniformly chosen d-dimensional F_q-subspace of K. Write M(x)=(x,x^q,...,x^(q^(r-1))) in K^r and v=(0,...,0,1). Consider W(U)={M(x)-a v:x in U,a in F_q}. This is an (d+1)-dimensional F_q-space: the first coordinate proves injectivity in x and v!=0. Let X count the K-hyperplanes meeting W in F_q-dimension r. Put

    h = q^(r-1)|GL_(r-1)(q)| = product_(i=1)^(r-1)(q^r-q^i),
    lambda = q^s/h.

**Poisson theorem.** For fixed q,r,s, as m tends to infinity along rd=m+s with d integral, X converges in law to Poisson(lambda).

**Effective existence theorem.** If L is even, L>=4, L>=8 lambda and m>=8 r^3 L^2, then Pr[X=1]>=(lambda/2)exp(-lambda)>0. Thus rank-r AU on F_q^n and its dual of rank n-r are field representable at width m. In particular put b=r(n-r)-m>=0. The simpler fully explicit sufficient condition

    r<=n-1<=m, m=r(n-r)-b >= 10000 r^3 q^(2b)                (A)

implies field representability. For each fixed q,r, all sufficiently large n have field representations at every integer width

    m >= r(n-r) - (1/2)log_q n + C(q,r)

for a constant C(q,r). This improves the previous general sufficient width r(n-r)+1 (q>=3) or +2 (q=2) by an unbounded additive logarithmic amount, and for r=2 extends A31's growing-gap theorem beyond binary. It does NOT assert the exact minimum width, unrestricted purity nonexistence, or a new counted original solution.

## 2. Moore geometry and exact rational parametrization

Write D_j(z_1,...,z_j)=det(z_b^(q^a)) for rows a=0,...,j-1 and columns b=1,...,j. Over any field containing F_q this determinant is nonzero iff the z_b are F_q-independent. Dependence gives zero; conversely a nonzero row relation yields a nonzero q-polynomial of degree <=q^(j-1) vanishing on the span, impossible for an independent j-tuple with q^j elements. For a finite-dimensional F_q-space E in such a field define L_E(T)=product_(u in E)(T-u). It is a monic F_q-linearized polynomial of degree q^dim(E): start with L_0(T)=T and for z outside E use L_(E+F_q z)(T)=L_E(T)^q-L_E(z)^(q-1)L_E(T), by multiplying over the q cosets. If x_1,...,x_(r-1) is a basis of E, the Moore determinant ratio D_r(x_1,...,x_(r-1),T)/D_(r-1)(x_1,...,x_(r-1)) equals L_E(T), since it is monic of degree q^(r-1) with roots E.

The graph V={M(x):x in U} has codimension one in W. By Moore independence, any K-hyperplane meets V in at most r-1 F_q-dimensions, hence W in at most r. A hyperplane meeting W in dimension r has intersection M(E) with V for an (r-1)-space E in U; its K-span is the hyperplane. An outside vector is uniquely normalized modulo M(E) as M(y)-v. Membership is equivalent to

    L_E(y)=1, equivalently D_r(x_1,...,x_(r-1),y)=D_(r-1)(x_1,...,x_(r-1)).       (1)

Thus y is outside E, and the set of solutions for y with E fixed is one affine coset of E (if nonempty). Call P=E+F_q y a candidate r-plane of K if it admits (1). For fixed P, E is unique: the F_q-linear map from exterior power Lambda^(r-1) P to K induced by D_(r-1) is injective, since every nonzero (r-1)-vector in an r-space is decomposable (choose a basis of its associated hyperplane) and the Moore determinant is nonzero on any independent (r-1)-tuple. For any basis of P the value of D_r is fixed up to F_q^*. Thus (1) determines the one projective exterior vector of E by injectivity. There are exactly h oriented bases (x_1,...,x_(r-1),y) satisfying (1) for a candidate plane: any basis of its unique E and the q^(r-1) choices of y in the affine coset. Distinct candidate planes give distinct hyperplanes meeting W in dimension r when contained in U, because the hyperplane determines E, and (1) then determines the affine coset. Conversely every such hyperplane gives a candidate plane in U. Thus X counts candidate r-planes contained in U exactly.

Each ordered tuple satisfying (1) is rationally parametrized by r-1 variables t_i in K with {1,t_1,...,t_(r-1)} independent. Set a=q^(r-1),

    D(t) = L_span(t_i)(1) = product_(c in F_q^(r-1), c!=0)(1-sum_j c_j t_j),
    A_j(t)=t_j^a/D(t), B(t)=1/D(t).                         (2)

Then x_j=A_j(t), y=B(t) satisfy (1). Indeed for z_j=x_j/y=t_j^a, L_span(z)(1)=D(t)^a by Frobenius, and L_E(y)=y^a L_span(z)(1)=1. Conversely y!=0 for a solution, and the unique a-th roots of x_j/y give the parameters t_j (finite-field Frobenius is bijective); (1) forces y=1/D(t). The number of oriented candidates in K is therefore

    T = product_(i=1)^(r-1)(Q-q^i), Q=q^m.                  (3)

For X=1, the rank-r matrix with columns an F_q-basis of W represents the desired AU. Indeed every rank-deficient r-space is contained in the intersection of W with a K-hyperplane, necessarily dimension exactly r, so there is exactly one such r-space and its rank is r-1 (its intersection with V has r-1 independent Moore vectors). Any smaller dependent j-space would extend to multiple dependent r-spaces because n>r, contradicting uniqueness. Any larger space contains a nonexceptional r-space and has full rank. The exceptional plane can be prescribed by an F_q-isomorphism of ground spaces. Duality of field representations gives the dual rank at the same width.

## 3. Multiblock Moore pole rigidity

Work over F_q in the rational function field in e independent blocks t_(i,1),...,t_(i,r-1), i=1,...,e. For each block let A_(i,j),B_i be (2), and denote its ordered r-tuple by Z_i. Let R=(R_1,...,R_r) be an F_q-independent tuple in the F_q-span of these rational functions, so R=sum_i C_i Z_i with constant r-by-r matrices C_i over F_q (tuples regarded as columns).

**Rigidity lemma.** If D_r(R_1,...,R_r)=D_(r-1)(R_1,...,R_(r-1)), then the span of R is the span of a single Z_i. In particular an independent new candidate plane cannot be obtained identically from the span of earlier distinct generic blocks.

Proof. First describe simple pole valuations for a single block. At the affine hyperplane c.t=1, c in F_q^(r-1) nonzero, take local parameter 1-c.t. The denominator D(t) has a simple zero there, because all factors are distinct and not proportional. The residues (coefficients of the reciprocal local parameter) of the r coordinates of Z_i are proportional to (t_1^a,...,t_(r-1)^a,1) restricted to that hyperplane, by a common nonzero residue-field factor. Their F_q-linear relation space is exactly the one-dimensional space generated by (c,-1): a relation is an a-th power of an affine-linear form and vanishes on the hyperplane iff proportional to its defining form. Moreover the combination (c,-1).Z_i=(c.t-1)^a/D(t) vanishes to order a-1>=1 (sign of local parameter is irrelevant). At infinity in that block use t_1=1/z, t_j=u_j/z for j>=2, with u_j independent and z a local parameter. The leading denominator coefficient is a nonzero product of the linear forms c_1+sum_(j>=2)c_j u_j over c!=0. Hence each A coordinate has at most a simple pole, the residues are proportional to (1,u_2^a,...,u_(r-1)^a,0), and the unique F_q-relation is the last-coordinate vector e_r. The corresponding B vanishes to order a-1. These descriptions also apply to r=2,q=2 (one finite hyperplane and the infinity valuation).

The collection of relation vectors {(c,-1):c!=0} union {e_r} spans F_q^r, because adding e_r gives every (c,0). In particular any proper subspace of F_q^r omits at least one relation direction. A nonzero F_q-linear combination of one block's functions has a pole at some listed valuation (otherwise its coefficients are in every relation line, whose intersection is zero). The union of the e blocks is therefore F_q-linearly independent: a nonzero sum with a nonzero part on one block has a pole there and other blocks have no poles in that block's variables.

Use this elementary valuation observation about Moore determinants. Suppose after constant F_q-column operations an independent r-tuple has p coordinates with simple poles whose residues are F_q-independent, and r-p coordinates regular with F_q-independent values in the residue field. Then the Moore determinant D_r has exact pole order H(r,p)=sum_(j=r-p)^(r-1)q^j. Indeed expand by the p polar columns. The unique largest possible pole order arises from the p highest Frobenius rows, because each q^j is positive and strictly increasing. Its leading coefficient is the product, up to sign, of the Moore determinant of the p residues in those rows (a q^(r-p)-th power of their usual Moore determinant) and the Moore determinant of the r-p regular values in the remaining rows. Both are nonzero. For p=0 or p=r use the empty determinant 1. More generally if the residue rank of a j-tuple is at most p, constant F_q-column operations make all but at most p coordinates regular, so its Moore determinant has pole order at most H(j,min(j,p)). This last upper bound does not require independence of regular values. Column operations multiply the determinant by a nonzero constant in F_q and thus preserve its valuation.

Now fix a block i and let p=rank_Fq C_i. If 1<=p<=r-1, choose a listed valuation whose relation vector is not in the row space of C_i. Then the residue rank of R is exactly p. Choose invertible constant row operations on the tuple R so the first p coordinates have independent residues and the remaining r-p coordinates have zero contribution from block i (row combinations of C_i vanish). The latter are independent rational functions of the other blocks, by independence of R, and their regular values at this valuation remain independent (the residue field contains those independent block variables unchanged). Thus the left side of the identity has exact pole order H(r,p). The right side has at most H(r-1,min(r-1,p)), strictly smaller. Contradiction. Therefore every nonzero C_i is invertible.

Choose one invertible C_i. For any listed valuation, the transformed tuple C_i^(-1)R=Z_i+S, where S uses only other blocks, has residue rank r-1 and unique relation vector a_v (one of the listed). Apply constant operations putting the relation combination a_v.(Z_i+S) in the last coordinate. The block part of that regular coordinate vanishes at the valuation, by the explicit formulas above. If a_v.S is nonzero, its value is nonzero in the residue field and the preceding valuation observation gives pole order H(r,r-1)=q+...+q^(r-1) on the left. The right side has order at most H(r-1,r-1)=1+...+q^(r-2), strictly smaller. Hence a_v.S=0 for every listed relation vector. They span F_q^r, so S=0. Independence of all block functions forces every other C_j=0. Thus R=C_i Z_i has the same span as Z_i. This proves rigidity. Notice that (1) was only used as the rational determinant identity; no assumption about generic irreducible varieties or unproved monodromy is required.

## 4. Factorial moments: finite exact counting bounds

Let ell>=1 with r ell<=d. Let p_t be the probability U contains a fixed t-space. Direct Gaussian-binomial counting gives

    p_t = product_(j=0)^(t-1)(q^d-q^j)/(q^m-q^j),
    q^(-(m-d)t)(1-q^(t-d)) <= p_t <= q^(-(m-d)t)    for t<=d.

The bounds follow by extracting q-powers, bounding the normalized factors above by 1 and below by 1-q^(j-d), and applying product(1-u_j)>=1-sum u_j. The p_t decrease in t. Oriented ordered tuples of ell distinct candidate planes number T_ell=product_(j=0)^(ell-1)(T-hj), because each used plane removes h parameters. There are enough planes: T/h=product_(i=1)^(r-1)(Q-q^i)/(q^r-q^i)>=q^((m-r)(r-1))>=ell when m>=r ell. The exact factorial moment is h^(-ell) sum p_rank over these tuples.

For a fixed dimension-increment pattern j_1,...,j_ell in {0,...,r}, let t=sum j_i, a_+=number of positive increments, z=ell-a_+, b_+=number of positive increments <r, and Delta=r a_+-t. If b_+>=1, then Delta>=1. This pattern has at most

    Q^(t-a_+) q^[(r+t)Delta+(r-1)b_+ + rt z]              (4)

oriented tuples. For a full increment r, use the trivial T<=Q^(r-1) choices. For zero increment, all r ordered entries are in the previous span, at most q^(rt) choices. For 1<=j<r choose r-j independent F_q coefficient vectors of the new ordered tuple whose values lie in the previous span (they exist because the plane intersection has dimension r-j). This takes at most q^[r(r-j)] choices, and their values at most q^[t(r-j)]. Complete these coefficients to an invertible F_q-matrix, chosen deterministically. In the transformed tuple fix all but one of the j remaining coordinates arbitrarily (Q^(j-1) choices). If the resulting r-1 fixed coordinates are dependent, no independent completion exists. Otherwise the determinant equation (1), expressed in the new coordinates, is a nonzero polynomial of degree exactly q^(r-1) in the last variable: the left Moore determinant changes by a nonzero constant determinant, its leading coefficient is the nonzero Moore determinant of the other r-1 coordinates, and the right Moore determinant of length r-1 has degree at most q^(r-2) in that variable. Hence at most q^(r-1) last choices. Multiplying the stated factors gives (4).

The remaining deficient patterns have only full increments and zero increments. Write e>=1 for the number of full increments and z=ell-e>=1 for the number of zero increments. Express the ordered tuple of the first zero plane in the F_q-span of the r e coordinates of the full planes (it suffices to use earlier planes, allowing later ones only increases the count). There are at most q^(r^2 e) coefficient choices. A choice realized by a valid tuple gives an F_q-independent formal tuple of rational functions in e independent parameter blocks (independence at the actual evaluation implies formal independence). By section 3 the determinant equation cannot hold identically: then its plane would be one of the full planes, contradicting distinctness. Let a_r=sum_(j=0)^(r-1)q^j. Each block has denominator of total degree q^(r-1)-1 and numerators of degree <=q^(r-1). Over the product denominator (degree e(q^(r-1)-1)), each of the r formal entries has numerator degree <=e(q^(r-1)-1)+1<=e q^(r-1). Clearing the Moore determinant equation by that denominator to power a_r gives a nonzero polynomial in e(r-1) variables of total degree <=a_r e q^(r-1) (both sides, since the right side has fewer Frobenius rows). By the elementary polynomial zero bound over K, there are at most a_r e q^(r-1) Q^((r-1)e-1) full-plane parameter evaluations. The zero bound follows by induction in the number of variables by taking the highest nonzero coefficient in the last variable; it does not require the degree to be smaller than Q. With all full-plane coordinates fixed, each zero increment has at most q^(r^2 e) ordered entries, including the first one (overcounting is harmless). Thus the pattern has at most

    a_r e q^(r-1) q^[r^2 e(1+z)] Q^[(r-1)e-1].           (5)

Patterns with no full or partial positive increment are impossible. This exhausts deficient patterns, and the distinctness restriction was crucial only in (5).

Define the nonnegative relative error

    delta_ell = q^(r ell-d) + ell sum_(i=1)^(r-1)q^i/Q + h ell(ell-1)/(2 Q^(r-1))
      + sum_(patterns with b_+>=1) q^[(r+t)Delta+(r-1)b_+ + rt z - d Delta - s z]
      + sum_(e+z=ell, e,z>=1) binomial(ell,e) a_r e q^(r-1) q^[r^2 e(1+z)-m-sz].

Then the exact factorial moments satisfy

    |E[(X)_ell]-lambda^ell| <= lambda^ell delta_ell.      (6)

Assign each tuple the full-rank probability p_(r ell) first. Its normalized expectation T_ell p_(r ell)/h^ell is below lambda^ell by relative error at most the first three terms: T/Q^(r-1) is between 1-sum_i q^i/Q and 1, each previously used plane removes h/Q^(r-1) per factor, and use the product lower bound. Now add the deficient corrections, each between zero and p_t. Divide (4) times p_t/h^ell by lambda^ell and use d t-m a_+-s ell=-d Delta-s z. For (5) there is one fewer power of Q and Delta=0. Multiply by pattern counts as in the error. This proves both error signs in (6).

For fixed q,r,s and fixed ell, delta_ell tends to zero as m grows along rd=m+s. Thus factorial moments converge to lambda^ell. For any integer k>=0, the finite alternating sums C(X,k) sum_(j=0)^H (-1)^j C(X-k,j), defined as zero when X<k, give upper/lower bounds for 1_(X=k) for even/odd H by the truncated binomial identity. The expectations of their terms are E[(X)_(k+j)]/(k!j!). Taking m to infinity with H fixed, then H to infinity along both parities, proves Pr[X=k] -> lambda^k exp(-lambda)/k!. This proves the claimed Poisson convergence without a separate moment-determinacy assumption.

## 5. Explicit error and existence

For s>=0 and r ell<=d we have the convenient coarse uniform bound

    delta_ell <= q^[4 r^2 (ell+1)^2 - m/r].               (7)

Here d>=m/r. The three baseline terms are bounded respectively by q^(r ell-m/r), q^(ell+r-m), q^[r(r-1)+2ell-(r-1)m], using ell<=q^ell, sum_i q^i<q^r, and h<=q^(r(r-1)). For partial-increment patterns, t<=r ell, Delta<=r ell, b_+<=ell and z<=ell, so the positive exponent in (4) is at most 2r^2 ell^2+(r^2+r)ell. There are <=(r+1)^ell<=q^(r ell) patterns and Delta>=1, making this sum <=q^[2r^2 ell^2+(r^2+2r)ell-m/r]. For the full/zero patterns, a_r<=q^r, e<=q^ell, total binomial mass <=2^ell<=q^ell, and r^2 e(1+z)<=r^2 ell(1+ell); this sum is <=q^[r^2 ell^2+(r^2+2)ell+2r-m]. Each of these five bounds is <=q^[2r^2 ell^2+(r^2+2r)ell+2r^2-m/r]. Summing adds at most 3 to the exponent (5<=q^3); the result is below (7) for r>=2,ell>=1.

Take L even,L>=4,L>=8 lambda,m>=8 r^3 L^2. Then d>=m/r>=rL, and for 1<=ell<=L the exponent in (7) is <=4r^2(L+1)^2-8r^2 L^2<=-2L (since L+1<=5L/4). Consequently delta_ell<=2^(-2L). The truncated inclusion-exclusion inequality for exactly one candidate gives

    Pr(X=1) >= sum_(ell=1)^L (-1)^(ell-1) E[(X)_ell]/(ell-1)!
             >= lambda sum_(j=0)^(L-1) (-lambda)^j/j! - 2^(-2L)lambda exp(lambda).

The Taylor remainder bound and L! >= (L/e)^L show the polynomial differs from lambda exp(-lambda) by at most lambda(e/8)^L <lambda 2^(-L) (e in these two expressions is Euler's number). Because L>=4,lambda<=L/8, both 2^(-L)<=exp(-lambda)/4 and 2^(-2L)exp(lambda)<=exp(-lambda)/4 (e.g. log 2>1/2 and log 4<3/2 suffice). Hence Pr(X=1)>=lambda exp(-lambda)/2. This is the effective existence theorem.

For (A), s=r(r-1)+b, h=q^(r(r-1)) product_(j=1)^(r-1)(1-q^(-j)). The product is at least 9/32: for q=2 the first two factors multiply to 3/8 and the remaining product is >=1-sum_(j>=3)2^(-j)=3/4; shorter products or larger q only increase it. Thus lambda<4q^b. Taking L=2 max(2,ceil(4lambda)) gives L<=34q^b for b>=0. Then 8r^3 L^2<=9248 r^3 q^(2b)<10000 r^3 q^(2b). For fixed q,r choose b=floor((1/2)log_q(n))-C with C a sufficiently large integer depending on q,r. Then m=r(n-r)-b>=10000 r^3 q^(2b) for sufficiently large n (choose C so the right-hand coefficient of n is <r/2). Smaller nonnegative b automatically satisfy (A) too. The previous all-rank sufficient upper bound covers all higher widths m>r(n-r) for q>=3 and m>=r(n-r)+2 for q=2; to cover the one intervening binary width m=r(n-r)+1 use the effective theorem with s=r(r-1)-1>=0 and bounded lambda (the condition holds for large n). Therefore the entire stated interval of widths is covered, not just a sparse subsequence.

## 6. Evidence, scope and review

The [exact independent finite checker](../sims/check_moore_poisson89.py) verifies the orientation multiplicity, candidate-plane counts, first and second factorial moments and direct generator-rank comparisons in six cases over q=2,3,4, r=2,3,4. The [Lean core](../sims/AUMoorePoisson89.lean) kernel-checks seven algebraic and integer identities, with standard axioms only. These support the analytic proof, not a formalization of the probability or valuation theory.

This is an all-rank extension of the earlier binary result, with a new multivariable pole rigidity proof and an effective finite bound. It is not a classification of arbitrary additive matrix representations, and does not settle the fixed dimension-six width-seven large-q question. The estimates are deliberately coarse; explicit finite thresholds can be improved using the exact factorial-moment errors, and explicit small witnesses remain valuable. The source §7(c) is not recounted. Independent mathematical review should focus on the pole determinant leading coefficient, the residue relation at infinity, the orientation uniqueness in section 2, and the deficient-tuple bound (5). Bounded external literature searches on Moore graphs, scattered linear sets, AU representability and Poisson moments found no matching theorem; no comprehensive external novelty claim is made.
