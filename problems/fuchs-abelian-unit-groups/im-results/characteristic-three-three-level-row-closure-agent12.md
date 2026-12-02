# Characteristic three: three row-deficit levels closed, at arbitrary square dimension

Agent 12, 2026-12-02. Analytic candidate partial theorem, independent review and external priority pending. No new verified original-problem count.

## 1. Statement

Let A be a finite-dimensional commutative associative nilpotent algebra over a perfect field of characteristic three. Write d=dim A, R=F(A), F(x)=x³, r=dim R, s=dim R², and use the generic pairing H(x,y)=λ(xy). Put

    m0=rank H(F^(-1)(Ann A),R).

**Theorem.** Eggert's inequality d≥3r holds whenever m0≥2s−3. Also, irrespective of s, it holds whenever rank H(R,R)≤2.

The cases s≤3 have already been closed in [the full square-dimension-three manuscript](characteristic-three-full-rank-three-agent12.md). The present proof treats arbitrary s and improves the [previous uniform high-row-rank theorem](characteristic-three-all-row-rank-agent12.md), including the newly accessible degenerate-hyperplane case. In particular for s=4 every possible counterexample has m0≤4 and rank H(R,R)≥3.

## 2. Weighted cube-pairing rank lemma

Use the radical-independent flat form X,Y,β,G of the preceding manuscript:

    X=A/(A³)^perp,    Y=A²/rad(H|A²),
    G(β(x,y),β(z,w))=λ(xyzw).

Pass to an algebraic closure of the generic field for the following purely linear-algebraic calculations. The semilinear map C:X→X* is defined by C(x)(y)=H(x³,y); put S=ker C, h=rank C, and

    Δ=dim S−rank H(S,R)=dim(S∩C(X)^perp).

Here H(S,R) is the induced pairing on X, and perpendicular denotes the annihilator of the indicated subspace of X*. Let U be original multiplication by any e on X, with nilpotence index q, and U* its dual. Set

    u_j=rank U^j,    c_j=rank (U*)^j C,    d_j=u_j−c_j.

Two identities give the argument. First C(U^k x)=(U*)^(3k) C(x). Second, (U*)^j C factors through X/ker U^j: if U^j x=0, then

    C(x)(U^j y)=G(β(U^j x,x),β(x,y))=0.

Consequently d_j≥0. Since the rank of the restriction of C to im U^j is c_(3j), the intersection S∩im U^j has dimension u_j−c_(3j). Its annihilator under the pairing with C(X) has dimension at most Δ, so

    d_j ≤ c_(3j)+Δ.                                  (1)

On X/ker U^j, the image of im U^k has dimension u_(j+k), whereas its image under the induced semilinear map (U*)^j C has rank c_(j+3k). Thus

    u_(j+k)−c_(j+3k) ≤ d_j.                          (2)

Take j=ceil(q/3), k=ceil((q−j)/3). Both c_(3j) and c_(j+3k) vanish, hence u_(j+k)≤Δ. A longest Jordan block gives

    q−ceil(q/3)−ceil((q−ceil(q/3))/3) ≤ Δ.             (3)

The left side is nondecreasing in q (it is floor(2 floor(2q/3)/3)). In particular Δ=0 implies q≤2; Δ≤1 implies q≤4. For Δ≤1 and q≤3, (1)–(2) at j=k=1 give u_2≤Δ. For q=4, (1)–(2) at j=2,k=1 give u_3≤Δ, and then at j=k=1 give u_2≤c_3+Δ≤2Δ. Thus in every case

    Δ=0 ⇒ U²=0;    Δ≤1 ⇒ rank U²≤2Δ.                 (4)

The same proof applies to any semilinear cube map with these two identities and an input/output pairing, including Frobenius on an associative unital algebra with nondegenerate invariant metric and U multiplication by a nilpotent element.

## 3. Low generic rank of the multiplication pencil

If rank H(R,R)≤2, the generic rank equals the maximal rank of the scalar multiplication pencil of R (the generic functional restricts with independent coordinates to R²). By the [symmetric rank-two pencil lemma](characteristic-three-rank-three-cube-zero-agent12.md#2-a-symmetric-rank-two-pencil-lemma), either dim R/Ann_R(R)≤2, which implies s≤3, or R has a square-zero hyperplane W containing Ann_R(R).

In the latter case W is automatically an ideal. Write R=kv+W and vu=α(u)v+w(u) for u∈W. Associativity gives α(u)vu'=0 for every u,u'∈W, because W²=0. If some α(u)≠0, all vu'=0, contradicting that coefficient. Thus vW⊂W. Nilpotence of the one-dimensional quotient also gives v²∈W. If F(R)=0, the [strict isotropic bound](characteristic-three-isotropic-saturation-agent12.md) applies to W (it contains R∩Ann A). Otherwise a nonzero ninth power exists in A, and the [shared-kernel extension theorem](characteristic-three-proper-ideal-extension-agent21.md) applies to the codimension-one ideal F^(-1)(W): under a strict deficit it would force A K²=0, hence A⁹=0. This proves the claimed arbitrary-s low-rank result.

## 4. A normalized associative algebra with deficiency at most two

Let B be a finite-dimensional commutative associative unital algebra over an algebraically closed field of characteristic three, with a nondegenerate invariant metric G. Define S_B=ker F_B and Δ_B=dim S_B−rank G(S_B,F_B(B)). If Δ_B≤2 and t∈B is nilpotent, then

    dim t² F_B(B) ≤ Δ_B.                             (5)

Proof. Decompose B into local factors B_i=k1_i+J_i; these are orthogonal for G by invariance. Write S_i=ker F on J_i, k_i=dim S_i, r_i=dim F(J_i), and Δ_i=k_i−rank G(S_i,F(B_i)). Their deficiencies sum to Δ_B. A factor with J_i=0 contributes zero. Apply the coisotropic identity and square-zero orthogonal-kernel theorem to J_i, with a fresh generic functional unrelated to G. Write n_i for its generic radical dimension and ρ_i for the rank on S_i. Then

    k_i=r_i+n_i+ρ_i,    n_i≥dim Ann J_i≥1,
    n_i+ρ_i≤1+Δ_i≤3,

the last inequality because F(B_i)=k1_i+F(J_i). The generic rank ρ_i bounds the rank of the restriction of the original G to S_i: invariance and the unit represent G as multiplication paired against the scalar functional G(1_i,−).

If ρ_i=0, the coisotropic ideal equals S_i, so S_i²=0 as an actual identity. For x∈J_i of nilpotence index l, x^ceil(l/3) lies in S_i, giving l≤2ceil(l/3), hence l≤4. Thus F(J_i)⊂S_i, and G(S_i,F(J_i))=0. It follows that k_i≤1+Δ_i, r_i≤Δ_i, dim J_i≤1+2Δ_i. For Δ_i=0, J_i is one-dimensional square-zero. For Δ_i=1, dim J_i≤3, so t²F(J_i)⊂J_i⁵=0. For Δ_i=2, dim J_i≤5, so dim J_i⁵≤1. Including the possible unit contribution proves (5) on this factor.

If ρ_i=1, then 1≤n_i≤2 and Δ_i≥1. Every ambient nilpotent multiplication on the one-dimensional quotient S_i/P_i vanishes, where P_i is the generic orthogonal kernel. Thus J_i S_i⊂P_i after extension, and generic vanishing of the scalar functional on fixed ground products gives J_i S_i²=0. For x of index l this implies l≤2ceil(l/3)+1, hence l≤7. Therefore F(J_i)⊂S_i, the pairing against it has rank at most one, and k_i≤2+Δ_i, r_i≤Δ_i. If Δ_i=1 then dim J_i≤4, so the unit is the only possible contribution. If Δ_i=2 then dim J_i≤6, r_i≤2. If J_i has embedding dimension at least two, its first four nonzero power layers, when J_i⁵≠0, consume at least five dimensions, so dim J_i⁵≤1. If its embedding dimension is one, it is generated by a single x, and F(J_i) is spanned by x³ and possibly x⁶; t² kills x⁶. Again t²F(J_i) has dimension at most one.

If ρ_i=2, necessarily n_i=1 and Δ_i=2. On the two-dimensional quotient S_i/P_i all nilpotent multiplication operators commute, so their pairwise products vanish: a nonzero nilpotent on a two-dimensional space has rank one and its commuting nilpotents are multiples of it. Consequently J_i² S_i²=0 as an actual ground identity. For x of index l, l≤2ceil(l/3)+2 forces l≤10. Differentiate the polynomial identity x¹⁰=0 in any direction y, to get x⁹y=0 in characteristic three. Hence F²(J_i)⊂Ann J_i, of dimension at most one. The restriction of G to S_i has rank at most two, and F(J_i)∩S_i has codimension at most one in F(J_i). Including the unit gives rank G(S_i,F(B_i))≤4, so k_i≤6, r_i≤3, dim J_i≤9.

If F²(J_i)≠0, a vector with x⁹≠0 gives nine independent positive powers, forcing J_i to be the nine-dimensional monogenic algebra. Then S_i is spanned by x⁴,...,x⁹ and F(B_i) by 1,x³,x⁶,x⁹. The last two columns pair to zero with S_i, so its deficiency is at least 6−2=4, contradiction. Thus F²(J_i)=0, the pairing rank is at most three, and k_i≤5, r_i≤2, dim J_i≤7.

In this last range t²F(J_i) has rank at most one. For a monogenic J_i, use x³,x⁶ as above. For embedding dimension at least three, its first four layers consume at least six dimensions if J_i⁵≠0. For embedding dimension two, the only way dim J_i⁵≥2 is for layers one through four to have dimensions 2,1,1,1. In a graded algebra generated in degree one, a one-dimensional degree-two layer is spanned by the square of a degree-one element (polarize in odd characteristic); successive nonzero layers are then spanned by its successive powers. In the present case layer five has dimension one, J_i⁶ has dimension one, J_i⁷=0. The lift x of that element has x³,x⁶ independent, spanning F(J_i) since r_i≤2, and t² kills x⁶. This proves the claim in every case. The contributions of the unit and the radical are at most two, as required. Summing factors proves (5).

## 5. Deficit geometry

Suppose d<3r and m0≥2s−3. Write N=rad H, n=dim N, a=dim(R∩Ann A), n_R=dim(R∩N), h0=r−a, h=r−n_R. Let c=ρ−g and 0≤j≤c be the embedding corrections from the preceding flat-form manuscript. For a generic e put I=β(e,X), k0=dim I, δ=dim(I∩I^perp), l=dim Y−k0. The arbitrary-row lemma and generic-radical differentiation give

    k0−δ≥h0+m0,
    dim Y=d−n−2(r−s+c)+j ≤ h0+2s−1,
    l≥δ.

In particular δ≤1.

If δ=0, the regular-kernel perturbation lemma and zero common radical make β(e,−) injective. Hence dim S=k0−h and

    Δ≤k0−h−m0
     ≤ 2s−1−m0−l−(n−n_R)−2c+j
     ≤ 2−l.

If I=Y, normalize an associative unital algebra on X via the isomorphism β(e,−), with invariant metric. The original product has the form t times normalized product, and the normalized cube map represents H(x³,y). Thus H(R,R) has rank at most dim t² F_B(B)≤2 by (5), contradiction to §3. If I is proper, Δ≤1. Normalize the I component as a unital commutative product *, not necessarily associative. Its centroid contains U=U_e, and original multiplication is x·y=U(x*y), by the multiplier identity. Consequently original cubes are contained in im U², and rank H(R,R)≤rank U²≤2 by (4). This again contradicts §3. No complement classification is needed.

If δ=1, the inequalities force d=3r−1, n=a, c=j=0, m0=2s−3, k0=h0+m0+1, and dim Y=k0+1. In particular N=Ann A, h=h0, and I is a degenerate hyperplane with radical line J=I^perp. The regular kernel T=ker β(e,−) has dimension at most one: β(T,X)⊂J, and if β(t,x)=ℓ_t(x)j, flatness implies G(j,β(x,y)) is proportional to ℓ_t(x)ℓ_t(y). This nonzero scalar form is fixed at e, so all nonzero ℓ_t are proportional; zero common radical gives the bound.

If T=0, then Δ≤1. The [injective degenerate-hyperplane construction](characteristic-three-excess-five-agent12.md#6-degenerate-hyperplane-with-zero-regular-kernel) applies without its earlier dimension bound: V=M_e²Y is a cyclic module for a commutative unital operator algebra, hence itself an associative unital algebra with M_e acting by a nilpotent element. Under B=β(e,−), all original cubes map to its Frobenius image. If V=0 the pairing on R is zero. Otherwise dim V≤rank U_e²+1≤3 because I has codimension one and U_e corresponds to M_e|I. For q≤3, (1)–(2) give rank U_e²≤1, so dim V≤2. For q=4, if dim V=3 its Frobenius cannot be surjective: surjectivity would make V reduced, so multiplication by the nilpotent element would vanish, whereas M_e³|I≠0. Thus in all cases dim F(V)≤2, hence rank H(R,R)≤2. It remains to treat T of dimension one, for which Δ≤2.

## 6. The binary kernel at deficiency two, without any bound on the number of rows

Work at the rational generic point e over an algebraically closed coefficient field. Choose a primitive homogeneous polynomial kernel vector t(e) spanning T, by maximal minors and division by the gcd. The rank-one matrix β(t(e),−) factors as

    β(t(e),x)=j(e) ℓ(e,x),

with primitive homogeneous polynomial factors. Indeed the matrix has gcd one by the injectivity of the constant linear map t↦β(t,−). The polynomial factorization follows by extracting a primitive column and then its scalar column factors. Flatness forces

    G(j(e),β(x,y))=a ℓ(e,x)ℓ(e,y)

for a nonzero constant a: both the matrix of the form on the left and the products of coefficients on the right are primitive (j↦G(j,β(−,−)) is injective), so their rational proportionality factor is a unit. Also ℓ(e,e)=0.

Let V_ℓ be the vector space of polynomial coefficients in e of the linear form ℓ(e,−), with dimension b. Put T0=span of coefficient vectors of t(e), W=span of coefficient vectors of j(e). The constant injections above identify dim W with dim V_ℓ² and dim T0 with dim V_ℓ³ (spans of products). Moreover

    H(t(e),x³)=a ℓ(e,x)^3,

so rank H(T0,R)=b, since Frobenius on the coefficient field is an automorphism and the independent coefficient functions remain independent after cubing.

A finite-dimensional b-dimensional space of polynomials has product-cube span of dimension at least 3b−2: choose a basis with distinct leading monomials for a fixed multiplicative monomial order, and take products corresponding to a strictly increasing chain of 3b−2 sums of their exponent vectors (start with three copies of the least vector, increase one summand through the ordered list, then the second, then the third). The products have distinct leading monomials. Since T0⊂S and Δ≤2,

    2 ≥ Δ ≥ dim T0−rank H(T0,R) ≥ 2b−2.

The identity ℓ(e,e)=0 excludes b=1. Hence b=2, dim T0=4, Δ=2, and all pairing deficiency is concentrated in T0. Write ℓ(e,x)=a_1(e)p(x)+a_2(e)q(x) for independent linear p,q. The relation a_1(e)p(e)+a_2(e)q(e)=0 and coprimality give a_1=q(e)u(e), a_2=−p(e)u(e). Primitivity forces u constant, so after rescaling

    ℓ(e,x)=p(e)q(x)−q(e)p(x).

In particular W has dimension three. Set X0=ker p∩ker q. The following consequences use only flatness and multipliers, not a row-number hypothesis.

* T0⊂X0 by symmetry: β(t(e),t(e'))=j(e)ℓ(e,t(e'))=j(e')ℓ(e',t(e)) for independent generic points e,e'. The two j-vectors are independent since their coefficient span has dimension three. Thus both scalars vanish identically.
* β(T0,X) spans W, β(T0,X0)=0, W is totally isotropic (pair the displayed rank-one formula with T0 in the first argument), and β(X0,X)⊂W^perp.
* Every U_a kills T0, and every M_a kills W, because they preserve and kill the respective one-dimensional generic spaces T and J by nilpotence. The rank-one form formula then gives X²⊂X0.
* H(T0,F(X0))=0. More strongly, if u∈S and H(u,F(X0))=0, its pure cubic row is a linear combination of p³,q³, hence a row from T0. Subtract that T0 direction. The remainder is in S∩C(X)^perp, which is contained in T0 because Δ=2 and T0 already contributes deficiency two. Thus u∈T0.

Form X'=X/T0 and its ideal Q=X0/T0. The regular map B_e sends X0 onto W^perp: its kernel is T and the dimensions agree. It sends T0 onto W (the kernel on T0 has dimension one). Therefore it induces an isomorphism b:Q→Y0=W^perp/W, where Y0 has a nondegenerate induced metric.

For y∈X', x∈Q, the product β_0(y,x)=[β(y,x)] in Y0 is well-defined. Write L_y=b^(-1)β_0(y,−), acting on Q, and transfer the metric to G_Q. The operators L_y are self-adjoint by flatness with e, and all commute because for x,w∈Q,

    G_Q(L_y x,L_z w)=G_Q(L_z x,L_y w)

by full symmetry of the fourfold pairing; all relevant products belong to W^perp. On Q define x*z=L_x z. It is commutative and associative: the commuting operators and symmetry give L_(x*z)=L_x L_z. Its metric is invariant. Every L_y belongs to its centroid, since it commutes with L_x for all x∈Q.

The original cube pairing restricts to

    C0:Q→(X')*,    C0(x)(y)=G_Q(x*x,L_y x).

It is well-defined since T0⊂S and H(T0,F(X0))=0. Its kernel is S'=(S∩X0)/T0. The last bullet above says precisely that the pairing of S' with C0(Q) is injective.

If Q≠0, this forces the normalized associative algebra (Q,*) to be unital. Indeed x∈Ann(Q,*) satisfies x*x=0, so x∈ker C0=S'. For every z∈Q, C0(z)(x)=G_Q(z*z,x*z)=0. Injectivity gives x=0. A finite-dimensional commutative associative algebra with zero annihilator is unital: in its unitization, decompose into local Artin factors; the ideal Q is the full algebra on all factors except a possible nilpotent maximal ideal in the factor defining the quotient by Q. A nonzero such nilpotent ideal has a nonzero last power annihilated by Q, impossible. Thus Q is a product of the full unital factors.

Now L_y is normalized multiplication by a_y=L_y(1_Q), and a_x=x for x∈Q. The map C0 represents normalized Frobenius: C0(x)(y)=G_Q(x^{*3},a_y), and a|Q=id. Consequently ker C0=ker F_Q and the normalized algebra has deficiency zero. The induced M=M_e on Y0, transferred to Q, belongs to the centroid by the multiplier identity; it is multiplication by a nilpotent t. Applying (4) to normalized Frobenius on Q gives t²=0. For arbitrary y,z∈X', original yz∈Q and the multiplier identities give

    L_(yz)=M_y L_z=M L_y L_z.

Evaluating at the unit yields original yz=t a_y a_z. Hence original y³=t²a_y³=0 in X'. The same conclusion holds trivially if Q=0, since all products then vanish in X'. Thus every original cube on X lands in T0, whose pairing with R has rank two. This gives rank H(R,R)≤2, contradicting §3 and completing the proof.

## 7. Consequence and scope

The three upper row-deficit levels are now closed for arbitrary s; the argument for the last regular-kernel case is uniform in the number of rows. The new reusable tools are (1)–(3), the polynomial product-span lower bound concentrating deficiency in a binary kernel, and the unitality of the residual normalized algebra from pairing injectivity. This does not resolve unrestricted Eggert; the remaining region has m0≤2s−4 and rank H(R,R)≥3. Independent mathematical review and scoped priority assessment remain outstanding.
