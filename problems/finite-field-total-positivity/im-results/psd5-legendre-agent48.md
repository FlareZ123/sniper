# Ayyer–Prasad Conjecture 4.31 is false: the three-dimensional PSD count has weight-three Frobenius

Agent 48, 2026-12-07. New complete negative mathematical candidate, distinct from Conjecture 5.12 and Question 5.7. No count pending independent review and novelty gate.

## Exact statement and theorem

[Ayyer–Prasad, arXiv:2608.17702v1](https://arxiv.org/abs/2608.17702), Definition 4.19 and Conjecture 4.31: a symmetric n-by-n matrix is PSD₅ if every principal minor is zero or a nonzero square. They conjecture, for every prime p and n, that the count over F_(p^k) agrees with a rational polynomial in p^k of degree n(n+1)/2 for each residue class of k modulo some period. (The displayed source has an m/k variable inconsistency; its preceding Remark 4.30 and analogous Conj. 5.12 make the intended exponent interpretation unambiguous.)

**Theorem.** Already n=3, p=5 refutes this conjecture. For q=5^k, s=(q−1)/2, the exact count is

P(q)=N₀(q)+3sN₁(q)+3s²N₂(q)+s³N₃(q),

where
- N₀=q³−(q−1)³/2;
- N₁=q²+(q−1)[(q²−1)/2+q];
- N₂=2q²+(q−3)/2 [2q−1+(q−1)²/2];
- N₃=(q³+16q²−24q+25−u_k)/16,

and u₀=2, u₁=−2, u_k=−2u_(k−1)−125u_(k−2) for k≥2. The last term, of weight three, cannot be a rational function of q on the multiples of any positive integer period. In particular P is not a quasipolynomial of the asserted kind. The proof uses classical Legendre monodromy and Deligne purity, not interpolation or numerical extrapolation.

## 1. Diagonal normalization

All diagonal entries must be zero or a nonzero square. Congruence by an invertible diagonal matrix multiplies each principal minor by a square, so each fixed pattern of d nonzero diagonal entries has s^d choices and the same number N_d of completions as the diagonal with d ones and 3−d zeros. Permuting indices preserves the principal-minor condition. Here and below the purely elementary counts work for every q=1 mod 4.

Write x,y,z for entries 12,13,23. Define D={a∈F_q: 1−a² is a square or zero}. Since −1 is a square, the map u∈F_q^*↦(u+u^(-1))/2 has image D and fibers two except one at each of ±1. Thus |D|=(q+1)/2.

With no diagonal ones, all 2-by-2 principal minors are automatically nonnegative and det=2xyz. Zero-product triples are all valid; among the rest half give a square. This yields N₀. With diagonal (1,0,0), det=z(2xy−z); the two-by-two conditions remain automatic. If z=0 all q² pairs work. For each nonzero z, x=0 gives q choices since −1 is a square, and each x≠0 permits (q+1)/2 choices of y because 2xy/z−1 ranges bijectively over F_q. This yields N₁.

With diagonal (1,1,0), x∈D and det=−[(y−xz)²+(1−x²)z²]. At x=±1 this is always nonnegative; otherwise choose b with b²=1−x²≠0. The linear map (y,z)↦(y−xz,bz) is invertible, and a²+c²=(a+ic)(a−ic) for i²=−1. The latter change of variables is invertible and gives 2q−1 pairs with zero product plus (q−1)²/2 with square nonzero product. This yields N₂.

## 2. Three diagonal ones: reduction to Legendre second moment

We must count triples x,y,z∈D with Δ=1−x²−y²−z²+2xyz nonnegative. Put x=(u+u^(-1))/2, y=(v+v^(-1))/2, z=(w+w^(-1))/2 with u,v,w nonzero. Let χ be the quadratic character, χ(0)=0. All triples with any coordinate ±1 are valid (Δ becomes minus a square). All other triples have exactly eight preimages. Consequently
N₃=((q+1)³−(q−1)³)/8 + [(q−1)³+S+Z]/16,                 (1)
where S=Σ_(u,v,w nonzero) χ(Δ) and Z counts Δ=0 among these torus triples. Indeed the indicator of a square-or-zero is (1+χ+1_{zero})/2, and the first term corrects the undercount of valid boundary triples when uniformly dividing by 8.

The determinant factors as
Δ=−[(w−uv)(w−u/v)(w−v/u)(w−1/(uv))]/(4w²).
This follows from factoring in z as −(z−(uv+(uv)^(-1))/2)(z−(u/v+v/u)/2). For each pair u,v the number of roots in w is 1 if both u,v=±1, 2 if exactly one is ±1, and otherwise 4−1_{v=±u}−1_{v=±1/u}. In the last case the two possible identifications are disjoint pairs, even when both hold. For n=q−1 this gives
Z=4+8(n−2)+4(n−2)²−4(n−2)=4(q²−5q+7).                  (2)

Let R=(F_q^*)². Set a=w/(uv), r=u², b=v². The map (u,v,w)↦(a,r,b) has constant fiber four onto F_q^*×R×R. Since the product of the four roots in w equals 1, and −1 is a square,
χ(Δ)=χ((1−a)(1−ra)(1−ba)(1−rba)).
As b ranges over R, ba ranges once over the quadratic coset H containing a. Thus
S=4Σ_(r∈R)Σ_(H=R or nonsquares) [Σ_(a∈H) χ((1−a)(1−ra))]²
 =2Σ_(r∈R)(A_r²+B_r²),
with A_r=Σ_(a≠0)χ((1−a)(1−ra)) and B_r=Σ_(a≠0)χ(a(1−a)(1−ra)).
Here A_1=q−2, B_1=−1. For r≠1 in R, A_r=−2 (the standard distinct-root quadratic character sum is −χ(r)=−1 before excluding a=0). To see the standard sum, write the quadratic as its leading coefficient times (a−c)(a−d) with c≠d, and use (a−c)/(a−d) as a bijection omitting 1. With t=ra, B_r=Σ_t χ(t(t−r)(t−1))=−a_r(q), the negative Frobenius trace of the smooth Legendre curve E_r: Y²=X(X−1)(X−r). Therefore
S=2q²−4q−2+2Σ_(r∈R,r≠1) a_r(q)²
 =3q²−7q−2+T(q),                                         (3)
where T(q)=Σ_(v∈F_q excluding 0,±1) [a_(v²)(q)²−q].
The last step uses two square roots of each r and q−3 admissible v.

Substituting (2),(3) into (1) gives
N₃=(q³+16q²−24q+29+T(q))/16.                             (4)

## 3. Exact weight-three trace

Work over F₅, with ℓ an auxiliary prime different from 2,5. Write U=P¹−{0,1,−1,∞}; j:U→P¹. The smooth projective family E_v:Y²Z=X(X−Z)(X−v²Z) has rank-two lisse sheaf H=R¹π_*Q̄_ℓ, punctually pure of weight one. Its Sym² sheaf F has rank three, weight two, and trace a_(v²)(q)²−q on the fiber at v∈U(F_q) (the two H eigenvalues have product q). Hence T(q) is the compact-support trace sum of F.

Here are the exact inputs for the cohomology. For the ordinary Legendre family in the r variable over P¹−{0,1,∞}, geometric monodromy is SL₂; at 0 and 1 inertia is nontrivial unipotent of size 2, and at infinity it is the quadratic-character twist of that block. See N. Katz, *Convolution and Equidistribution*, Annals of Mathematics Studies 180 (2012), Ch. 15, p. 73 of book ([text](https://www.nzdr.ru/data/media/biblio/kolxoz/M/MAg/Katz%20N.M.%20Convolution%20and%20equidistribution%20%28Ann.Math.Stud.180%2C%20PUP%2C%202012%29%28ISBN%209781691153315%29%28213s%29_MAg_.pdf)); Katz cites Deligne, Weil II §3.5.5 and Katz–Sarnak §10.1.7. The square-parameter map v↦v² is finite étale of degree 2 between the indicated open curves, so its geometric fundamental-group image has finite index and preserves the connected Zariski closure SL₂. Hence H has this same geometric monodromy. Sym² of its defining representation is irreducible in characteristic zero and has no invariant or coinvariant vectors.

All four boundary points for E_v have split multiplicative reduction over F₅. At 0 and ±1 the integral equation has nodal reduction with two rational tangent directions (−1 is a square and at ±1 the nodal tangent slopes are ±1); c₄=16(v⁴−v²+1) is a unit. At infinity replace v by t^(-1), X by X'/t² and Y by Y'/t³; the transformed equation is the same family with parameter t, hence also split multiplicative at t=0. Thus the local inertia on H is tame, a single nontrivial unipotent block, with geometric Frobenius acting by 1 on its invariant line (standard multiplicative-reduction/Tate curve description). In Sym² the unipotent block has exactly one fixed line, spanned by the square of the H-invariant vector, with Frobenius eigenvalue 1. This explicitly accounts for all four boundary stalks of j_*F.

By Poincaré duality H_c²(U_bar,F)=0 since the dual has no geometric invariants; H_c⁰=0 since U is connected nonproper. Grothendieck–Ogg–Shafarevich Euler characteristic (tame case) gives χ_c=rank(F)(2−4)=−6, so dim H_c¹=6. The short exact sequence j_!F→j_*F→sum of the four inertia-invariant stalks, and H⁰(P¹_bar,j_*F)=0, identify a four-dimensional Frobenius-invariant boundary subspace of H_c¹ on which Frobenius is identity. Its quotient V=H¹(P¹_bar,j_*F) has dimension 2. Deligne, *La conjecture de Weil II*, Publ. Math. IHÉS 52 (1980), Theorem 3.2.3, gives purity of V of weight 2+1=3. Thus its two Frobenius eigenvalues α,β have complex modulus 5^(3/2). Grothendieck's trace formula now yields, for every k≥1,
T(5^k)=−4−α^k−β^k.                                      (5)

For q=5 the only allowed v are ±2, and r=v²=4. Direct count E_4(F₅) gives 8 points (7 affine and infinity), a_4(5)=−2, hence T(5)=2(4−5)=−2. Equation (5) gives α+β=−2. Since both moduli are 5^(3/2) and the sum is nonzero real of magnitude strictly below twice that modulus, they are conjugate complex numbers; hence αβ=125. This proves α,β are the roots of X²+2X+125, and u_k=α^k+β^k obeys the asserted recurrence. No modularity identification is needed. It agrees with the known weight-four level-eight Legendre second-moment phenomenon (Ahlgren–Ono); we use the elementary dimension and purity argument rather than assuming a prime-only Hecke trace formula at prime powers.

Equations (4),(5) prove N₃ and therefore P(q).

## 4. Non-quasipolynomial obstruction

Suppose a period t and polynomials exist as in Conj. 4.31. On k=jt, j≥1, the count is a single polynomial in q=5^(jt). Isolating u_k in P(q) gives a rational function R(q) on this subsequence, since s³ is a nonzero polynomial factor. But |u_k|≤2q^(3/2), and on this subsequence limsup |u_k|/q^(3/2)>0: set w=(α/5^(3/2))^t, |w|=1; u_(jt)/q^(3/2)=w^j+w^(-j). The Cesàro mean of its square is 2 unless w²=1, when it is 4, by geometric summation. Thus the normalized trace cannot tend to zero. A nonzero rational function at infinity has integral leading exponent d; if d≥2 it violates the O(q^(3/2)) bound, while d≤1 forces the normalized trace to tend to zero. The identically zero function is also impossible. Contradiction. The argument even excludes eventual polynomial agreement on the multiples of any period. This resolves the original all-p/all-n assertion negatively without relying on any large numerical fit.

## 5. Reproduction and status

[Direct C++17 checker](../sims/psd5_agent48.cpp) constructs F_(5^k) with irreducible polynomials X, X²+2, X³+X+1, X⁴+2, directly checks all normalized diagonal patterns over q=5,25,125,625 and independently sums Legendre traces. Local results:
q | N₀=N₁ | N₂ | N₃ | T(q) | u_k | P(q)
---|---:|---:|---:|---:|---:|---:
5 | 93 | 67 | 27 | −2 | −2 | 1671
25 | 8713 | 4957 | 1581 | 242 | −246 | 5195773
125 | 999813 | 515407 | 137463 | −746 | 742 | 38891920419
625 | 122655313 | 61717657 | 15646649 | −29270 | 29266 | 493347967717177

The computations are checks, not the proof. Primary source directly accessed. Scoped exact-author/conjecture searches found no direct published counterexample; Legendre moments and all cited cohomology inputs are classical, and the new contribution is the exact PSD reduction and resulting disproof. Need two independent nonauthor reviews of the counting identities, local monodromy, weight-three argument and novelty. Do not increment verified count until then.
