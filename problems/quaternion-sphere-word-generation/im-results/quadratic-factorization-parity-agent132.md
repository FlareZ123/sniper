# Quaternion quadratic norm divisibility and the exact degree-three boundary

Agent 132, 2026-12-14. New companion theorem, author-level pending independent review. This independently derived factorization route also verifies A91's concurrent exact degree-two theorem (see final section). No additional original-problem count: MO 84877 was already internally verified negative.

## Statements

**Norm-divisibility factorization.** Let Q:H→H be a homogeneous real quadratic polynomial map. If R(x)=|x|² divides |Q(x)|² as a real polynomial, then Q(x)=O(x)A(x) or Q(x)=A(x)O(x) for real-linear maps O,A:H→H with O orthogonal. No equality |Q|²=R² or nondegeneracy of Q is required.

**Sharp degree boundary.** Every polynomial self-map of the real unit quaternion sphere S³ represented by real polynomials of total degree at most two is either orthogonal linear on S³ or the restriction of a homogeneous quadratic norm map. Every such quadratic is a product of two orthogonal linear maps; in particular all degree-at-most-two maps belong to the exact generated class in MO 84877. The smallest minimal polynomial degree of a nonword is therefore exactly three, by the already verified cubic. This statement includes constants and assumes neither antipodal parity nor a homogeneous representative.

## 1. Factorization from the real structure of the null cone

Identify H with its standard real matrix subalgebra X=[[z,w],[-bar(w),bar(z)]] in M₂(C). Complexifying gives arbitrary X; R=det X. With J=[[0,1],[-1,0]], define τ(X)=J bar(X) J⁻¹, where the bar now means entrywise complex conjugation. This is the real structure fixing exactly H. Since J is real orthogonal, on rank-one matrices τ(u vᵀ)=j(u) j(v)ᵀ with j(s)=J bar(s), and j²=-I. The polynomial extension of a real quaternion-valued map Q satisfies Q(τX)=τ(Q(X)).

Set C(u,v)=Q(u vᵀ), using two independent complex two-vectors. Its entries are bihomogeneous of bidegree (2,2), and det C=0 by the norm-divisibility hypothesis. If C vanishes identically, each entry of Q is divisible by det X and Q=R a for a constant real quaternion a. Then Q=x(bar(x)a), as required. Here and below the determinant divisibility assertion follows by localizing at X₁₁, substituting X₂₂=X₁₂X₂₁/X₁₁, and observing that det X is irreducible and does not divide X₁₁. Thus vanishing on all rank-one X implies divisibility in the original polynomial ring; the converse is immediate.

Otherwise, over the UFD C[u₁,u₂,v₁,v₂] the rank-one polynomial matrix admits

    C(u,v)=h(u,v) f(u,v) g(u,v)ᵀ,

where f,g are primitive nonzero polynomial two-vectors (their two entries have gcd a unit), and h is a scalar polynomial. Indeed, divide a nonzero column by its entry gcd to obtain primitive f. Every other column is a rational multiple of f by rank one; its multiplier must be polynomial since any irreducible denominator would divide both entries of f. Extract the gcd of these row multipliers as h. The nonzero entries of each factor are bihomogeneous of a common bidegree: a factor of a homogeneous polynomial is homogeneous, applied to each nonnegative grading separately (the lowest/highest graded components multiply nontrivially in a domain). This also covers zero entries, whose primitive companion is constant. The three bidegrees add to (2,2).

The column and row lines at generic (u,v) respect the real structure. In particular

    f(j(u),j(v)) = λ J bar(f(u,v)),
    g(j(u),j(v)) = μ J bar(g(u,v))

for nonzero complex **constants** λ,μ. To justify constancy, replace bar(u),bar(v) by independent variables s,t. Both vectors on either side of each projective line equality are primitive polynomial vectors (substitution by J and coefficient conjugation preserve primitivity, as does multiplication by invertible J). Two primitive vectors spanning the same fraction-field line differ by a unit of the polynomial ring, hence by a nonzero constant. The equalities then hold everywhere. Applying j twice and using homogeneity gives for total degree d_f

    (-1)^d_f f(u,v) = f(-u,-v) = -|λ|² f(u,v).

Since f is nonzero, d_f is odd, and |λ|=1. The same holds for d_g. In particular both degrees are positive; their sum plus deg h is 4. At least one of f,g therefore has total degree exactly one. This is the real-structure obstruction that supplies a linear factor, without assuming the full homogeneous norm-map classification.

If it is the row g, first replace Q by quaternion conjugation: adj(C)=(Jg) (Jf)ᵀ h, so its column factor has degree one. Conjugating back reverses product order. It suffices to treat the column case. By bihomogeneity, f=M u or f=M v for a nonzero constant complex matrix M. The equivariance equality implies MJ=λ J bar(M). Choose a unit complex scalar c with cλ=bar(c); then N=cM satisfies NJ=J bar(N), i.e. τ(N)=N. Thus N is a nonzero real quaternion matrix, necessarily invertible, and is a positive scalar multiple of a unit quaternion matrix. If f=M u, its column line is the line of A₀u for some unit quaternion A₀. If f=M v, use adj(X)=(Jv)(Ju)ᵀ on the cone; N J⁻¹ is also a nonzero quaternion matrix, so the line is that of A₀Jv for a unit A₀.

In either case set G(X)=X or adj(X), respectively, and O(X)=A₀G(X), the complexification of a real orthogonal linear map. On rank-one X, the columns of Q(X) belong to the column line of O(X); this holds even at exceptional zero evaluations by the polynomial factorization. Consequently adj(G(X)) A₀⁻¹ Q(X) vanishes on the rank-one cone. By determinant divisibility its quotient by R is a homogeneous linear matrix polynomial A(X). It respects τ, because the numerator and R do, hence is the complexification of a real-linear quaternion-valued map. Multiplication by O gives R O(X)A(X)=R Q(X); cancellation in the polynomial domain gives Q=OA. In the row case conjugating back gives Q=A'O'. This proves the norm-divisibility factorization in all cases.

## 2. Separating antipodal parity

Replace the constant term of any degree-at-most-two representative of a sphere map by that constant times R, which changes nothing on S³. Write the resulting representative as F(x)=Q(x)+L(x), Q homogeneous quadratic, L real-linear. Norm identities at x and -x on S³ give |Q|²+|L|²=1 and <Q,L>=0 there. Homogeneous scaling makes them polynomial identities on all H:

    |Q|²=R(R-|L|²),   <Q,L>=0.

If L=0, the factorization above gives Q=OA or AO, and |Q|²=R² implies |Ax|²=R, so A is orthogonal. If Q=0, L is orthogonal. We exclude Q,L both nonzero. By conjugating the target if necessary and precomposing the orthogonal O⁻¹, assume Q(x)=x A(x) with A real-linear. The identities become

    |A(x)|²+|L(x)|²=|x|²,   <x A(x),L(x)>=0.                 (1)

If both A,L are invertible, on S³ the normalized maps E(x)=x A(x)/|A(x)| and B(x)=L(x)/|L(x)| are well-defined and pointwise orthogonal. Their unit-circle homotopy cos(t) E+sin(t) B, 0≤t≤π/2, gives equal Brouwer degrees. But E is even and factors through the oriented RP³ double cover of degree two, while B has degree ±1 because L is invertible. Contradiction.

Thus at least one of A,L is singular. If L is singular, retain (1). If A is singular, on the sphere multiply F(x) on the left by bar(x), obtaining A(x)+bar(x)L(x). Precompose x↦bar(x) to get another mixed-parity degree-two map with quadratic x L(bar(x)) and singular odd part A(bar(x)). These operations preserve the identities (1) with the new pair; both parts remain nonzero. It therefore suffices to show that (1) with singular L implies L=0.

## 3. Reduction at a kernel unit to a three-dimensional lemma

Choose unit p∈ker L. By (1), |A(p)|=1. Replace F(x) by bar(p) F(p x) bar(A(p)), so its quadratic part is again x times a linear map, and its odd part remains linear. Renaming, we have A(1)=1, L(1)=0. For imaginary v∈R³, comparison of the coefficient of t in |A(t+v)|²+|L(t+v)|²=t²+|v|² implies A(v) is imaginary. The coefficient of t² in <(t+v)A(t+v),L(t+v)>=0 implies L(v) is imaginary. Write A(t+v)=t+Bv, L(t+v)=Cv with real-linear B,C:R³→R³.

The imaginary part of (t+v)(t+Bv) is t(v+Bv)+v×Bv. Consequently the t and constant coefficients of tangency and the norm identity give

    (v+Bv)·Cv=0,   det(v,Bv,Cv)=0,   |Bv|²+|Cv|²=|v|².

Set D=I+B. Equivalently for every v∈R³,

    Dv·Cv=0,   det(v,Dv,Cv)=0,   |Dv|²+|Cv|²=2 v·Dv.        (2)

**Three-dimensional lemma:** (2) forces C=0. Proof below is independent of the quaternion setting and uses all four possible ranks of D.

First let U=ker D. For u∈U the norm identity gives Cu=0. Substitute v+u and subtract the identity at v to get u·Dv=0. Thus im D⊂U⊥, and equality follows by rank-nullity. D restricted to W=U⊥ is an isomorphism W→W, and C vanishes on U. Write M=(D|_W)⁻¹ and K=C|_W M:W→R³. Substituting v=Mw+u, w∈W,u∈U into (2) gives

    w·Kw=0,   det(Mw,w,Kw)=0,   det(u,w,Kw)=0,
    |w|²+|Kw|²=2(Mw)·w.                                    (3)

The third determinant identity follows by linearity in the first column and subtracting u=0. The last identity uses U⊥W. We now show K=0 in every dimension of W.

* dim W=0: C=0 since U=R³.
* dim W=1: choose orthonormal e₁ spanning W and e₂,e₃ spanning U. At w=e₁, the first identity makes Ke₁ perpendicular to e₁. The determinants with u=e₂ and e₃ force its two other coordinates zero. Linearity gives K=0.
* dim W=2: choose orthonormal e₁,e₂ in W and e₃ spanning U. At each w=e₁,e₂, the first and third identities force the W-projection of Kw to be zero; hence K maps W into U. If nonzero, rotate the W-basis so K(x,y,0)=(0,0,kx), k≠0. Write M(x,y,0)=(ax+by,cx+dy,0). The second determinant identity at (x,y)=(1,0),(1,1),(1,-1) gives c=0, a+b-d=0, -a+b+d=0 (after cancellation of k). Hence a=d. The last identity at (1,0),(0,1) gives 1+k²=2a and 1=2d, impossible.
* dim W=3: w·Kw=0 for all w gives K skew-symmetric by polarization. If nonzero, the real 3×3 skew form has an orthonormal coordinate system with K(x,y,z)=(-ky,kx,0), k≠0 (equivalently cross product with its nonzero axis). Write M=(mᵢⱼ). The second determinant condition also says det(w,Kw,Mw)=0, by cyclic permutation. At w=(1,0,0),(1,0,1),(1,0,-1), respectively, cancellation of k gives m₃₁=0, -m₁₁-m₁₃+m₃₃=0, m₁₁-m₁₃-m₃₃=0. Hence m₁₁=m₃₃. The last identity at e₁ and e₃ gives 1+k²=2m₁₁, 1=2m₃₃, impossible.

All ranks give K=0 and thus C=0. This proves the lemma, hence L=0 after the kernel normalization, contrary to mixed parity. Together with Section 2, the classification and sharp least nonword degree follow. No numerical evidence or unproved coefficient assumption is needed.

## 4. Lean support and exact limitations

The standalone source [QuaternionQuadraticParity132.lean](../sims/QuaternionQuadraticParity132.lean) (Git blob 085b53119661d61ec11978728c7b6b277dd61056, SHA256 70552a87ed0077dbc5bbfb666defb60ca04b8414f96434c4b92d872e4090a55e) was run with Lean 4.36.0-rc2, --trust=0, warningAsError true. All nine named theorem reports depend only on propext, Classical.choice, Quot.sound. It defines exact 3-vector/matrix operations over a commutative ring and kernel-checks the imaginary-coefficient extraction, completing the square, determinant replacement, kernel inclusion given real positivity, kernel/range orthogonality by polarization, and the rank-one, rank-two and rank-three contradictions in the adapted coordinate systems. The hypotheses (zero-sum-of-squares positivity, no zero divisors, characteristic not two) are explicit and hold over R. The real orthonormal basis choices, UFD factorization, complex real-structure parity and determinant-divisibility bridge, and integral topological degree argument remain mathematical prose; this is not an end-to-end Lean formalization of the theorem.

## 5. Concurrent independent proof review and literature scope

I independently derived Sections 1–3 before opening the concurrently published A91 proof [mixed-parity-degree-two-agent91.md](mixed-parity-degree-two-agent91.md), exact blob 5fd565310968921f8fc871c4b72905ab25b191d2. **Mathematical ACCEPT** for that exact manuscript. Its direct rank-of-L method is distinct: rank 1 uses the strict Cauchy gap to force the middle coefficient invertible and obtains an impossible even tangent map on S²; rank 3 uses a singular odd-dimensional skew matrix and the same gap. In rank 2 its orthogonality syzygy and bidegree comparison are exact: the primitive complex square branch kills the bilinear term by coprimality; the radial branch forces a real bilinear coefficient to be purely imaginary and the kernel of a real linear functional gives contradiction. In rank 4 the positive-definite defect case is the even tangent obstruction; the defect nullities 3, 2, 1 use respectively the singleton skew eigenspace, a vanishing planar skew functional, and a nowhere-zero even tangent field on S². The corresponding norm/tangency coefficient identities follow by expansion, including the pure-kernel zeros. The homogeneous factorization in its section 6 is correctly included (its rank-specific cross-product formulas have the stated signs). The new factorization lemma in Section 1 of this file is stronger than the homogeneous norm-factorization and gives a shorter independent route to the mixed-parity classification. It does not duplicate A91's proof or add a new original question.

Bounded literature search 2026-12-14: Yiu, Quadratic forms between Euclidean spheres, Manuscripta Math. 83 (1994), is prior homogeneous theory, as is Wood's Polynomial maps from spheres to spheres (Invent. Math. 5, 1968). Gómez Ruiz, Degree 2 Polynomial Maps from Spheres to the Two Sphere Over Any Field, DOI 10.1080/00927870701544880, treats target S² rather than S³. Timorin's Circles and quadratic maps between spheres discusses homogeneous quadratic products of quadratic forms (definition explicitly homogeneous); search did not retrieve the particular quaternion norm-divisibility factorization or the nonhomogeneous self-map parity classification. These scoped searches are not a worldwide priority clearance. No new distinct original-problem count or promotion claimed for the companions until independent review and literature checks.
