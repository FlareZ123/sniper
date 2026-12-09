# Characteristic three: saturated Jordan ranks, binary-kernel descent, and the rank-three square frontier

Agent 12, 2026-12-02. Analytic partial theorem toward Eggert's inequality. Independent review and scoped external priority pending; no verified original-problem increment.

## 1. Main results

For a finite-dimensional commutative associative nilpotent algebra A over a perfect field of characteristic three retain d=dim A, R=F(A), r=dim R, s=dim R², F(x)=x³, K=ker F, H(x,y)=λ(xy) for the generic functional, N=rad H, n=dim N, n_R=dim(R∩N), a=dim(R∩Ann A), and m0=rank H(F^(-1)(Ann A),R), m_R=rank H(R,R). Use the flat spaces X=A/L with L=(A³)^perp, Y=A²/rad(H|A²), β(x,y)=[xy], G as in the [Jordan deficiency manuscript](characteristic-three-jordan-deficiency-agent12.md). At a generic regular e, let I=β(e,X), δ=dim(I∩I^perp), l=codim_Y I, τ=dim ker β(e,−). Let C(x)(y)=H(x³,y), S=ker C over the perfect closure, Δ=dim(S∩C(X)^perp), and w=dim(span of original cubes in X).

We prove:

* **Fourth row-deficit level, cube-zero iteration:** if F(R)=0 and m0≥2s−4, then d≥3r, for arbitrary s and r.
* Without the hypothesis F(R)=0, every counterexample with m0≥2s−4 must have m0=2s−4, d=3r−1, m_R=w=Δ=3, and a full nondegenerate regular image (I=Y, τ=δ=0).
* If s=4 and F(R)=0, a counterexample must satisfy **d=3r−1, m0=m_R=w=3, R³=0, dim R/Ann_R(R)=3, N⊂R, c=j=0, K⊂A², dim A/A²=r−4**. In particular every other deficit or common-support dimension is excluded. The remaining flat configurations are listed in §6.
* The proofs give two reusable lemmas: (i) saturated Jordan deficiency in a nondegenerate regular image with R² projecting to zero in X forces s≤w when R∩L annihilates R; (ii) in a degenerate regular hyperplane with one-dimensional kernel and Δ≤3, either s≤2 or m_R≤1. Both use the actual generic separable field to turn multiplication identities into identities for the original Frobenius image. No detector is applied over a perfect closure.

## 2. Saturation of the weighted Jordan bound in a nondegenerate regular image

Retain the notation u_j=rank U^j and c_j=rank (U*)^j C for U=U_e, and N_j=Σ_L max(0,ceil((L−j)/3)) over its Jordan block lengths L. The preceding Jordan proof gives

    Δ ≥ u_2−c_3−c_4 ≥ N_2 ≥ c_2,
    u_2−c_4 ≤ d_1=u_1−c_1 ≤ c_3+Δ.

If Δ=c_2, every inequality here is equality. Hence c_2=N_2, c_3=N_3, c_4=N_4, and c_1=N_1 by u_1=N_1+N_2+N_3.

Suppose I is nondegenerate. Then the regular-kernel perturbation lemma gives τ=0. Over the actual generic field E (or the separable closure of E(e) if e is rational generic), normalize the commutative unital product * on X by

    β(x,y)=B(x*y)+f(x,y),    B=β(e,−):X→I,    f(x,y)∈I^perp.

The pulled-back metric G_X is nondegenerate and invariant for *. The original multiplication operators M_a preserve I and I^perp, and U_a is in the centroid of * by the multiplier identities. In particular M_e Y⊂I since M_e β(x,y)=β(e,xy); self-adjointness implies M_e I^perp=0. Consequently f(Ux,y)=0, original xy=U(x*y), and U is selfadjoint for G_X. Flatness expresses the metric pairing of an associator of * as a difference of two f-pairings. Pair with Uz: both f-pairings vanish, so U kills all associators. The quotient B_j=X/ker U^j is thus a commutative associative unital algebra whenever j≥1 and the quotient is nonzero (ker U^j is an ideal for *).

Under G_X the map C is represented by (x*x)*x+T(x), with G_X(T(x),y)=G(f(x,x),f(x,y)), so UT(x)=0. Thus

    c_j=rank F(B_j)  (j≥1),
    original x³=U²((x*x)*x),    w=c_2.

Write B_1=X/ker U, t=[Ue] in B_1. It is nilpotent and B_j=B_1/Ann_{B_1}(t^(j−1)); this identity follows from the centroid and the definition of the kernels. If R² projects to zero in X, original e⁶=U^5 e=0, and the centroid identity with unit e gives U^5=0. All nontrivial Jordan blocks have lengths L∈{2,3,4,5}. Multiplication by t on B_1 has corresponding block lengths L−1.

Pass to the perfect algebraic closure Ω for Jordan ranks and the following local analysis. Decompose B_1 into local factors, and in a given factor let b_L count the corresponding lengths L. The block bound for Frobenius of B_j is N_j, since a chain with top v has cubes t^(3i)v³ and t^L'v=0⇒t^L'v³=0 for its length L'. Hence when Δ=c_2 all four equalities c_j=N_j hold factorwise; this is because both the bounds and the ranks sum over the factors. In a factor these ranks and quotient dimensions are

    u_1=b_2+2b_3+3b_4+4b_5,     c_1=b_2+b_3+b_4+2b_5,
    u_2=b_3+2b_4+3b_5,           c_2=b_3+b_4+b_5,
    u_3=b_4+2b_5,                 c_3=b_4+b_5,
    u_4=b_5,                     c_4=b_5.

Every nonzero quotient is local unital. If c_j>1, its nilpotent radical has dimension u_j−1 and Frobenius rank c_j−1 (the residue field is Ω), and the generic coisotropic bound gives u_j−1≥2(c_j−1)+1; the extra 1 comes from the nonzero annihilator of the radical. At j=4, Frobenius is surjective, so the quotient is reduced, hence a field if nonzero. Thus b_5≤1. If c_3≥2, the displayed strict bound gives b_4≤0, contradicting b_5≤1. Therefore b_4+b_5≤1.

Put w_i=c_2 in this factor. If w_i≥2, the same strict bound for j=2 gives u_2≥2w_i. But u_2=w_i+b_4+2b_5≤w_i+2, forcing w_i=2, b_5=1, b_4=0, b_3=1. Then u_1=b_2+6,c_1=b_2+3. The strict bound gives b_2=0, and the radical of this factor of B_1 has dimension 5 and Frobenius rank 2. This contradicts the already proved [square-dimension-at-most-three theorem](characteristic-three-full-rank-three-agent12.md), since a nilpotent two-dimensional image has square dimension at most one. Thus every local factor has w_i≤1.

The local decomposition descends to E: E is separably closed, so each local residue field of a finite E-algebra is purely inseparable over E, and tensoring such a factor with Ω leaves it local (its residue tensor product is local, with nilpotent kernel to Ω). Each geometric factor is consequently the extension of a local factor over E. No assertion that E is perfect is made. For vectors x,y whose classes in B_1 are in different local factors, x*y∈ker U, so original xy=0 in X. For actual lifts in A_E this says xy∈L; then λ((xy)³)=0 because (xy)²∈A⁴⊂A³. The generic detector over E gives (xy)³=0. The same holds for any lift of a vector in ker U and any other vector, and for lifts of zero in X. All cube-image products across distinct local factors therefore vanish in the actual R_E.

The span of the original cube images projected to X coming from a local factor has dimension w_i, by the identification of im U² with B_2. If R∩L annihilates R, the actual square image of this factor has dimension at most binom(w_i+1,2). Since w_i≤1, summing gives s≤Σ w_i=w. This proves the claimed saturated nondegenerate lemma.

In particular, suppose R³=0, the scalar multiplication pencil has common radical Z=Ann_R(R) as its generic radical, and w=m_R. Then H(R,A³) has the same rank as H(R,R); its kernel on R is exactly Z_E. Thus R∩L=Z_E, R²⊂Z_E, and both hypotheses of the saturated lemma hold. This conclusion needs no ground-defined hypothesis on the full generic radical N.

## 3. Degenerate hyperplane with a one-dimensional regular kernel: descent at Δ≤3

Suppose δ=l=τ=1 and Δ≤3. Work over the separably closed generic E, with a formal rational generic variable u for the regular point. The polynomial factorization in [three-level row closure, §6](characteristic-three-three-level-row-closure-agent12.md#6-the-binary-kernel-at-deficiency-two-without-any-bound-on-the-number-of-rows) uses only a polynomial UFD, not algebraic closure, and therefore works over E. Here are the details needed for descent and the increased deficiency budget.

Take a primitive homogeneous polynomial kernel vector t(u) spanning ker β(u,−), and factor the rank-one matrix β(t(u),−)=j(u) ℓ(u,−) with primitive polynomial factors. Flatness gives

    G(j(u),β(x,y))=a_0 ℓ(u,x)ℓ(u,y)

for a nonzero constant a_0, by primitivity of both coefficient arrays. Let T0 and W be the spans of the coefficient vectors of t(u) and j(u), and b the dimension of the span of polynomial coefficients of ℓ(u,−). The constant injections t↦β(t,−) and j↦G(j,β(−,−)) and the rank-one formula give dim T0≥3b−2 (distinct leading monomials of an echelon basis and their triple products), dim W=dim(span of double products). Moreover H(t(u),x³)=a_0ℓ(u,x)^3, so rank H(T0,R)=b. Each coefficient vector of t(u) belongs to S: C(t(u))=0 gives this by independence of monomials with cubed exponents. Thus Δ≥dim T0−b≥2b−2. As ℓ(u,u)=0 excludes b=1, Δ≤3 forces b=2. The coprimality/primitivity argument for this binary case gives E-linear independent p,q with

    ℓ(u,x)=p(u)q(x)−q(u)p(x),    dim T0=4, dim W=3.

Set X0=ker p∩ker q. Symmetry of β(t(u),t(v)) for independent generic u,v forces ℓ(u,t(v))=0 because j(u),j(v) are independent; hence T0⊂X0. We have β(T0,X0)=0, β(T0,X) spanning W, W totally isotropic, and β(X0,X)⊂W^perp. Each multiplier U_a preserves and, by nilpotence, kills the generic one-dimensional kernel; each M_a similarly kills the generic radical line. On coefficient spans this gives U_a T0=0, M_a W=0, and by the rank-one formula X²⊂X0. Also H(T0,F(X0))=0. These statements descend to E by the same polynomial identities.

Choose a generic regular e over E or the separable closure of E(e); the detector remains valid. As dim X=dim Y, B_e sends X0 onto W^perp (kernel dimension one) and T0 onto W (rank three). Let X'=X/T0, Q=X0/T0, Y0=W^perp/W, b:Q→Y0 the induced isomorphism. Transfer the metric to G_Q. Define L_y x=b^(-1)[β(y,x)] for y∈X',x∈Q. These are well-defined and selfadjoint, and commute by flatness:
G_Q(L_y x,L_z v)=G_Q(L_z x,L_y v) for x,v∈Q. The product x*z=L_x z on Q is commutative associative with invariant G_Q, and each L_y is in its centroid. Also L_e=id_Q. Write M for the transfer of M_e on Y0. The original multipliers give, for y,z∈X',

    L_(yz)=M L_y L_z,    M=L_(e²),

where yz and e² are ORIGINAL products in Q (as X²⊂X0), and the subscript of L denotes the normalized multiplication operator when its argument belongs to Q. Indeed M_y b(x)=b(M L_y x) by the multiplier identities, and β(yz,x)=M_y β(z,x); then set y=z=e. Thus M is multiplication by a nilpotent element t=e² of the normalized, possibly nonunital algebra Q. Nilpotence of this element also follows directly from nilpotence of M on the unital part.

## 4. Residual deficiency at most one, including the nonunital case

Over Ω, on Q define the semilinear pairing

    C0(x)(y)=G_Q(x*x,L_y x)=H(x³,y),   y∈X'.

It is well-defined because β(X0,X)⊂W^perp and H(T0,F(X0))=0, with kernel S'=(S∩X0)/T0. Its deficiency is

    Δ0=dim {v∈S': C0(x)(v)=0 for all x∈Q} ≤ Δ−2≤1.

Indeed a lift v∈S∩X0 whose row vanishes on F(X0) has pure cubic row in the span p³,q³, hence a row from T0. Subtract that T0 direction to obtain an element of S∩C(X)^perp, whose intersection with T0 has dimension two. This yields the stated upper bound.

If Q is unital, its centroid consists of normalized multiplications; write a_y=L_y(1), so a_x=x for x∈Q. Thus C0(x)(y)=G_Q(x^{*3},a_y), S'=ker F_Q, and Δ0 is exactly the ordinary Frobenius pairing deficiency for Q. By the Jordan lemma rank(t² F_Q(Q))≤Δ0≤1. The identities of §3 imply original yz=t a_y a_z, and original y³=t² a_y³ in X'. Consequently the projection of R into X' has rank ≤1.

Now return to the actual separable field E, where the normalized unit and the map y↦a_y are defined (unit existence is a consistent linear system). For an actual lift A of y, choose a lift x∈X0 of a_y. Then for every actual z in A_E the original product (y−x)z projects into T0. Its square β is zero, since β(T0,T0)=0. Being an element of A², this product has cube zero by the generic detector: if b∈A² and β(b,b)=0, then b²∈rad(H|A²), whence λ(b³)=H(b²,b)=0. Therefore y³−x³ annihilates R_E. Every r∈R_E projecting into T0 pairs to zero with F(X0), and pairs to zero with these cube differences, so H(r,R)=0. Since the projection of R into X' has rank at most one, m_R≤1. If Q=0 the same argument applies with x=0 and gives m_R=0.

For completeness treat the nonunital case. A finite commutative associative algebra Q with invariant nondegenerate metric decomposes as Q_u⊕J, where Q_u is unital and J is a nilpotent algebra: apply Artin decomposition to its unitization, and take the maximal ideal in the unique local factor corresponding to the augmentation Q^+→Ω. This decomposition is orthogonal by invariance (products across components vanish and the unital component has its unit). All centroid operators preserve it. Since Ann Q⊂ker C0 and C0(Q)(Ann Q)=0, Δ0≤1 implies if J≠0 then dim Ann J=1. The kernel and deficiency split across the factors: on Q_u the map C0 is the normalized cube pairing with a_y, hence restriction to Q_u first shows its cube must vanish, and then its entire C0 row vanishes. Thus Δ0=Δ_u+Δ_J, where Δ_u is the usual Frobenius deficiency and Δ_J is computed using the external L_y as well. Since Ann J contributes one, Δ_u=0 and Δ_J=1.

In a nilpotent algebra with nondegenerate invariant metric, Ann J=(J²)^perp, so its embedding dimension is dim Ann J=1. Thus J is the monogenic positive ideal with basis z,z²,...,z^n. Every L_y on J is a polynomial in multiplication by z, because it commutes with the single full Jordan block L_z. Invariance gives G_J(z^i,z^j)=g_(i+j), with g_(n+1)≠0 by nondegeneracy and g_k=0 for k>n+1. The kernel of C0 restricted to J is exactly the span of powers z^i with i>floor((n+1)/3): for smaller leading exponent, either x³≠0 in J and its row on J detects it, or 3i=n+1 and the row at e (L_e=id) detects it by g_(n+1)≠0. For higher leading exponents every pairing G_J(x²,L_y x) vanishes by the degree bound. Put k=n−floor((n+1)/3). Its pairing against C0(J) has rank at most floor(k/3), because on J it pairs only with the positive cubes z^(3j), and the allowable exponents satisfy 3j≤n+1−(floor((n+1)/3)+1)=k. Consequently

    1=Δ_J≥k−floor(k/3),

forcing k≤1 and n≤2.

This decomposition also descends to E: the augmentation factor of the unitization is local with residue E, so its maximal ideal J is defined over E; all other local factors comprise the unital part. By Δ_u=0 the Jordan lemma gives t_u²=0 on the unital part (rank U²=0 follows from N2=0), where t_u is the component of the normalized t of §3. Hence the projection of original products X² to Q_u lies in t_u Q_u, and the projection to J has dimension at most two.

Let v∈A_E² whose projection to J is zero. Its image in X lies in X0, with Q-component in t_u Q_u. For every y∈X, β(v,y) belongs to W^perp and its image in Y0 corresponds to L_y[v]∈t_u Q_u. This subspace is totally isotropic since t_u²=0 and G_Q is invariant. Thus G(β(v,y),β(v,z))=0 for every y,z; by flatness and spanning this gives β(v,v)=0. The actual detector as above then gives v³=0. The kernel of the linear projection A²→J has codimension at most two, and its cubes vanish, hence rank F(A²)=s≤2. This completes the degenerate-hyperplane lemma, including nonunital residual algebras.

## 5. Rank-three multiplication pencils under F(R)=0

First, if F(R)=0 and R³≠0, polarization (2 invertible) gives x,y∈R with x²y≠0. Then x³=y³=0. The determinant of the scalar multiplication pairing on x,y,x²,xy equals

    λ(x²y)^2 ( λ(x²y)^2 − λ(x²) λ(x²y²) ).

It is nonzero as a polynomial in the generic λ: x² and x²y are linearly independent by nilpotence of multiplication by y, so λ(x²) cannot divide λ(x²y)^2. Thus m_R≥4. In particular F(R)=0, m_R=3 implies R³=0.

Next, any symmetric scalar multiplication pencil of generic rank three on R has one of two forms over the algebraic closure of the perfect ground field:
(i) its common radical Z=Ann_R(R) has codimension three;
(ii) it has a hyperplane H0⊃Z with dim H0²≤1.

Proof. Pick a rank-three form B, split off its nondegenerate 3-space V and kernel W. For any pencil member D write the blocks on V⊕W as (D_11,C; C^T,D_22). The rank bound on B+uD and the Schur complement expansion give D_22=0 and C^T B_V^(-1) C=0. Hence each nonzero C has rank one and isotropic image line for the nondegenerate 3-dimensional form B_V^(-1). All such lines coincide: for two members C1=aℓ, C2=bm, the mixed coefficient of the same identity for C1+C2 is (a^T B_V^(-1)b)(ℓ^T m+m^T ℓ)=0. The second matrix is nonzero for nonzero ℓ,m in odd characteristic; distinct isotropic lines in dimension three cannot be orthogonal. If all C vanish, W is the common radical, giving (i).

Otherwise write the common line as a fixed covector α on V and take H0=W+ker α. For a member with C≠0, choose w∈W and v∈V outside H0 with its pairing of v,w nonzero. The restriction to span(v,w) is nondegenerate, and w is orthogonal to H0. Removing that two-space by congruence leaves on H0/kw its original restricted form (the v,v entry of the inverse two-by-two matrix is zero). Thus rank of restriction to H0 is ≤1. This holds for every pencil member by polynomial continuity of the minors (vary a member with C=0 by u times one with C≠0). A linear space of symmetric forms of rank ≤1 has dimension at most one: two independent forms would be scalar multiples of squares of independent covectors and have rank-two sum. Hence dim H0²≤1, proving (ii).

When R³=0, R²⊂Z, so H0 is an ideal. If H0²=0, the [strict isotropic bound](characteristic-three-isotropic-saturation-agent12.md) gives full Eggert under F(R)=0. If dim H0²=1 and d<3r, apply the [relative shared-kernel theorem](characteristic-three-relative-cube-zero-agent21.md) to B=F^(-1)(H0), codimension one. Its cube image is cube-zero, and A³⊂K⊂B because R³=0. The theorem gives d≥3r−1, and equality forces N=Ann A⊂H0 (relative j≤1, since the generic radicals of B and A differ in dimension by one), K³=0, and g_B=ρ. In this case L=Ann(A³): if H(v,A³)=0 then vA²⊂N=Ann A, hence vA³=0; the converse is immediate. Therefore w=dim R/(R∩Ann(A³))≥dim R/Z. This applies in particular to the genuine compression alternative, where dim R/Z>3.

## 6. Consequences

The [uniform row theorem](characteristic-three-all-row-rank-agent12.md) and dimension identity give, for d≤3r−1,

    2δ≤2s−1−m0−(n−a)−2c+j,
    Δ≤2s−1−m0−(n−n_R)−2c+j−l+τ,
    m_R≤c_2≤Δ.

The prior prolongation lemma gives τ≤δ whenever δ≤2. Suppose m0≥2s−4. Since s≤3 and m_R≤2 are already closed, we may assume s≥4, m_R≥3. Then δ≤1 and Δ≤3−l+τ. If δ=1, only l=τ=1 and Δ=3 are possible, contradicted by §§3–4. Otherwise δ=τ=0 and l=0, Δ=m_R=3. In the nondegenerate normalization w=c_2, so w=3. Equality in the dimension bound implies d=3r−1 and m0=2s−4. If F(R)=0, §5 gives R³=0 and either common support dimension three or a compression hyperplane of square dimension ≤1. The square-zero hyperplane is excluded; in the square-one compression case w≥dim R/Z excludes support >3. Thus common support dimension three, and §2 applies to yield s≤w=3, contradiction. This proves the fourth-level theorem.

Now suppose s=4, F(R)=0 and d<3r. The preceding results force m0=m_R=3, and §5 gives R³=0. In particular A³⊂K⊂F^(-1)(Ann A), so w=rank H(R,A³)≤m0, while w≥m_R. Thus w=3. Again the genuine compression alternative is excluded by §5; common support dimension is three. If d≤3r−2, then δ≤1 and Δ≤3−l+τ; §2 or §§3–4 exclude every regular configuration as above. Therefore d=3r−1.

If the nonnegative correction B=(n−n_R)+2c−j is positive, then Δ≤3−l+τ. Here δ≤1, since δ=2 forces n=a and c=j=0 by the uniform row bound, whence n_R=n. Thus the same two exclusions apply. Hence B=0, N⊂R, c=j=0. The embedding identities from [Agent 2](characteristic-three-embedding-action-agent2.md) give P⊂A²+N⊂A² and g=ρ, hence K⊂A²; and c=dim A/A²−r+s−n+dim(N∩A²) gives dim A/A²=r−4.

The following are the only regular configurations not excluded here (always w=3, d=3r−1, m0=3):

* δ=0, τ=0, l=0, Δ=4 (saturated Δ=3 would give s≤3 by §2; l>0 likewise).
* δ=1, τ=0, l=1, Δ=3.
* δ=1, τ=1, l=1, Δ=4; or l=2, Δ=3.
* δ=2, l=2, n=a, τ∈{1,2}, Δ=2+τ. The exact l and n=a follow from the uniform row bound and dim Y=h0+7; then S=S0 and rank H(S,R)=m0.

This is a finite list of residual flat types, not yet a full s=4 solution. The nonzero-iterated-Frobenius cases also remain open. No computation is required for the proofs; independent mathematical review and scoped external priority remain pending.
