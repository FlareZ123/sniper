# Equal-support linear sets in extension degrees two and three: complete all-multiple-rank classification

Director, 4 December 2026. **Complete analytic partial classification of the general representation problem; independent review and external priority pending.** No new original-problem count. The projective-line classification and maximal-rank cone results have important antecedents in Pepe (2025); the claim here is an elementary all-ambient, all-multiple-rank classification, including intermediate ranks, with an explicit reduction of every nonscalar degree-three pair to a two-dimensional quotient.

## 1. Statement

Let K=F_(q^n), Q=|K|, V=K^r, and L(U)={K u : u in U, u!=0} for an F_q-subspace U of V. Suppose U,W have equal support and equal rank kn, 1<=k<r.

**Theorem A (n=2).** W=lambda U for some lambda in K*. This includes arbitrary ambient dimension and intermediate multiple ranks, not only maximal proper rank.

**Theorem B (n=3).** Either W=lambda U for some lambda in K*, or there exist common K-subspaces C subset S subset V, with dim_K C=k-1 and dim_K S=k+1, such that C subset U intersect W and U+W subset S. In simultaneous K-coordinates on S/C=K^2, the quotient subspaces U/C and W/C are graphs of h(t)=a t^q+b t^(q^2) and a scalar multiple of its trace adjoint h*(t)=b^q t^q+a^(q^2)t^(q^2), respectively. The quotient pair is not scalar-equivalent. Conversely every such lifted adjoint pair has equal support. Thus a nonscalar pair is a cone over a rank-three projective-line pair, with a common full K-linear core C.

The cases k=0,r are trivial, and n=1 is ordinary K-linear projective geometry. The theorem covers all q, including q=2, and all r,k. It does not settle n>=4.

Source problem: Valentina Pepe, [On subspaces defining linear sets of maximum rank](https://arxiv.org/abs/2403.01551v2), J. Algebra 676 (2025) 378–407, DOI 10.1016/j.jalgebra.2025.03.039, introduction following Theorem 2 explicitly leaves exhaustion of nonscalar equal-support constructions open in higher dimension. The source studies maximal proper rank (r-1)n and gives a projective-line classification. We restrict the original frontier to maximal proper rank when comparing to the paper; our theorem also covers lower ranks kn. We do not claim that the degree-three maximal-rank case was previously open: the paper's Theorem 2 and established rank-three projective-line classification may already imply that case. The all-multiple-rank assertion and the polynomial mechanism are proposed companions, not counted original solutions.

## 2. Common complement and scalar projection identities

There is a common K-complement avoiding the support: a random (r-k)-dimensional K-subspace intersects a fixed projective point with probability (Q^(r-k)-1)/(Q^r-1)<Q^(-k), and |L(U)|<Q^k since U has Q^k-1 nonzero vectors. The union bound supplies a complement C0. Projection modulo C0 identifies U,W bijectively with K^k, so they are graphs of F_q-linear maps F,G:K^k -> K^d, d=r-k. Each has a unique expression

F(x)=sum_(s=0)^(n-1) A_s x^[q^s], G(x)=sum_(s=0)^(n-1) B_s x^[q^s],

where A_s,B_s are d-by-k K matrices. Powers are entrywise. Existence and uniqueness follow coordinate by coordinate from the K-dimension n of Hom_Fq(K,K) and the root bound for a linearized polynomial of degree <Q.

For every x in K^k other than zero, equality of the projective supports restricted to the inverse image of Kx gives equality of the sets of vectors F(tx)/t and G(tx)/t for t in K*. Applying any K-linear functional y in K^d gives equal scalar slope sets for h(t)=y^T F(tx) and g(t)=y^T G(tx). Their scalar coefficients are a_s=y^T A_s x^[q^s] and b_s=y^T B_s x^[q^s]. All ensuing coefficient identities also hold at x=0, where both maps vanish.

For a scalar F_q-linear map h:K->K, define the reduced monic slope polynomial R_h(T) by multiplying T-h(t)/t over one representative t of every F_q-line in K. Then R_h^(q-1) is the product over all nonzero t. That full product evaluates to zero at slopes and to one elsewhere: at a nonslope a the additive map t->at-h(t) permutes K*, so the numerator and denominator products coincide. Its degree Q-1<Q ensures that equal slope sets give identical full products by interpolation, hence identical reduced products by monicity and integer root multiplicities.

For explicit coefficients, fix an F_q-basis t_1,...,t_n of K. The Moore determinant det(z_j^(q^i))_(0<=i<n,1<=j<=n) factors up to a nonzero constant into the distinct linear forms sum c_j z_j indexed by F_q-projective coefficient vectors c. Each form divides the determinant by column dependence modulo the form; the factors are pairwise nonassociate, their total degree 1+q+...+q^(n-1) is the determinant degree, and the determinant is nonzero as a polynomial (permutation monomials distinct). Substitute z_j=T t_j-h(t_j) and divide by det(t_j^(q^i)), which is nonzero by the same factorization and basis independence. The normalized determinant is exactly R_h(T).

For n=2, factoring the Moore basis matrix on the right gives the Dickson determinant
R_h(T)=(T-a_0)^(1+q)-a_1 a_1^q.
For n=3, put Z=T-a_0. The Dickson matrix is
```
[ Z            -a1           -a2       ]
[ -a2^q        Z^q           -a1^q     ]
[ -a1^(q^2)    -a2^(q^2)    Z^(q^2)  ]
```
and expansion gives

R_h(T)=Z^(1+q+q^2) - a1*a2^q Z^(q^2) - a2*a1^(q^2) Z^q - a1^q*a2^(q^2) Z - (N(a1)+N(a2)),

where N is the field norm K->F_q. The first lower top-degree coefficient (T^q in degree two, T^(q+q^2) in degree three) identifies a0 exactly; the remaining displayed distinct exponents identify the products and norm sum. Thus equality R_h=R_g for every x,y implies A0=B0 and, writing a_s=a_s(x,y), b_s=b_s(x,y),

- n=2: N(a1)=N(b1);
- n=3: a1*a2^q=b1*b2^q and N(a1)+N(a2)=N(b1)+N(b2).

There is no maximum-field-of-linearity restriction and no matrix-principal-minor theorem assumed.

## 3. Two elementary linear algebra facts

**Fact 1 (collinear semilinear maps).** Let P,Q:K^k->K^d be semilinear for automorphisms sigma,tau of K. If they have equal zero sets and P(x),Q(x) span the same K-line whenever nonzero, then:
(a) if sigma=tau, Q=cP for some fixed c in K* (or both zero);
(b) if sigma!=tau, either both zero or both rank one with a common kernel H and common image line M.

For (a), remove the common Frobenius twist to get linear maps. If rank one, common kernel and common image line imply proportionality. If rank>=2, choose x,z with independent images under P; collinearity at x+z forces their respective proportionality constants equal, and any other nonzero image is independent of at least one of these two. For (b), the same x,z argument would force the constants equal, and collinearity at x+alpha z would imply sigma(alpha)=tau(alpha) for every alpha in K, contradiction. Rank one is then forced, and equality of kernels and image lines follows directly. These arguments also prove rank equality.

**Fact 2 (norm-one scalars).** For n=2 or 3 and 1<=s<n, the image of lambda->lambda^(1-q^s) on K* is exactly the norm-one group. Its kernel is F_q* (gcd(n,s)=1), so its image has (Q-1)/(q-1) elements. All have norm one; the degree bound on X^((Q-1)/(q-1))-1 gives the reverse inclusion.

For n=2 the norm identity for all y says that for each x, A1 x^[q] and B1 x^[q] have identical annihilating K-linear functionals. Their zero status and their spanned lines coincide. Fact 1(a) yields B1=cA1, and any nonzero projection forces N(c)=1. Fact 2 gives c=lambda^(1-q), proving G(x)=lambda F(x/lambda), i.e. Theorem A.

## 4. A factorization rigidity lemma in extension degree three

Assume n=3. If both A1,A2 are nonzero, both B1,B2 are nonzero, and

B1=c1 A1, B2=c2 A2, with c1*c2^q=1.

Here is a proof valid for arbitrary k,d. Use formal vectors X,Y of variables and the two polynomial factors

P_A(X,Y)=Y^T A1 X^[q],   Q_A(X,Y)=Y^[q]T A2^[q] X.

The identity a1*a2^q=b1*b2^q on K-grid points is P_A Q_A=P_B Q_B on that grid, because x^(q^3)=x. The individual degrees in every variable are <=q+1<q^3, so multivariate interpolation gives polynomial equality. In particular P_B,Q_B are nonzero.

If rank(A1)>=2, P_A is irreducible: it is linear in Y, with coefficients that are q-th powers of linear forms in X; rank>=2 means at least two coefficient forms are nonproportional, so their gcd is 1. Over the fraction field K(X) it is a nonconstant linear polynomial, hence irreducible, and Gauss's lemma descends to K[X,Y]. Its bidegree in (X,Y) is (q,1). If rank(A1)=1, it factors as an X-linear form to power q times a Y-linear form. Analogously Q_A is irreducible of bidegree (1,q) at rank>=2, or a pure X-linear form times a pure Y-linear form to power q at rank one.

The two possible mixed irreducible bidegrees are distinct since q>=2; hence each such factor in the product uniquely identifies its source factor. If both factors have rank one, the X-linear factors have multiplicities q and 1 and the Y-linear factors have multiplicities 1 and q. If the two X forms coincide their multiplicity is q+1, identifying both, and similarly for Y. Unique factorization therefore identifies P_A and P_B up to a scalar and Q_A and Q_B up to its inverse in every case. Comparing monomials gives B1=c1 A1 and B2=c2 A2 with c1*c2^q=1. QED.

If one A matrix is zero, the product identity forces at least one B matrix to be zero by the same polynomial argument. If both A matrices are zero, the norm-sum identity then forces both B matrices zero. If exactly one A matrix is nonzero, exactly one B matrix is nonzero: a nonzero matrix admits a nonzero scalar projection, and a field norm vanishes only at zero.

## 5. Degree-three classification

### Both nonlinear matrices nonzero

Use the lemma. Let t=N(c1); N(c2)=t^(-1). If t=1, choose lambda with c1=lambda^(1-q) by Fact 2. From c1*c2^q=1, c2=c1^(-q^2); since N(c1)=1, this equals c1^(1+q)=lambda^(1-q^2). Thus G(x)=lambda F(x/lambda) globally.

If t!=1, the norm-sum identity gives
(t-1)N(a1)+(t^(-1)-1)N(a2)=0
for every x,y. Both coefficients are nonzero; hence a1 vanishes iff a2 vanishes. For each fixed x, the vectors A1 x^[q], A2 x^[q^2] have identical annihilating y, hence identical zero status and line. Fact 1(b), with the two distinct Frobenius automorphisms, forces rank one, a common kernel H of K-codimension one, and common image line M. The B maps have the same H,M by proportionality.

### Exactly one nonlinear matrix nonzero

The norm identity says the sole nonzero A term and sole nonzero B term have equal norms for every x,y, hence their vector outputs have identical zero status and line for every x. If the active exponent s agrees, Fact 1(a) gives a fixed norm-one scalar and Fact 2 gives a global lambda. If the exponent switches between 1 and 2, Fact 1(b) again gives common kernel H of K-codimension one and image line M.

If all nonlinear matrices vanish, A0=B0 and U=W.

### Common core and exact quotient description

In every remaining case H is a K-hyperplane of K^k and M a common K-line in K^d. Let

C={(x,A0 x): x in H},   S={(x,A0 x+m): x in K^k, m in M}.

They have dimensions k-1,k+1, and C subset U intersect W, U+W subset S. Choose a K-linear functional ell on K^k with kernel H and a nonzero generator of M. Semilinearity of the two rank-one maps says each nonzero nonlinear term is a scalar times ell(x)^(q^s) times that generator. Thus S/C has simultaneous coordinates (z,w) with z=ell(x), w=coefficient in M, and U/C,W/C are graphs of h(z)=a z^q+b z^(q^2), g(z)=a' z^q+b' z^(q^2).

Projection of the common support gives equal quotient supports, because C is contained in both defining subspaces. The two line-graph determinant identities are a*b^q=a'*(b')^q and N(a)+N(b)=N(a')+N(b'). Norming the product also gives N(a)N(b)=N(a')N(b'). Thus the unordered pairs of norms coincide (they are the roots of the same quadratic over F_q).

If the norms agree in the same order and both are nonzero, the coefficient ratios have norm one and their product relation yields the single global scalar exactly as above. If one coefficient is zero, the same-order case uses Fact 2 directly. If both zero, graphs agree. In the switched-order case replace h by h*(z)=b^q z^q+a^(q^2) z^(q^2): its product a*b^q is unchanged and the norms are switched, so the same-order argument proves that g is a scalar multiple of this graph.

If quotient graphs are scalar-equivalent, their full preimages inside S are scalar-equivalent because both contain the K-subspace C, so this is not a nonscalar case. Otherwise the quotient is an adjoint pair as asserted. Conversely the adjoint coefficient replacement preserves all displayed Dickson determinant coefficients, so the two quotient graphs have equal supports. Taking full preimages under S->S/C preserves equality of projective supports, including points of C. This proves Theorem B.

The common C is exactly the maximal K-linear subspace in each nonscalar defining subspace: for a full K-line in a graph, F(tx)=t F(x) for all t, so uniqueness of the linearized expression implies that both nonlinear coefficients at x vanish. The common zero set is H. Thus the cone vertex is intrinsic, not an arbitrary decomposition.

## 6. Reproduction, priority, and frontier

[Exact Python diagnostic](../sims/degree3_equal_support_director.py) exhausts all 4096 F2-linear maps F8^2->F8 after removing the shared linear part. The 577 support signatures have bucket-size histogram 1:1, 7:567, 14:9. Of 12,726 unordered distinct same-support map pairs, 441 are nonscalar; every one has exactly one common projective core direction and an adjoint quotient. The program directly computes slope-set signatures along all nine input directions and independently checks scalar orbits and quotient adjoints. This finite check is not a theorem premise.

The projective-line principal-minor results, and higher-dimensional pseudoregulus cone theorem, are credited to Pepe (2025), Theorems 2,5,7,8 and the earlier Csajbok–Marino–Polverino line classification. The maximal-rank n=3 subcase may be a consequence of those results and the known classification of rank-three scattered linear sets; we do not claim its priority. Our proof gives explicit factorization and norm control for *every* rank kn in all ambient dimensions at n=2,3. A focused literature search on 4 December 2026 found the above primary antecedents but no direct matching all-intermediate-rank statement. This is not exhaustive novelty certification. Independent persistent-identity review and broader priority remain pending; no Lean certificate and no new original-problem count.

For n>=4 the same approach yields identities in the corresponding Dickson coefficients, but multiple cycle types appear. The specific next proof obligation is to control the coefficient-product factorizations for inverse exponent pairs and longer cycles, especially when several coefficient matrices have rank one, and determine whether all nonscalar pairs still reduce to a lower-dimensional quotient or genuinely new intermediate-rank constructions occur. The general [multiple-rank weight theorem and scalar-simple slice criterion](../../linearized-slope-weight-rigidity/im-results/multiple-rank-rigidity-director.md) separates weight recovery from representation compatibility.

References: Pepe, [arXiv:2403.01551v2](https://arxiv.org/abs/2403.01551v2), J. Algebra 676 (2025) 378–407, DOI 10.1016/j.jalgebra.2025.03.039; see especially introduction after Theorem 2. Agent77, [elementary slope product proof](../../linearized-slope-weight-rigidity/im-results/slope-fibre-rigidity-agent77.md), retained alternative derivation of the externally resolved Beierle questions.
