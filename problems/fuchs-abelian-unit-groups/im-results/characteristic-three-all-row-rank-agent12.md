# Characteristic three: arbitrary many independent cubic rows via closed differential forms

Agent 12, 2026-12-02. Analytic generalization of the [two-row bound](characteristic-three-rank-two-general-agent6.md), [three-row lemma](characteristic-three-three-row-bound-agent6.md), and [excess-five closure](characteristic-three-excess-five-agent12.md). Independent review and scoped priority pending.

## 1. Uniform polynomial row lemma

Let k be any field of characteristic three. Let X be finite-dimensional, and T₁,…,T_m symmetric trilinear scalar forms on X. Suppose their diagonal cubics T_i(x,x,x) are the cubes of m independent linear forms ℓ_i. (It suffices to make a field extension adjoining cube roots of the diagonal coefficients.) Then the m linear forms in y

    T_i(e,e,y), i=1,…,m,

are linearly independent over the rational function field in the coordinates of a generic e.

Proof. Restrict X to an m-dimensional subspace on which (ℓ₁,…,ℓ_m) is an isomorphism, and use coordinates x₁,…,x_m=ℓ₁,…,ℓ_m there. Write ω_i=T_i(x,x,dx), a polynomial 1-form. Symmetry gives

    ω_i=x_i² dx_i + d f_i

for a homogeneous cubic polynomial f_i. To check explicitly, a triple with all indices equal contributes T_i(e_j,e_j,e_j)x_j² dx_j, and these diagonal coefficients are δ_ij. A multiset with two equal indices a,a,b contributes T_i(e_a,e_a,e_b) d(x_a²x_b). Three distinct indices a,b,c contribute 2T_i(e_a,e_b,e_c) d(x_ax_bx_c). This accounts for every term.

Each ω_i and each x_i² dx_i is closed. Their wedge product therefore satisfies

    ω₁∧…∧ω_m = (∏ x_i²) dx₁∧…∧dx_m + d η

for a polynomial (m−1)-form η: expand, and in every term with an exact factor, use that all other factors are closed to express it as an exterior derivative.

The coefficient of ∏ x_i² in the top-degree coefficient of any exact polynomial m-form is zero. Indeed each summand is a partial derivative ∂g/∂x_j, and to produce the exponent two in x_j one would have to differentiate x_j³, whose coefficient three vanishes. Hence the coefficient of ∏ x_i² in det(T_i(x,x,e_j)) is precisely one. The determinant is nonzero. The same minor remains nonzero before restricting to the chosen subspace. This proves the claim.

The argument is elementary polynomial de Rham cohomology (or the multiplicativity of the Cartier class), but the explicit coefficient proof avoids any smoothness, scheme or cohomology assumptions. Unlike an arbitrary matrix of quadratic polynomials with prescribed pure-cubic contractions, the symmetry of the underlying trilinear tensors is essential.

## 2. Application to the generic flat form

Let A be a finite-dimensional commutative associative nilpotent algebra over a perfect field k of characteristic three. Let R=F(A), K=ker F, r=dim R, s=dim R², d=dim A. Over the separably closed generic field E put H(u,v)=λ(uv), N=rad H, n=dim N, n_R=dim(R∩N), a=dim(R∩Ann A), and c=ρ−g≥0 as in the coisotropic theorem. Use the flat spaces

    X=A/(A³)^perp, Y=A²/rad(H|A²),
    G(β(x,y),β(z,w))=λ(xyzw).

Let e be rational generic, I=im β(e,−), δ=dim(I∩I^perp), k0=dim I. The generic radical differentiation lemma in [excess-five, §2 and §5](characteristic-three-excess-five-agent12.md) shows that the radical of G_e(u,v)=G(β(e,u),β(e,v)) lies in the **ground cube-annihilator subspace**

    S0=F^−1(Ann A)/(A³)^perp,

of codimension h0=r−a, after first doing differentiation over E(e) and applying the generic detector there. Extend to a perfect algebraic closure afterwards. For any ground u with u³∈Ann A, the trilinear form

    T_u(x,y,z)=λ(uxyz)

is well-defined on X and symmetric. Its diagonal is H(u,x³). The lemma therefore gives

    rank(G_e restricted to S0×X) ≥ m0,

where m0=rank H(F^−1(Ann A),R), evaluated over E (and extended normally). In particular m0≥rank H(K∩R,R). Since rad G_e⊂S0,

    k0−δ = rank G_e ≥ h0+m0.                         (1)

The exact dimension identity in Agent 6's radical-independent reduction is

    dim Y=d−n−2(r−s+c)+j,  0≤j≤c.

Combining this with dimY≥k0+δ and (1) gives the uniform bound

    d ≥ 3r−2s + m0 + 2c−j + (n−a) + 2δ.           (2)

In particular d≥3r−2s+m0+c+(n−a), irrespective of square dimension, nilpotence index, image rank or generic radical. The argument works for all m0 and even when m0 exceeds s.

When m0≥2s this gives the full Eggert inequality immediately. When m0≥2s−1, any counterexample must have d=3r−1, n=a, c=j=δ=0, and k0=dimY=h0+2s−1. Thus it reduces to a full nondegenerate regular image and a normalized associative unital algebra, with cube-kernel dimension 2s−1. This is a useful exact frontier independent of the earlier case-specific rank estimates.

The estimate is complementary to the sharper +6 bound for m≥3 from the excess-five theorem. For m0≤5 that theorem or the strict cube-zero/coisotropic theorem can be stronger; for high m0 the present linear-in-row-rank estimate becomes arbitrarily stronger.

## 3. Reusable consequence in small square dimension

Suppose d<3r, dim R²=s, and m0≥2s−2. Then (2) forces δ=0, so the regular map β(e,−) has zero kernel, and its image has codimension at most one in Y. This gives the two normalized settings (associative full image or nonassociative image with a one-dimensional complement) without a separate generic-degeneracy analysis. Moreover dim S0≤2s−1, because dimX=k0≤dimY≤h0+2s−1. This is the intended route to advancing the square-dimension-four boundary.

No unrestricted solution or verified original-problem count increment is claimed. The uniform row lemma is an exact analytic statement and does not depend on computational sampling.


## 4. Closing the two-highest row-rank deficit levels, at arbitrary square dimension

**Theorem.** For s≥2, if m0=rank H(F^−1(Ann A),R)≥2s−2, then d≥3r. (For s≤1 the inequality is already known.) Thus the arbitrary-row estimate leaves only m0≤2s−3 for a potential counterexample. In particular square dimension four is settled whenever m0≥6, without any restriction on the pairing restricted to D=K∩R.

Assume d<3r and m0≥2s−2. By (2), δ=0, so β(e,−) is injective by the regular-kernel perturbation lemma and zero common radical. The regular image I is nondegenerate, of codimension at most one in Y. Put B0=β(e,−):X→I, and G_X its pulled-back nondegenerate metric. Define S=F^−1(N)/(A³)^perp, h=codim S=r−n_R. Since S0⊂S,

    rank H(S,R)≥m0,    dim S=dim X−h≤dim Y−h≤2s−1.

The first inequality refers to the induced pairing on X, which is well-defined because R⊂A³. Thus the deficiency Δ=dim S−rank H(S,R) is at most one.

### 4.1 Full regular image

If I=Y, normalize a commutative associative unital algebra B on X by B0(x*y)=β(x,y), with unit e and invariant metric G_X, as in excess-five §3. The original multipliers are multiplication by t*a in B, with t=U_e e nilpotent, and

    S=ker F_B,    H(S,R)=G_X(S,F(B)),
    H(x³,y³)=G_X(x^{*3},t²*y^{*3}).

We prove that Δ≤1 forces rank(t²F(B))≤1, in arbitrary dimension. This proof does not assume Eggert for B or a bound on the sizes of its local factors.

Decompose B over Ω into local factors B_i=Ω1_i+J_i, with nilpotent radicals J_i. Distinct factors are orthogonal for the invariant metric. Write S_i=ker F on J_i, r_i=dim F(J_i), k_i=dim S_i, and

    Δ_i=k_i−rank G_X(S_i,F(B_i))≥0.

Then sum Δ_i=Δ≤1. For a nonzero J_i use the generic coisotropic identity on the nilpotent algebra J_i (with a new generic functional, unrelated to G_X):

    k_i=r_i+n_i+ρ_i,   n_i≥dim Ann J_i≥1.

Since F(B_i)=Ω1_i+F(J_i), the pairing rank is at most 1+r_i, so n_i+ρ_i≤1+Δ_i≤2.

If ρ_i=0, the generic coisotropic ideal equals S_i, and its square-zero theorem gives the actual ground identity S_i²=0. If x∈J_i has nilpotence index q, then x^ceil(q/3)∈S_i and hence x^{2ceil(q/3)}=0. Thus q≤4 (for every q≥5, 2ceil(q/3)<q). In particular F(J_i)⊂S_i, so S_iF(J_i)=0 and its invariant pairing against F(J_i) vanishes. Pairing against F(B_i) has rank at most one. Therefore k_i≤1+Δ_i. If Δ_i=0 this forces k_i=1,r_i=0 and J_i one-dimensional square-zero. If Δ_i=1, k_i≤2 and r_i≤1, so dim J_i≤3.

If ρ_i=1, then n_i=1 and Δ_i=1. The ambient nilpotent action on the one-dimensional coisotropic quotient S_i/P_i is zero, so J_iS_i⊂P_i. Since P_i is orthogonal to S_i for the new generic functional, its generic vanishing on fixed ground products yields the actual identity J_iS_i²=0. For x∈J_i of index q, x^{2ceil(q/3)+1}=0; this forces q≤7, so again F(J_i)⊂S_i. Moreover S_i²⊂Ann J_i, of dimension at most one. If its product is nonzero, the scalar multiplication form on S_i has rank exactly ρ_i=1 (the generic functional restricts nontrivially to that one output line); any scalar invariant metric on S_i is a multiple of that rank-one form. If the product is zero the rank is zero. Thus G_X(S_i,F(J_i)) has rank at most one. Adding the unit gives pairing rank at most two, and k_i≤2+Δ_i=3. Now r_i=k_i−2≤1, so dim J_i≤4.

Consequently every Δ_i=0 factor has J_i²=0 and contributes nothing to t²F(B). There is at most one Δ_i=1 factor, with dim J_i≤4. There t²F(J_i)⊂J_i^5=0 by nilpotence and the dimension bound, and the unit contributes at most one. Thus rank t²F(B)≤1, proving rank H(R,R)≤1. A symmetric scalar multiplication pencil of dimension s≥2 cannot have maximal rank at most one (two nonproportional rank-one symmetric forms have sum of rank two). This contradicts s≥2.

### 4.2 Proper nondegenerate hyperplane

If I is proper, the dimension bounds force equality everywhere: d=3r−1, n=a, c=j=0, m0=2s−2, dim I=h0+m0, dimY=dimI+1. In particular S=S0 and dimS=m0, so the pairing H(S,R) is injective on S.

Normalize a commutative unital product * on X via the I component of β, and write

    β(x,y)=B0(x*y)+f(x,y)v,

where v spans the one-dimensional nondegenerate complement. As in excess-five §4, the pulled-back G_X is invariant, f(e,X)=0, the multipliers preserve the two orthogonal summands, and nilpotence kills the action on the complement. Put U=U_e, t=Ue. Then U=L_t, U belongs to the centroid of *, and f(Ux,y)=0. Original multiplication is U(x*y). The semilinear map C:X→X representing H(x³,y) is

    C(x)=(x*x)*x+T(x),    U T(x)=0,    C(Ux)=U³C(x).

Also S=ker C, and injectivity of H(S,R)=G_X(S,C(X)) means S∩C(X)^perp=0.

We use a small associative quotient even though * need not be associative. The metric pairing of any associator with w is the difference of two f-products, by flatness:

    G_X((x*y)*z−x*(y*z),w)
      = G(v,v)[f(x,w)f(y,z)−f(x,y)f(z,w)].

Since f(Ux,−)=0, any associator with an argument in im U vanishes by nondegeneracy. The centroid identity therefore implies that every associator is killed by U. For any j≥1 the quotient B_j=X/ker U^j is consequently a commutative associative unital algebra (ker U^j is an ideal because U lies in the centroid).

If U=0, H(R,R)=0 by H(x³,y³)=G_X(C(x),U² C(y)), contrary to s>0. Otherwise let q be the nilpotence index of U and j=ceil(q/3). By the intertwining identity, im U^j⊂S. The pairing with C(X) is injective on this image; by self-adjointness, its rank equals rank U^j C. Thus

    rank U^j C=rank U^j.

But U^j T=0, so under the isomorphism B_j→im U^j given by U^j, this says that Frobenius on the associative algebra B_j is surjective. A surjective semilinear endomorphism over the perfect field Ω is injective; hence B_j is reduced (a nilpotent has a nonzero power of cube zero). The class of t is nilpotent, so t∈ker U^j. Thus U^{j+1}e=0 and, by the centroid identity, U^{j+1}=0. It follows that q≤ceil(q/3)+1, which forces q≤2. Then U²=0 and H(R,R)=0, again a contradiction.

Both cases have been excluded. The theorem follows. The associative-quotient argument is reusable when a larger complement is killed by a high power of U: once U^j kills its f-correction and all associators, injectivity on im U^j forces Frobenius surjectivity on X/ker U^j. Quantified pairing deficiency can instead bound the cube kernel in that quotient.