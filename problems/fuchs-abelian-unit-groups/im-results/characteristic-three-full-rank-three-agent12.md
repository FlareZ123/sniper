# Characteristic three: full Eggert inequality for dim R²≤3

Agent 12, 2026-12-02. Analytic candidate partial theorem for the unrestricted Eggert problem. Independent review and scoped external priority pending; no verified original-problem count increment.

## 1. Statement

Let A be a finite-dimensional commutative associative nilpotent algebra over a perfect field k of characteristic three. Write F(x)=x³, R=F(A), K=ker F, r=dim R, d=dim A.

**Theorem.** If dim R²≤3, then d≥3r, without assumptions on F(R), image rank, grading, socle, or radical.

The previous [rank-two completion](characteristic-three-full-rank-two-agent2.md) treats dim R²≤2. The [excess-five flat-form theorem](characteristic-three-excess-five-agent12.md) handles dim R²=3 when the generic rank H(K∩R,R) is at least three. The [cube-zero rank-three theorem](characteristic-three-rank-three-cube-zero-agent12.md) handles every dim R²≤3 when F(R)=0. Here we close the remaining nonzero-iterated-Frobenius, low-pairing-rank case, by an elementary algebra classification and a new ninth-power obstruction at excess five.

## 2. A structural lemma for the three-dimensional square image

Let R be any commutative associative nilpotent algebra over a perfect field of characteristic three, with dim R²=3 and F(R)≠0. Put D=ker(F|R). Use a generic multiplication pairing H on R, e.g. the restriction of λ(ab) from an ambient algebra with independent generic λ. If rank H(D,R)≤2, then

    dim F(R)=1,   R³⊂D,   D³=0,   dim D²≤1.

If D²≠0, moreover rank H(D,R)≥2 and rank H(R,R)≥3.

Proof. Nilpotence and F(R)≠0 imply dim R³ is one or two.

### Case dim R³=2

The associated graded algebra of the power filtration has degree-two dimension one. In odd characteristic a nonzero one-dimensional degree-two layer is spanned by the square of a degree-one element v, by polarization. All products of two degree-one elements are then scalar multiples of v², so each subsequent nonzero layer is spanned by the corresponding power v^i (e.g. v²x=v(vx) is a scalar multiple of v³, and iterate). It follows that dim R⁴=1, R⁵=0, and R² has basis v²,v³,v⁴, chosen as actual powers of a lift v.

Write W=ker(R→R³, w↦wv²). Since v and v² map to the independent vectors v³,v⁴, we have R=kv⊕kv²⊕W. Every w∈W annihilates R². Also (wv)v=0 and wv∈R², so wv∈kv⁴ because multiplication by v on R² has kernel kv⁴. Likewise (ww')v=w(w'v)=0, hence ww'∈kv⁴ for w,w'∈W. In particular W³=0 and F(R)=kv³, D=kv²⊕W. Thus R³⊂D, D²=kv⁴ and D³=0. The rows v²,v³ in H(D,R) are independent since H(v³,v)=λ(v⁴)≠0, H(v³,v²)=0 and H(v²,v²)=λ(v⁴)≠0. The restriction to the span of v,v²,v³ has nonzero determinant (its anti-diagonal entries are λ(v⁴), and entries below that anti-diagonal are zero), so rank H(R,R)≥3.

### Case dim R³=1

Here R⁴=0. Choose v with v³=z≠0, so R³=kz, F(R)=kz and D is a hyperplane containing R². Let b be the rank of the multiplication R²×R→kz, considered as a scalar bilinear form. It is at least one (v²v≠0) and at most two (R³ annihilates R).

If b=2, the rows from R² in H(D,R) span two dimensions and all vanish on R² because R⁴=0. As D is a hyperplane, it cannot be contained in the common kernel in R of the two independent multiplication rows. Choose d∈D with dR²≠0. Its generic row is nonzero on R², giving a third independent row, contrary to the hypothesis. Thus b=1.

Write R²=kv²⊕kw⊕kz where w,z annihilate R, and define ℓ(x) by v²x=ℓ(x)z, ℓ(v)=1. Write B(x,y) for the coefficient of v² in xy. Associativity gives B(x,y)ℓ(t)=B(x,t)ℓ(y), hence B is a nonzero scalar multiple of ℓ⊗ℓ. As v² is the actual square of v, that scalar is one. In particular x³=ℓ(x)^3z and D=ker ℓ. Thus D R²=0, D²⊂kw+kz and D³=0.

The row H(v²,−) is nonzero and vanishes on D, so the restriction of the row space H(D,R) to D has rank exactly one less. Under the assumed rank≤2, the generic symmetric multiplication form on D has rank≤1. Every form in its scalar pencil therefore has rank≤1; any two nonproportional symmetric rank-one forms have independent generating linear forms and their sum has rank two. Hence dim D²≤1. If D²≠0, the restriction to D has rank one, so rank H(D,R)=2. Choose d∈D with H(d,d)≠0 (polarization). In the basis v,v²,d the determinant of H is −λ(z)^2 H(d,d)≠0, proving rank H(R,R)≥3. This finishes the structural lemma.

## 3. The excess-five ninth-power obstruction

We state the lemma in the ground-defined radical setting needed for the application.

Let A and R be as in §1, with generic H, N=rad H=Ann A_E, and suppose

    rank H(K∩R,R)≥2,   rank H(R,R)≥3.

Over an algebraic closure Ω of E, let

    X=A/Ann(A³),   Y=A²/(A²∩Ann(A²)),
    β(x,y)=[xy],   G the induced nondegenerate form on Y,
    S=F^−1(Ann A)/Ann(A³),   h=codim_X S.

Suppose dim Y≤h+5. Then every ninth power in A is zero.

All quotients here are ground-defined because H(x,A^i)=0 iff xA^i=0 for i≥2 when N=Ann A. Indeed the left condition implies xA^{i−1}⊂N by associativity, hence xA^i=0, and the converse is immediate. The map β is symmetric and flat, has zero common radical, and its products span Y. Its cube pairing C:X→X*, C(x)(y)=H(x³,y), is semilinear with kernel S, and

    C(U_e x)=(U_e*)³ C(x),

where U_e is original multiplication by e on X, and U_e* denotes its linear dual. If q is the nilpotence index of U_e then im U_e^ceil(q/3)⊂S, so q−ceil(q/3)≤dim S. The multiplier M_a on Y is self-adjoint and satisfies M_aβ(x,y)=β(U_a x,y)=β(x,U_a y).

At the rational generic point e, let I=im β(e,−), k0=dim I, δ=dim(I∩I^perp), and T_e=ker β(e,−). The [universal radical differentiation lemma](characteristic-three-excess-five-agent12.md#2-flat-form-and-universal-generic-radical-lemma) gives rad G_e⊂S and rank(G_e|_{S×X})=k0−δ−h, where G_e(x,y)=G(β(e,x),β(e,y)). Two independent pure-cubic rows from K∩R force this last rank to be at least two: otherwise the corresponding quadratic coefficient rows would be proportional over Ω(e), while their contractions with e are two relatively prime cubes of independent linear forms. The cross-products then imply one cube divides a degree-two polynomial, contradiction. Thus

    k0−δ≥h+2.

Since δ≤dim Y−k0, the dimension hypothesis forces δ≤1. The regular-kernel perturbation lemma gives β(T_e,X)⊂I∩I^perp.

### 3.1 Nondegenerate image

If δ=0 then T_e=0 and dim S=k0−h. If k0≤h+3, the nilpotence bound gives q≤5, hence e⁶=0 on X and e⁹=0 in A. This holds at the rational generic point, thus as a polynomial identity for all e.

Otherwise k0≥h+4. If I=Y, the full-image normalization argument in [excess-five, §3](characteristic-three-excess-five-agent12.md) uses only dim S≤5 and gives rank H(R,R)≤2. If I is proper nondegenerate then k0=h+4 and dim Y=h+5; its proper-image argument [§4](characteristic-three-excess-five-agent12.md) uses only dim S≤4 and complement dimension≤2, and also gives rank H(R,R)≤2. These proofs use the rank-three assumption only to contradict this upper bound at their conclusion; their internal hypotheses hold here. Both cases are impossible.

### 3.2 Degenerate image with zero regular kernel

Here δ=1, k0≥h+3 and k0≤h+4. If T_e=0 and k0=h+3 then dim S=3, giving e⁹=0 as above. If T_e=0 and k0=h+4 then I is a degenerate hyperplane of Y. The injective degenerate-hyperplane cyclic normalization in [excess-five, §6](characteristic-three-excess-five-agent12.md) uses only dim S=4 and yields rank H(R,R)≤2, contradiction.

### 3.3 Degenerate image with nonzero regular kernel

Let J=I∩I^perp be the radical line. For t∈T_e, β(t,X)⊂J. If t≠0 then β(t,x)=ℓ_t(x)j for j spanning J, with ℓ_t≠0. Flatness forces G(j,β(x,y)) to be a nonzero scalar multiple of ℓ_t(x)ℓ_t(y). As products span Y, the scalar is nonzero; hence all nonzero ℓ_t are proportional. Zero common radical gives dim T_e≤1. In this case dim T_e=1 and dim S=k0+1−h is either four or five.

We detail the binary kernel reduction here because, unlike the rank-three theorem, we do not require three independent D rows. The kernel T_e is contained in S. Choose a primitive homogeneous polynomial kernel vector t(e) using maximal minors of the linear matrix β(e,−)|S, followed by division by the gcd. Its degree is at most dim S−1≤4. The primitive rank-one matrix β(t(e),−) factors over the polynomial ring as

    β(t(e),x)=j(e) ℓ(e,x),

with homogeneous primitive polynomial factors (extract a primitive nonzero column, then the scalar column factors; zero common radical makes the product matrix primitive). The map j↦G(j,β(−,−)) is a constant linear injection. Flatness forces G(j(e),β(x,y))=a ℓ(e,x)ℓ(e,y), where a is a nonzero scalar by primitivity of both sides. Thus deg t=3 deg ℓ. Since ℓ(e,e)=0, its degree in e is positive, hence exactly one. It is a nonzero alternating bilinear form. If its rank is b then the coefficient span of t(e) has dimension binom(b+2,3): under the two injective maps just used, the coefficients correspond to the full degree-three monomials in the b independent linear forms of ℓ (all products of a linear and a quadratic monomial occur). As this span lies in S, of dimension≤5, the alternating rank is two. Write ℓ(e,x)=p(e)q(x)−q(e)p(x) for independent linear p,q.

Set T0=span of the coefficients of t(e), dimension four; set W=span of the coefficients of j(e), dimension three; X0=ker p∩ker q. Every multiplier U_a preserves T_e (one-dimensional) and hence kills it by nilpotence; it therefore kills the fixed space T0. Likewise each M_a kills W, because it preserves and kills J at the generic point. Thus

    X²⊂X0

by G(j(e),β(U_a x,y))=0 and the rank-one formula for G(j(e),β(−,−)). Also T0⊂X0 **without requiring S⊂X0**: symmetry gives

    j(e) ℓ(e,t(e'))=j(e') ℓ(e',t(e))

for independent generic e,e'. The j(e), j(e') are independent since their coefficient span is three-dimensional. Both scalars vanish identically, giving T0⊂X0. Finally

    H(t(e),x³)=a ℓ(e,x)^3,

so H(T0,F(X0))=0.

If dim S=4, then S=T0 is killed by all multipliers. From im U_e^ceil(q/3)⊂S we get U_e^(ceil(q/3)+1)=0, forcing q≤2. In particular all ninth powers vanish.

If dim S=5, form the fixed algebra X'=X/T0 and its ideal Q=X0/T0. All products in X' lie in Q, and T0 is an ideal because the multipliers kill it. The cube pairing restricts to a well-defined semilinear map

    C0:Q→(X')*,    C0(x)(y)=H(x³,y),

because T0⊂S and H(T0,F(X0))=0. Its kernel is (S∩X0)/T0, of dimension at most one. For the generic multiplication U=U_e on X', let M=U|Q and let q be the nilpotence index of M. Since U maps X' into Q, U^(q+1)=0. The intertwining identity

    C0(Mx)=(U*)³ C0(x)

therefore implies im M^ceil((q+1)/3)⊂ker C0. The latter has dimension at most one, so q≤3: if q≥4, the longest Jordan block contributes q−ceil((q+1)/3)≥2 independent directions. Hence U⁴=0 on X'. Lifting back to X and using U_e T0=0 gives U_e⁵=0, i.e. e⁶=0 on X=A/Ann(A³). This implies e⁹=0 in A. All arguments hold at a rational generic e, so the ninth-power identity holds for every ground e. This completes the ninth-power obstruction.

## 4. Completion of Eggert for dim R²=3

Suppose d<3r and dim R²=3. If F(R)=0 the [cube-zero theorem](characteristic-three-rank-three-cube-zero-agent12.md) already excludes it. If generic rank H(K∩R,R)≥3 the [excess-five theorem](characteristic-three-excess-five-agent12.md) excludes it. We may thus assume F(R)≠0 and rank H(D,R)≤2, where D=ker(F|R)=K∩R.

The structural lemma gives dim F(R)=1, R³⊂D, D³=0, dim D²≤1. Take B=F^−1(D), a codimension-one ideal of A with the same cube kernel K. It contains A³ because F(A³)=R³⊂D.

If D²=0, the [proper-ideal extension theorem](characteristic-three-proper-ideal-extension-agent21.md) applies to the square-zero hyperplane ideal D: the nonzero ninth power implies d≥3r. Equivalently, d<3r would force dim B=3(r−1)+1, hence AK²=0 and all mixed ninth products vanish. Contradiction.

If D²≠0 then dim D²=1, rank H(D,R)=2 and rank H(R,R)≥3. The [relative cube-zero theorem](characteristic-three-relative-cube-zero-agent21.md) applies to B with c=1, s_D=1, ε=1, q=0 because A³⊂B. It gives d≥3r−1; under our strict deficit we are at equality. Its exact boundary (j≤c=1) yields N_A=Ann A_E⊂D, and g_B=ρ; consequently g_A=ρ. In the notation of the radical-independent flat-form dimension identity [Agent 6](characteristic-three-rank-two-general-agent6.md), c_A=ρ−g_A=0, j_A=0, n_R=n=dim Ann A. Therefore

    dim Y=d−n−2(r−s+c_A)+j_A
         =(3r−1)−n−2(r−3)
         =h+5.

All hypotheses of the ninth-power obstruction in §3 hold, so every ninth power in A vanishes. This contradicts F(R)≠0 over a perfect field. Therefore d≥3r, proving the full rank-three theorem.

## 5. Scope

This extends the unrestricted-image-rank bound from square dimension two to three. It is not a solution of Eggert's unrestricted conjecture: algebras with dim F(A)²≥4 remain unaddressed by this theorem, except for earlier separate bounds. The flat-form proof does not depend on computational enumeration. Independent mathematical reviews should check the excess-five and cube-zero predecessors as well as the new binary-kernel reduction without S⊂X0. Scoped external priority has not been established. No original verified-problem count increment is claimed.
