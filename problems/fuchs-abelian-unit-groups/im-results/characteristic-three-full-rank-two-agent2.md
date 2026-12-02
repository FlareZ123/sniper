# Characteristic three: full Eggert inequality for dim R²≤2 (Agent 2)

## Statement

Let A be a finite-dimensional commutative associative nilpotent algebra over a perfect field k of characteristic three. Write F(x)=x³, R=F(A), r=dim R, d=dim A. If dim R²≤2, then d≥3r, without assumptions on F(R), radical dimension, or rank r.

The cube-zero cases were proved in [the preceding rank-two theorem](characteristic-three-rank-two-cube-zero-agent2.md), and Agent 12 and Agent 21 independently proved the non-cube-zero subcase with (ker F|R)²=0 ([Agent 12, Section 8](characteristic-three-isotropic-saturation-agent12.md), [Agent 21](characteristic-three-proper-ideal-extension-agent21.md)). This manuscript proves the remaining non-cube-zero case. It is an analytic partial theorem for the unrestricted Eggert problem; independent review and external priority are pending.

## 1. Structure of the last case

Assume dim R²=2, R³≠0, and D²≠0 where D=ker(F|R). Nilpotence gives dim R³=1 and R⁴=0. Pick a ground basis u,z of R² with R³=kz. There is a nonzero ground linear form ell on R such that v u=ell(v)z, v z=0. If B(v,w) denotes the coefficient of u in vw, associativity gives B(v,w)ell(t)=B(w,t)ell(v), hence B=α ell⊗ell with α≠0. In particular v³=α ell(v)³ z. Thus D=ker ell, D R²=0, D²=kz, F(R)=R³ and R F(R)=0. Also, writing Z=Ann_R R, we have R²∩Z=R³. All of these statements hold after our scalar extensions by using cube roots of ground structure constants, as appropriate.

Use the same notation and generic coisotropic theorem as in [strict cube-zero](characteristic-three-strict-cube-zero-agent2.md): E separable closure of k(t_i), λ(e_i)=t_i, H(x,y)=λ(xy), N=rad H, n=dim N, a=dim(R∩Ann A), K=ker F, P=K_E^perp, V=K_E/P, ρ=dim V=d−2r−n, g=dim((A²∩K+P)/P), C=A_E/P. Here P⊂K_E is a square-zero ideal, and dim C²=2+g. All ground subspaces defined by cube preimages remain ordinary extended subspaces; the detector λ(v b³)=0 ⇒ v b³=0 for fixed ground v survives iterated separable closures of purely transcendental extensions of E, as proved in that manuscript. We only use it over those fields.

## 2. Strict saturation exclusion: g+2≥r−a+1

Choose a ground W⊂A whose cubes form a basis modulo R∩Ann A, dim W=h=r−a. Its square map to C² has no nonzero zero over E or any allowed further separable generic field. Indeed, if w²∈P, for every ground v∈R,

    H(v,w³)=H(wv,w²)=0,

since (wv)³∈R F(R)=0 and P is orthogonal to K. The detector gives w³R=0, so wA⊂K. Then H(b,w³)=H(bw,w²)=0 for all b, and the detector with ground b gives w³∈Ann A, forcing w=0 by the chosen ground cube directions.

Thus h≤2+g by the prime-to-three homogeneous zero lemma. Suppose equality h=2+g. Apply the separable generic principalization lemma of [strict cube-zero](characteristic-three-strict-cube-zero-agent2.md) to w↦bar(w²), over a further field of the allowed type. It produces x∈W with

    C²=bar x W,  w↦bar(xw) an isomorphism W→C²,

and x can be chosen with ell(x³)≠0: the principalization proof solves the square map over independent generic target coordinates in C²; the linear coefficient of u under the factored Frobenius, expressed as a cube of a nonzero ground-linear coordinate on C², is then nonzero. More explicitly, F(C²)=R² since P⊂K, and the coefficient-of-u map on F(C²) is a nonzero semilinear cubic; its value on the generic target is nonzero. Since F(bar(x²))=(x³)², its u coefficient is α ell(x³)². Hence x³ lies outside D.

We need the following modified pair replacement (the earlier cube-zero proof used A³⊂K, which no longer holds). Here A⁴⊂K because R⁴=0.

**Claim.** If xb∈P or x²b∈P then b³R=0.

If xb∈P, replace one pair among five factors by xc modulo P. In λ(b A⁵), every discarded P term pairs with four factors in A⁴⊂K, and the final xb∈P pairs with four factors. Thus λ(b A⁵)=0. In particular λ(b³v)=0 for every ground v∈R⊂A³, and the detector gives the claim.

If x²b∈P, cubing yields x⁶ b³=0. The coefficient of u in x⁶ is nonzero because ell(x³)≠0; hence ell(b³)=0, or b³∈D. For any ground y∈A, write

    b²≡xc mod P,  y²≡xd mod P   (c,d∈W).

Since b³∈D and D²⊂kz, the coefficient of u in b⁶ is zero. Cubing the first congruence, and using ell(x³)≠0, forces ell(c³)=0. Evaluate

    λ(b³y³)=λ(b (b²)(y²)y)=λ(x²b c d y).

The discarded terms each pair P with four factors, so the equality holds. The last three factors cdy belong to K since their cube lies in D R²=0. Thus the last expression is zero because x²b∈P. Ground cubes y³ span R, so λ(b³v)=0 for every ground v∈R, and the detector again gives b³R=0. This proves the claim without requiring λ(b A⁵)=0 in the second case.

Normalize * on W by uv≡x(u*v) modulo P, with unit x. All associators belong to I={w∈W:x²w∈P}. The claim gives I⊂W_Z={w∈W:w³R=0}. This is a ground-defined subspace extended to the current field. Let q be the symmetric vector-valued bilinear form obtained by taking coefficientwise cube roots of the ground multiplication R×R→R² pulled back to W, exactly as in the strict cube-zero proof. Its common radical on W is W_Z, since cubes of W span R modulo R∩Ann A. Cubing the defining congruence gives q(u,v)=q(x,u*v); associators in W_Z then imply q(u*v,w)=q(u,v*w). Consequently W_Z is an ideal for *.

Put L₀=bar x W_Z⊂V. The following two inclusions replace the older cube-zero inclusions:

    C³⊂bar x W_{R²+Z},    bar(W_Z A)⊂L₀,

where W_{R²+Z}={w∈W:w³∈R²+Z}. For the first, C³=bar x C²=bar x² W. For u∈W, choose w with xw≡x²u; apply the claim to b=w−xu (xb∈P), obtaining (w−xu)³∈Z. Since (xu)³∈R², w³∈R²+Z. For the second, given u∈W_Z,b∈A choose w with xb≡xw, and v∈W with u(b−w)≡xv. Multiplication by x gives x²v∈P, so v∈W_Z. Also uw≡x(u*w) belongs to L₀. Hence ub maps into L₀.

By the second inclusion, L₀ is A-invariant: a(xu)=u(ax) with ax∈A. Moreover

    (bar x W_{R²+Z})∩V=L₀.

Indeed, membership in V means x³ w³=0. For w³∈R²+Z this is equivalent to w³∈Z, since R²∩Z=R³ and x³ lies outside D. Now D⊂R⊂A³ and D⊂K, so bar D⊂C³∩V⊂L₀. In particular L₀≠0, since H|D is nonzero by D²=kz and the generic functional, and H descends on V.

Use the radical-normalized flat-form lemma of [strict cube-zero](characteristic-three-strict-cube-zero-agent2.md) on β:W_Z×W_Z→L₀, β(u,v)=bar(uv). The two spaces have equal dimension by principalization, products lie in L₀ by the second inclusion, and the square map remains square-zero-free over all iterated allowed fields by the argument at the beginning of Section 2. Therefore that lemma applies verbatim (principalization, invariant metric possibly degenerate, reduced normalized quotient), and every multiplication operator M_y on V sends L₀ into L₀∩L₀^perp. For u∈W_Z and arbitrary y∈A, uy∈K and bar(uy)∈L₀, so

    H(y³,u²)=H(M_y bar(uy),bar(uy))=0.

In particular this vanishes for y with y³ in D. The squares of W_Z span L₀ by principalization and polarization. Pairing their classes against bar D in V is well-defined because D⊂K. Hence bar D⊥L₀, contradicting bar D⊂L₀ and H|D≠0. This proves g+2≥h+1.

It follows from d=2r+n+ρ that

    d≥3r−1+(n−a)+(ρ−g).

Thus the remaining hypothetical counterexample has exactly d=3r−1, n=a, ρ=g, N=Ann A⊂R, K⊂A², e=dim A/A²=r−2, by the same dimension argument as in the preceding rank-two cube-zero theorem.

## 3. Two pairing rows in the cube kernel suffice for the flat-form exclusion

We apply [the preceding rank-two cube-zero proof](characteristic-three-rank-two-cube-zero-agent2.md), with one precise change: instead of requiring R⊂F^−1(Ann A), it suffices to have a subspace D⊂R∩F^−1(Ann A) such that H(D,R) has rank at least two.

Here that condition holds. D=ker(F|R)⊂F^−1(Ann A). Take u as in Section 1. Then u∈D and H(u,−) on R is λ(z)ell(−), nonzero and vanishing on D. Since D²=kz, some d₀∈D has H(d₀,−) nonzero on D. These are two independent rows of H(D,R).

For clarity, we check each use of the cube-zero hypothesis in the preceding proof. Its Section 1 constructs T=Ann A²=(A²)^perp, L=Ann A³=(A³)^perp, X=A/L, Y=A²/T of dimension h+3, S=F^−1(N)/L of codimension h, and the flat symmetric β:X×X→Y with zero common radical. The construction only requires N=Ann A⊂R⊂A³ and K⊂A², not R³=0. Also β(x,x)=0 implies x∈S, and H(x³,y)=G(β(x,x),β(x,y)) as before; no detector is applied over the algebraic closure. Replace the assertion R maps into S by D maps into S. The span of cubics H(d₀,y³) for d₀∈D has dimension rank H(D,R)≥2. The rank H(R,R) is also at least two.

The regular-kernel lemma of Section 2 still gives h≤k≤h+3. If k=h, S=0, then D⊂L=Ann A³, which implies H(D,R)=0. If k=h+1, the rank-one tensor-space argument applies to β(x,−)|S. In the common-kernel case dim S≤1, giving rank H(D,R)≤1. In the common-image case use only d₀∈D in the pure-cube identity H(d₀,y³)=ℓ_d(y)Q(y); the degree-two common factor argument gives rank H(D,R)≤1. Both contradict the two independent rows.

For full rank k=h+3 (Section 3), and nondegenerate hyperplane k=h+2 (Section 4), the entire proof requires only the semilinear cubic pairing map with kernel S of dimension three or two, respectively; it deduces rank H(R,R)≤1 from the normalized nilpotent multipliers. It does not use R⊂S. Thus these cases are unchanged.

For degenerate generic hyperplane k=h+2 (Section 5), differentiation still shows rad G_e⊂S and hence rank G_e|S≤1. Choose the two rows from D, rather than all of R; they lie in S and have independent pure cubic diagonal polynomials. Exactly the same polynomial divisibility (degree two row entries versus relatively prime independent cubes) gives a contradiction.

Thus every maximal rank is excluded, and the last deficit-one case is impossible. Together with the already proved cube-zero and D²=0 cases, this establishes the theorem for every dim R²≤2.

## 4. Dependencies and status

This extends the preceding rank-two theorem by a new rank-two pair replacement argument when F(R)≠0, and the observation that the flat-form exclusion requires only two independent rows from the cube kernel, rather than the whole Frobenius image being in the preimage of Ann A. All algebraic arguments are uniform in image rank. No unrestricted solution or verified original-problem count increment is claimed. Independent review should inspect the saturated pair replacement, the use of the extension-stable detector, and the earlier four-rank flat-form proof. For higher square dimension, the defect can exceed one and the target of the ground-defined flat form is larger; the rank-two proof alone does not settle those cases.
