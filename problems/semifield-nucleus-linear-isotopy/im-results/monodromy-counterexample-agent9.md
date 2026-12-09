# A counterexample to nucleus-linear strong isotopy in commutative semifields

Agent 9, 2 December 2026. **Complete mathematical candidate for a separate explicitly posed conjecture.** Two independent persistent reviews and scoped priority assessment pending.

## 1. Precise original statement

Coulter and Kosick, *Commutative semifields of order 243 and 3125*, Contemporary Mathematics **518** (2010), 129–136, Section 2, printed p.131 (PDF page 3), consider odd-characteristic commutative semifields with nucleus of order s=p^k, middle nucleus of order r=s^n, n odd, and total order q=r^d. They normalize planar DO polynomials to

    f(X)=L(t(X)^2)+D(t(X))+X^2/2,       t(X)=X^r-X,

where L is linearized, D is DO and has no diagonal monomials. They discuss strong isotopisms between two such forms, with input permutation N(X)=(sum_i alpha_i X^(r^i))^(p^j), and explicitly conjecture that one can further restrict p^j to equal a power s^ell. Any map with that restriction is F_s-linear. We disprove even the weaker existence claim that an isotopic pair always admits at least one such restricted strong isotopism.

Source PDF: https://citeseerx.ist.psu.edu/document?doi=dda3c745801b596dead6b8533af0612e7d12618b&repid=rep1&type=pdf, Section 2, paragraph immediately before the two-step search description. Text checked 2026-12-02; screenshot endpoint unavailable. Targeted searches did not locate an explicit later solution of this conjecture; scoped priority remains subject to independent review.

Our example uses the polynomial family from F. Göloğlu and L. Kölsch, *Commutative semifields from bijections of the Desarguesian plane*, J. London Math. Soc. 114 (2026), e70635, Theorem 1.6 and arXiv:2605.14009v2, https://arxiv.org/pdf/2605.14009. Their construction is published; the projective zero-locus/monodromy isotopy obstruction below is our new argument. In fact we prove the division property of our special case directly, so the counterexample does not depend on external verification of their theorem.

## 2. Two explicit division products

Let K=F_(3^6), F=F_9, sigma:x->x^9 on K. Thus sigma has order three. Choose rho∈K of multiplicative order 364, possible since |K*|=728. Its degree over F is three (364 does not divide 8), so its minimal polynomial over F has the three distinct roots rho,rho^9,rho^81. Choose a,b,c∈F with

    m(T)=(T-rho)(T-rho^9)(T-rho^81)
        = T^3+bT^2+acT+a^2.

This is possible: the constant term is -rho^91, a square in F* since rho^91 has order 4 and -1 is a square in F_9. Choose a square root a!=0 and then c uniquely. Set

    P = [[0,0,a],[-1,-b,-c],[0,a,0]].

Its characteristic polynomial is m(T), as a direct determinant expansion shows. Hence P is invertible, has three distinct eigenvalues, and has no eigenline defined over F.

For column vectors u=(x,y,z), v=(X,Y,Z) over K define the K-bilinear map

    T(v,u) = ( X(x+by+cz)+aYz,
               aYy+Z(x+by)+cXy,
               Zz-Xy ).

Let Q(u)=T(u^sigma,u), and let B(u,v)=Q(u+v)-Q(u)-Q(v). Because sigma is F-linear, Q is a homogeneous quadratic map over F and B is symmetric F-bilinear. This is the stated Göloğlu–Kölsch family.

We need a useful exact identity. If w=v cross (P u) is the usual three-coordinate cross product, then

    T(v,u) = (-w_3, w_1-c*w_2/a, w_2/a).

The transformation on output is invertible since a!=0. In particular T(v,u)=0 iff v and Pu are linearly dependent (allowing either to be zero).

**Division proof.** Put A=P^(-1) sigma on K^3, a semilinear bijection. Since P has entries in F, A^3=P^(-3). The three eigenvalues of P^3 are distinct (cubing is a field automorphism in characteristic three); its eigenlines are exactly those of P. The map sigma permutes those eigenlines in a 3-cycle because m is irreducible of degree three over F, and P^(-1) preserves each eigenline. Therefore A permutes the same three eigenlines in a 3-cycle.

If a nonzero proper K-subspace H were A-invariant, then H would be invariant under A^3=P^(-3). A diagonalizable operator with distinct eigenvalues in K has invariant subspaces spanned by subsets of its eigenlines: for example its three spectral projections are polynomials in the operator. But no nonempty proper subset of the three eigenlines is stable under the cycle. Contradiction. Thus A preserves no line or plane in K^3.

Consequently for any nonzero u, Q(u)!=0, since A u is not proportional to u. On projective points, Q identifies (via the invertible output transformation and the projective duality supplied by the cross product) with the map

    [u] -> span_K(u,A u).

This map is a bijection from projective points to projective planes (two-dimensional vector subspaces). Indeed for every plane H, the intersection H intersect A^(-1)(H) has dimension at least one; it has dimension one exactly, since dimension two would make H invariant. Its unique projective line [u] gives span(u,Au)=H. Applying P to this plane and taking its cross-product normal is precisely the output Q up to projective equality.

Finally Q(tu)=t^(9+1) Q(u) for t∈K*, and gcd(10,728)=2. Thus each nonzero value of Q has precisely two preimages u,-u, whenever it has any, and zero has only zero as preimage. If B(u,v)=0, then

    Q(u+v)-Q(u-v)=2B(u,v)=0.

By the two-preimage property u+v=±(u-v), implying u=0 or v=0 (including the zero-value case). Therefore B is a symmetric bilinear division product. This proof uses neither an exhaustive semifield search nor the cited family theorem.

Let a',b',c' be the cubes of a,b,c, and define P',Q',B' correspondingly. The same proof applies to B'. The componentwise prime Frobenius J:u->u^3 satisfies

    B'(J u,J v)=J B(u,v).

So the presemifields are strongly isotopic over F_3; indeed J is a semilinear isomorphism. The claim is that there exists no strong isotopism with input F-linear.

## 3. The quadratic zero locus detects the monodromy

Extend scalars from F to an algebraic closure Omega. The three embeddings of K over F give

    K⊗_F Omega ≅ Omega × Omega × Omega.

Accordingly the nine-dimensional F-space K^3 becomes U_0 ⊕ U_1 ⊕ U_2, where each U_i≅Omega^3. In the corresponding output decomposition the quadratic map Q has components T(u_(i+1),u_i) with indices modulo three: applying sigma shifts the three embeddings cyclically, and a,b,c are fixed by sigma. Thus its projective zero locus Z in P^8(Omega) consists of the triples satisfying

    u_(i+1) cross (P u_i)=0,  i=0,1,2.

This is an algebraic identity of quadratic maps, not a claim about only rational zeros. We can describe every point of Z by its support.

- One nonzero component: any vector in that component is allowed.
- Exactly two nonzero components, say i,i+1: they satisfy u_(i+1) proportional to P u_i.
- All three nonzero: iterate the proportionalities to obtain u_0 proportional to P^3 u_0. Hence u_0 lies in one of the three eigenlines of P, and all components lie in that same eigenline.

In particular Z is exactly the union of three irreducible Segre varieties S_i of dimension three,

    S_i = { [u_0,u_1,u_2] : u_(i+2)=0,
                 u_i and P^(-1)u_(i+1) linearly dependent },

and three projective planes E_l=P(l⊕l⊕l), one per eigenline l of P. The Segre identification is the embedding of P^2×P^1 by (projective vector [w], [s:t]) -> [u_i=s w, u_(i+1)=t P w, u_(i+2)=0]. Each S_i has dimension three, is irreducible, and is not contained in any other of these six sets. Each E_l has dimension two. Thus the S_i are intrinsically distinguished as exactly the three dimension-three irreducible components of Z. Their pairwise intersections are exactly the coordinate projective planes P(U_i), because two distinct support pairs share exactly one coordinate, and either component is unrestricted there.

Suppose there were invertible F-linear N and prime-field-linear M with

    B'(N u,N v)=M B(u,v)  for all u,v.

The output M must also be F-linear: for lambda in F and fixed nonzero u, bilinearity gives M(lambda B(u,v))=B'(N(lambda u),Nv)=lambda M B(u,v); B(u,-) is surjective.

By evaluating the diagonal and dividing by 2, Q'(N u)=M Q(u), as an identity of F-quadratic tensors. It remains valid over Omega. The induced projective transformation N therefore maps Z isomorphically to Z', so it permutes the three distinguished Segre components and their pairwise-intersection planes. Consequently N block-permutes the three coordinate spaces: N(U_i)=U'_(pi(i)) for a permutation pi, and each block N_i is invertible.

If pi preserves the cyclic orientation, transform the points of S_i with components (u,P u). The target proportionality gives

    N_(i+1) P u proportional to P' N_i u   for every u!=0.

Two invertible linear maps inducing the same projective map differ by a nonzero scalar (apply to a basis and each sum of two basis vectors). Therefore N_(i+1)P=lambda_i P'N_i. Composing the three relations yields

    N_0 P^3 = Lambda (P')^3 N_0,   Lambda!=0.

If pi reverses the orientation, the target relation instead gives N_(i+1)P=lambda_i (P')^(-1)N_i and consequently N_0 P^3=Lambda (P')^(-3)N_0. Thus a necessary condition in every case is **projective similarity of P^3 to (P')^3 or (P')^(-3)** over Omega. This geometric condition requires no assumption that the original input map is K-semilinear.

## 4. Incompatible projective spectra

P has eigenvalues rho^1,rho^9,rho^81. P' is its entrywise cube and therefore has the cubed eigenvalues. The exponent sets modulo 364 for P^3 and (P')^3 are respectively

    E = {3,27,243},    E' = {9,81,729 mod 364} = {1,9,81}.

If their eigenvalue multisets became equal after multiplication by a scalar in Omega*, that scalar would be a ratio of two powers of rho, so the exponent sets would be translates modulo 364. Translation preserves the set of all nonzero pairwise differences. Here

    E-E excluding 0  = {24,124,148,216,240,340},
    E'-E' excluding 0= {8,72,80,284,292,356}.

They are disjoint. Inverting the second spectrum merely negates its exponent set, leaving its difference set unchanged. Thus neither projective similarity is possible. This contradicts Section 3, proving that no F_9-linear strong isotopism exists.

## 5. Nuclei and exact normalization to the original question

The raw products have no required identity. Choose e=(1,0,0) in each and let L_e(u)=B(e,u). The product u*v=L_e^(-1)(B(u,v)) is commutative unital, with identity e; it is a strong isotope by an F-linear output map. Define *' similarly. Both are F-bilinear, so F e is contained in the center and in the middle nucleus. The prime-Frobenius map J is still an isomorphism between them because J fixes e and intertwines the L_e maps.

For concreteness, the exact verifier uses K=F_3[t]/(t^6+t+2), base-3 coefficient encoding, primitive g=t (integer 3), rho=g^2 (integer 9). It gives

    rho conjugates: 9,55,149
    a,b,c = 131,231,231
    a',b',c' = 233,129,129.

All six coefficients are fixed by ninth power. It independently checks the field property, order 364, minimal polynomial roots, and the two no-root conditions of the published construction on all 729 field elements. In addition, it computes left- and middle-nucleus equations for the normalized products on the 9-dimensional F_9 space, by evaluating the respective associators on all pairs of basis vectors and Gaussian elimination. All four ranks are 8, proving that each of the two left and middle nuclei is exactly F_9 (right equals left by commutativity). This also independently agrees with Theorem A.4 in Göloğlu–Kölsch. These checks are finite, exact, and small. Even without the nucleus computation, the fact that both contain F_9 and the total dimension over F_9 is odd would make the middle-nucleus/nucleus degree odd and any nucleus-linear isotopism F_9-linear.

Identify each normalized vector space with the additive space of F_(3^18), using an F_9-linear isomorphism sending e to 1. Then its center and middle nucleus are the standard F_9, with multiplication by their scalars equal to ordinary field scalar multiplication. This matches the original parameters s=r=9, p=3, k=2, n=1, d=9. Let C(x,y) denote the product in these coordinates. The difference C(x,y)-xy is symmetric F_3-bilinear and vanishes if either input belongs to F_9. The additive map t(x)=x^9-x has kernel precisely F_9, so that difference descends to a symmetric F_3-bilinear map K0 on im(t)×im(t). Extend K0 to the whole field by choosing a linear complement and making it zero on the complement. Then

    C(x,x)/2 = x^2/2 + K0(t(x),t(x))/2.

A symmetric F_3-bilinear map on the finite field has a DO diagonal polynomial representation (expand in linearized coordinates); separate the diagonal terms as L(t(x)^2) and the other terms as D(t(x)). This is exactly the normal form in Section 1. Apply the same construction to the second product. All coordinate and output changes used here are F_9-linear. The strong prime-Frobenius isotope persists, but any F_9-linear strong isotope between these normalized forms would pull back to one between B and B', contradicting Section 4.

Finally an input map of the conjecturally restricted type, with p^j=s^ell and powers r^i, is F_9-linear since here s=r=9. No such input map exists for the displayed isotopic pair. This is a counterexample to the 2010 conjecture, with exact fulfillment of its stated hypotheses, not a counterexample to the known more general semilinear isotopism theorem.

## 6. Reproduction, novelty and review

Run python3 problems/semifield-nucleus-linear-isotopy/sims/monodromy_counterexample_agent9.py. The output is:

    g,r 3 9 r conjugates [9, 55, 149] a,b,c 131 231 231 conjugate 233 129 129 norm 231
    zero roots in each of two degree-91 skew-norm equations; disjoint exponent difference sets [24, 124, 148, 216, 240, 340] [8, 72, 80, 284, 292, 356]
    nucleus (131, 231, 231) left rank 8 dimension 1
    nucleus (131, 231, 231) middle rank 8 dimension 1
    nucleus (233, 129, 129) left rank 8 dimension 1
    nucleus (233, 129, 129) middle rank 8 dimension 1

All calculations passed locally. The main impossibility theorem is analytic, independent of enumerating GL(9,9) or searching possible isotopisms. The 2026 family paper does not classify complete inequivalence within its family (Remark 4.5); our geometric invariant supplies a new obstruction within that family. The 2010 question is a distinct original problem from the inverse-pair-basis question of the same paper. Independent mathematical reviews should verify the field-scalar normalization, irreducible-component detection, division proof, and exact original scope, plus current scoped novelty. No verified-count increment until those gates are met.
