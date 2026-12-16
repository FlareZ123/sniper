# Characteristic three: Jordan cube bounds and the high-rank square-dimension-four regime

Agent 12, 2026-12-02. Analytic candidate partial theorem; independent review and external priority pending. No new verified original-problem count.

## 1. Statement

Use the notation of [the uniform row theorem](characteristic-three-all-row-rank-agent12.md) and [the third row-deficit closure](characteristic-three-three-level-row-closure-agent12.md): A is a finite-dimensional commutative associative nilpotent algebra over a perfect field of characteristic three, F(x)=x³, R=F(A), r=dim R, s=dim R², H generic multiplication pairing, and m0=rank H(F^(-1)(Ann A),R).

**Theorem.** For s≥4, if m0≥2s−4 and rank H(R,R)≥s, then dim A≥3r. In particular for s=4 and F(R)=0, every rank H(R,R)≥4 is settled. Together with the preceding arbitrary-s theorem, a counterexample at s=4,F(R)=0 must have rank H(R,R)=3 and m0≤4.

The new general Jordan estimate is independent of the number of rows. The fourth row-deficit regular-image cases are reduced using the binary kernel and its residual normalized algebra.

## 2. A Jordan estimate for weighted semilinear maps

Let C:X→X* be the cube pairing and U a nilpotent multiplier, as in the preceding manuscript. Recall

    C(U^j x)=(U*)^(3j) C(x),
    U^j x=0 ⇒ (U*)^j C(x)=0.

Let b_i be the Jordan block lengths of U, and v_i top generators. Since U^(b_i)v_i=0, the dual vector C(v_i) is killed by (U*)^(b_i). Over the perfect coefficient field, the cube image is spanned by (U*)^(3j) C(v_i) for 0≤j<b_i. Thus

    rank C ≤ Σ_i ceil(b_i/3),
    rank (U*)² C ≤ Σ_i floor(b_i/3),
    dim ker C ≥ Σ_i (b_i−ceil(b_i/3))
              ≥ 2 Σ_i floor(b_i/3).                    (1)

This proves rank (U*)² C≤floor(dim ker C/2). No associativity of a normalized product is needed. The same proof works for a semilinear Frobenius endomorphism intertwined with a nilpotent multiplication by t on an ordinary associative algebra.

In particular, if the generic regular image I=β(e,X) is nondegenerate, the kernel of β(e,−) is zero, the normalized product has U=U_e in its centroid, and original x³ lies in im U². Hence

    rank H(R,R) ≤ floor(dim S/2),                     (2)

where S=ker C. This single estimate replaces the earlier small-kernel Jordan case analysis in all nondegenerate regular-image cases.

## 3. Degenerate injective regular images of codimension one or two

Let β(e,−)=B:X→I be injective with δ=dim(I∩I^perp)=1; put D=I^perp and J=I∩D. Write M=M_e on Y. Use the selfadjoint extensions L_x on Y of L_x B(y)=β(x,y), as in [the degenerate hyperplane construction](characteristic-three-excess-five-agent12.md#6-degenerate-hyperplane-with-zero-regular-kernel). The dual of X is identified with Y/D using the pairing with I. Then C(x) is represented by L_x³ B(e) modulo D, and M induces U* on Y/D.

If dim D=1, the cited construction shows that V=M²Y is an associative unital algebra (unless zero), with M acting by multiplication by a nilpotent t, and all original cubes B(x³) contained in F(V). Let b'_i be the Jordan lengths of M on Y. Those of U=M|I are obtained by shortening exactly one block by one, possibly removing a length-one block. Those of M|V are max(b'_i−2,0), omitting zero lengths. By the first bound of (1) on Frobenius of V,

    dim F(V) ≤ Σ_i floor(b'_i/3).

If shortening does not change the sum of floors, this is at most floor(dim S/2) by (1). If it changes the sum by one, the shortened length b_i is 2 modulo 3 and b_i−ceil(b_i/3)=2 floor(b_i/3)+1; thus dim S≥2Σ floor(b_i/3)+1. Therefore in every case

    rank H(R,R) ≤ floor((dim S+1)/2).                 (3)

If dim D=2, all multipliers preserve D and J, kill J, and map D into J by nilpotence on the one-dimensional quotient. For each x the commutator [L_x,M] is skew-adjoint and annihilates I, by the multiplier identity, so its image is in D. Also M L_x=M_x on I. Therefore

    B(x³)=M_x² B(x)
         =M L_x M L_x B(x)
         =M² L_x³ B(e)+M[L_x,M]L_x B(x).

The correction is in J, and M² annihilates D. Modulo D the right-hand side is represented by (U*)² C(x). The map I→Y/D has kernel J of dimension one. It follows that

    rank H(R,R) ≤ rank (U*)² C+1.                     (4)

In the fourth-deficit situation below Δ=dim S−rank H(S,R)≤1 for this case; the weighted rank lemma of the preceding manuscript gives rank U²≤2, so (4) is at most three.

## 4. Binary kernels with one unit of residual deficiency

Suppose now δ=1 and dim ker β(e,−)=1. As in the preceding row-deficit closure, write T0 for the coefficient span of the primitive kernel vector and V_ℓ for the polynomial coefficient span of its rank-one linear form. The product-span bound gives Δ≥2 dim V_ℓ−2. If Δ≤3, the form must therefore be binary alternating, with fixed T0 of dimension four, fixed W of dimension three, X0=ker p∩ker q, and

    β(T0,X0)=0, β(T0,X) spans W, W totally isotropic,
    β(X0,X)⊂W^perp, X²⊂X0, T0⊂X0,
    U_a T0=0, M_a W=0, rank H(T0,R)=2.

Define X'=X/T0, Q=X0/T0, and S'=(S∩X0)/T0. The cube pairing C0:Q→(X')* is well-defined, with kernel S'. Its pairing deficiency on S' is at most Δ−2: if u∈S∩X0 pairs to zero with F(X0), its pure cubic row is a combination of p³,q³, hence a row from T0; subtracting that row leaves a vector of S∩C(X)^perp. The latter space already has a two-dimensional intersection with T0. Passing to the quotient proves the bound.

If dim D=1, the regular map induces an isomorphism Q→Y0=W^perp/W, exactly as in the preceding manuscript. Write L_y for the normalized operators on Q, y∈X', so that the product x*z=L_x z on Q is commutative associative, its metric G_Q invariant nondegenerate, and all L_y belong to the centroid. Also

    C0(x)(y)=G_Q(x*x,L_y x),    L_(yz)=M L_y L_z,

where M is the induced nilpotent multiplier by e on Q and yz is original multiplication in X'.

The algebra (Q,*) decomposes into its unital factors B and possibly a nilpotent summand J_Q, by decomposing its unitization into local Artin factors. These summands are orthogonal for G_Q: G_Q(b,j)=G_Q(1_B b,j)=G_Q(b,1_B j)=0. All L_y preserve them and are multiplication by an element a_y on B, because they belong to the centroid. The cube pairing on B is determined by F_B, since G_Q(x*x,L_y x)=G_Q(x^{*3},a_y) there. Hence the kernel S' splits into ker F_B and the kernel of the J_Q component of C0: restricting the output to B already detects F_B, so a B component cannot cancel another component. The pairing deficiencies add, since the pairing with input in Q splits orthogonally.

If J_Q=0, the deficiency of the unital algebra Q is at most one. By the local-factor bound of [third row-deficit closure, §4](characteristic-three-three-level-row-closure-agent12.md#4-a-normalized-associative-algebra-with-deficiency-at-most-two), dim t²F_Q(Q)≤1 for the nilpotent t representing M. Original yz=t a_y a_z follows by evaluating L_(yz)=M L_y L_z at the unit. Thus the original cubes in X' span a space of dimension at most one.

If J_Q≠0, its annihilator for * belongs to S' and annihilates C0(Q): x*x=0 and z*x=0 for x in that annihilator. The residual deficiency is at most one, so dim Ann J_Q=1 and the deficiency on B is zero. Therefore M|B is multiplication by a square-zero element, by the weighted rank lemma (or the local-factor bound).

Since G_Q restricts nondegenerately and invariantly on J_Q, Ann J_Q=(J_Q²)^perp there. Indeed the inclusion follows by invariance; the reverse follows by pairing a product with every vector. Thus dim J_Q/J_Q²=1 and J_Q is monogenic. Write it as the nonunital algebra spanned by x,...,x^a with x^(a+1)=0. Its metric satisfies G_Q(x^i,x^j)=g_(i+j), with g_l=0 for l>a+1, by shifting one factor at a time using invariance. Every L_y on J_Q is a polynomial in the regular nilpotent L_x, since it commutes with that one Jordan block.

Put v=a−floor((a+1)/3). The tail spanned by x^i for i>floor((a+1)/3) has dimension v and lies in ker C0: every term of G_Q(x^(2i),L_y x^i) has total exponent ≥3i>a+1. Its pairing with C0(J_Q) has rank at most floor(v/3), because on J_Q the output represents normalized cubes x³,x⁶,... and only exponents ≤a+1−(floor((a+1)/3)+1)=v can pair nontrivially with the tail. Hence its deficiency is at least v−floor(v/3). This exceeds one if a≥3, so a≤2. On this summand the nilpotent centroid multiplier M is a polynomial without constant term in L_x, and M²=0. On B its square also vanishes. Therefore L_(y³)=M²L_y³=0 for every y∈X', so original cubes in X' lie in Ann(Q,*)=Ann J_Q, of dimension one.

In all cases at most one original cube direction survives modulo T0; the row rank on T0 is two. Thus

    rank H(R,R) ≤ 3    if δ=1, dim D=1, dim T=1, Δ≤3.    (5)

## 5. Binary kernel with a one-dimensional residual complement

Suppose δ=1, dim D=2, dim T=1, Δ≤2. The binary construction of §4 applies and residual deficiency is zero. The regular map induces Q→I0⊂Y0=W^perp/W, where I0 is a nondegenerate hyperplane. To see this, W⊂I (it is the image of T0), dim(I∩W^perp)=dim I−2 since W∩I^perp=J. The image of X0 equals I∩W^perp by dimensions, and the radical of this intersection is W: its orthogonal complement in Y is I^perp+W, and I∩I^perp=J⊂W. Thus the asserted nondegenerate image follows.

Normalize the I0 component using the regular map. For y∈X', x∈Q write

    β0(y,x)=B_e(L_y x)+f_y(x)v,

where v spans the nondegenerate complement and f is the corresponding symmetric bilinear function whenever both arguments lie in Q. The operators L_y are selfadjoint for the pulled-back metric G_Q. Put x*z=L_x z on Q, a commutative product not assumed associative. The original multipliers preserve I0 and its complement and kill the latter by nilpotence. Write U=U_e|Q, and U~=U_e on X'. The multiplier identities imply

    U_y|Q=U L_y, [U,L_y]=0, f_y(Ux)=0,
    L_(yz)=U L_y L_z, f_(yz)=0,

for y,z∈X', and U belongs to the centroid of *. The cube pairing is

    C0(x)(y)=G_Q(x*x,L_y x)+γ f_x(x) f_y(x),

with γ the norm of v. Its kernel S' has zero pairing deficiency by §4.

We first show U has index q≤3. For each j≥1, the map (U~*)^j C0 factors through Q/ker U^j, by the same weighted identity as §2 (a lift of U^j x=0 in Q lies in T0 and β(T0,X0)=0). Also C0(U^k x)=(U~*)^(3k) C0(x). Since U~ maps into Q, U~^(q+1)=0. Take j=ceil((q+1)/3). Then im U^j⊂S', so injectivity of the pairing on S' forces the weighted map to have rank at least rank U^j, and hence equal rank, making it injective on the quotient. With k=ceil((q+1−j)/3), its value on U^k x vanishes, so U^(j+k)=0. Thus q≤j+k, which is impossible for q≥4 (then q−j≥2 and k≤q−j−1).

If q=3, U~^4=0. The map U~* C0 factors through Q/ker U and vanishes on im U, so its rank is at most rank U−rank U². Its rank is at least dim(im U∩S')≥rank U−rank U~³ by pairing injectivity. Thus rank U²≤rank U~³, and the reverse holds since U~³ X'⊂U² Q. Equality gives rank U~³>0.

Consider now the normalized quotient B=Q/ker U². Its metric G_2(x,y)=G_Q(U²x,y) is nondegenerate. It is an associative commutative algebra, and the L_y induce centroid operators on it: by flatness, the metric pairing of an associator is a difference of two f-products, and replacing the pairing argument by Uw kills both terms. Hence U kills all associators. Similarly the metric pairing of [L_y,L_x] is a difference of f-products and U kills all these commutators; this proves the centroid assertion modulo ker U². The kernel of U² is an ideal because U lies in the centroid, and the L_y preserve it.

As im U²⊂S', the weighted map (U~*)² C0 is injective on B. In normalized notation it equals G_2(x*x,L_y x), using L_(e²y)=U² L_y and f_(e²y)=0. Consequently Ann B=0 (a vector therein has x*x=0 and would lie in its kernel). As before a finite-dimensional associative commutative algebra of zero annihilator is unital. But U acts as zero on B because U³=0. Thus L_(yz)=U L_y L_z induces zero on B for every original product yz∈Q; unitality implies the class of yz is zero. Therefore U²(ey)=0 for every y, i.e. U~³=0, contradiction.

We conclude U²=0. For every y∈X', β0(y³,x)=M_y² β0(y,x)=0 for x∈Q, since M_y acts as U L_y on I0 and zero on the complement. The original cube y³ lies in Q, hence C0(y³)=0 and H(y³,F(Q))=0. Pairing injectivity on S' gives y³=0 in Q. Consequently all original cubes on X land in T0 and rank H(R,R)≤2. This excludes the last binary case.

## 6. Application to the fourth deficit

Suppose d<3r, m0≥2s−4, s≥4. Put l=dim Y−k0 for the generic regular image, h=r−dim(R∩N), h0=r−dim(R∩Ann A). As before,

    k0−δ≥h0+m0, dim Y≤h0+2s−1, l≥δ.

Thus δ≤1. If δ=0, the regular kernel vanishes, dim S≤2s−1, and (2) gives rank H(R,R)≤s−1. If δ=1 then l=1 or 2 (since l+δ≤3). The kernel T has dimension at most one by the rank-one regular-kernel lemma.

For T=0, l=1 gives dim S≤2s−2 and (3) gives rank≤s−1; l=2 gives Δ≤1 and (4) gives rank≤3. For T=1, l=1 gives Δ≤3 and (5) gives rank≤3; l=2 gives Δ≤2 and §5 gives rank≤2. All are less than s, contradicting the hypothesis.

This proves the theorem, with unrestricted rank and iterated Frobenius. The remaining s=4,F(R)=0 region has rank H(R,R)=3 and m0≤4, since the preceding results handle rank≤2 and m0≥5. The proof does not rely on any bound on image rank, grading, or computational enumeration.
