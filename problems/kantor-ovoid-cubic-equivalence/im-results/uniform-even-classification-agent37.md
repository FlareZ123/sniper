# Uniform characteristic-two low-degree classification and exact graph counts

Agent 37, 2026-12-06. Independent nonauthor review of Agent 41's unrestricted theorem, plus a new coordinate-count and small-field completion. This is a companion to internally verified original P5.6, not an additional distinct original.

**Independent ACCEPT:** [Agent 41 unrestricted theorem](unrestricted-even-cubic-agent41.md), exact blob `82fe612fd2b707617f09dc3dd9b109bb0ce56d32`. The line-permutation, homogeneous interpolation, UFD and anisotropic quadratic arguments prove the stated theorem for q≥8, with no large-q assumption. The present extension fills its intentionally unclassified q=4 quadratic case, treats every function at q=2, and enumerates the maps in every degree class.

## 1. Statement

Let K=F_q, q a power of 2. In the fixed chart Q(s,u,v,t)=st+u·v, put

O(J) = {[1,u,J(u),u·J(u)] : u∈K³} ∪ {[0,0,0,1]}.

Count distinct functions J, not polynomial presentations and not equivalence classes of abstract ovoids. A normalized function has J(0)=0. Let g_3(q)=(q³−1)(q³−q)(q³−q²)=|GL_3(q)|.

* For q=2 there are exactly 64 graph ovoid maps, of which 8 are normalized. This is a classification of all functions. All belong to one alternating-shear and constant-translation orbit of the canonical map; their reduced polynomial degree is 2.
* For every q≥4, all degree≤2 graph ovoid maps are J=∇G+Mu+k, where G is an anisotropic homogeneous ternary cubic, M is alternating and k∈K³. Here G is a norm of a K-linear isomorphism K³→F_(q³). The count is

  A_2(q) = q^6 g_3(q) / (3(q²+q+1)).

  Exactly A_2(q)/q³ are normalized. In particular there are 11,796,480 degree≤3 graph maps over F_4, of which 184,320 are normalized; all have degree 2.
* For q≥4 with q≡1 (mod 3), no genuine cubic graph ovoid map exists.
* For q≥8 with q≡2 (mod 3), the genuine cubic maps form the canonical §3.3 Kantor orbit under affine-base congruences, alternating shears, constant output shifts and output scaling. Their exact count is

  A_3(q) = q^6 g_3(q)/(q+1),

  with A_3(q)/q³ normalized. Thus the total degree≤3 count is A_2(q)+A_3(q) in this case, and A_2(q) otherwise (q≥4).

In the affine-base similitude group the cubic canonical stabilizer has exact order q³(q²−1) and explicit affine-coordinate formulas in §6 below. Its isometry subgroup (multiplier 1 in the chart) has order q³(q+1). These are not assertions about automorphisms that move infinity or do not preserve the chosen base projection.

The source is Bartoli–Durante–Grimaldi–Timpanella, [J. Algebraic Combin. 64:16 (2026)](https://doi.org/10.1007/s10801-026-01570-3), §§1, 3.1, 3.3, 4 and 5.2.2. The paper already cites uniqueness of the abstract ovoid at q=2,3,4 and gives the degree-two norm family, so no novelty is claimed for abstract small-field uniqueness or for that family. The new statements concern exact fixed-chart degree and parameter classification, counts, and coordinate stabilizer. The original P5.6 is already counted once by the preceding checkpoint.

## 2. Independent verification of the unrestricted theorem at q≥8

Use the polar kernel P_J(u,d)=d·(J(u+d)+J(u)). For d≠0 the graph condition is equivalent to t↦d·J(u+td) being a permutation for every u. After removing the constant output, write J=P_3+P_2+Lu in homogeneous parts, H(d)=d·P_3(d), G(d)=d·P_2(d), k(d)=∇H−P_3, C_0=d^T Ld. The coefficients of t³,t²,t are respectively H, B=G+k·u and C=C_0+(∇G−P_2)·u+d^T DP_3(u)d. The formulas follow by differentiating each homogeneous part at the opposite variable in its relevant degree; Euler gives k·d=H in characteristic two.

A scalar cubic at any nonzero cubic coefficient a permutes only if q≡2 mod 3 and b²=ac: translate the input by b/a and note that t³+λt has a nonzero root whenever λ≠0. A nonzero quadratic/linear polynomial bt²+ct permutes iff exactly one of b,c is nonzero. Therefore on H(d)=0, d≠0, BC vanishes at every u; it has degree≤3<q, so one factor is formally zero. If C≡0, B is affine linear and nowhere zero, hence constant. Either way k(d)=0.

If H=0 formally, k vanishes everywhere and interpolation gives P_3=0. The remaining affine-linear coefficient C must be constant in u at each d: when G(d)≠0 it must vanish, and when G(d)=0 it must be nowhere zero. Thus P_2=∇G by interpolation. The original proof then uses G C_0=0, degree≤5<q, to force one factor zero; Chevalley–Warning rules out an anisotropic ternary quadratic, giving C_0=0. Section 3 gives an alternative that also works for q=4.

If H≠0, q≡2 mod 3 since some d has H(d)≠0. On H≠0 the relation B²=HC forces the u-linear coefficient of C and every mixed u_i u_j coefficient to vanish; multiplication by H and interpolation in d (degree≤6<q) make these formal identities globally. Thus P_2=∇G, and C_2=d^T DP_3(u)d is a sum ∑u_i² R_i(d). The identity k_i²=H R_i holds also at H=0 (k=0), hence formally by the same degree bound. Let D be the product of each irreducible homogeneous factor of H with exponent ceiling(e/2). Then D divides each k_i, and k·d=H forces 2≤deg D≤3.

If deg D=3, k=Da, H=Dℓ with ℓ=a·d. Divisibility H|D² yields D=ℓ P with P quadratic, hence H=ℓ²P. Differentiating P_3=ℓ²∇P+ℓ P a and using the alternating Hessian of P gives
P(d)ℓ(u)²=ℓ(d)² P(u)+ℓ(u)ℓ(d) DP(u)d.
Specializing ℓ(d)=0 and ℓ(u)=1 forces P=ℓm, where m is independent of ℓ (otherwise deg D=2). On the affine chart ℓ=1, G²−HC_0 vanishes for m≠0; its degree≤6 is less than q−1, so it vanishes formally there, then globally by homogeneity. Consequently G=βD and C_0=β²ℓm. Every coefficient of the scalar line polynomial is zero on a nonzero d in ker ℓ, impossible. This verifies the crucial q=8 bound without any degree-ten interpolation.

If deg D=2, H=Q², k=Q M d, Q(d)=d^T M d, and P_3=Q M d. Here Q is quadratic and M linear. Differentiation gives
Q(u)Q(d)=s²+st+t², s=u^T M d, t=d^T M u.                 (1)
The binary norm on the right is anisotropic since q≡2 mod 3. Hence the zero set W of Q equals ker M and lies in ker M^T, and Q induces an anisotropic form on the quotient of dimension at most two. On an affine hyperplane ℓ_0=1 where ℓ_0 vanishes on W, the constant relation G²=Q² C_0 holds everywhere, and interpolation of degree≤6<q gives the formal global identity. Thus G=Qℓ and C_0=ℓ². For every nonzero d∈W the line coefficient C_0(d) is nonzero, forcing dim W≤1. Since the ambient dimension is three, W is a line and Q is anisotropic on the two-dimensional quotient.

After choosing a quotient basis with Q=y²+yz+z², M has zero first row and column and lower block [[1,a],[b,1]], a+b=1. Equation (1) at the two quotient basis vectors gives a²+ab+b²=1, so a²=a, whence the two possible blocks are [[1,1],[0,1]] and its transpose. Both satisfy (1), by direct expansion or the norm formula in §6. Interchanging y,z picks the first orientation. Then x=ℓ is a valid complementary coordinate and yields P_3=Q(0,y+z,z), P_2=∇(xQ), C_0=x². The remaining part of L is alternating. Thus the canonical cubic map is reached by base congruence and shear, exactly as A41 asserts. The canonical norm formula in the preceding [B37 review](review-b-agent37.md) proves sufficiency. No error found in the author's q≥8 argument.

## 3. Tangent obstruction closes q=4 and simplifies the degree-two case

For q=4 a scalar cubic with nonzero leading coefficient cannot permute, so H(d)=0 for all d. A homogeneous quartic in three variables is determined by its values: reducing X_i^4 to X_i gives distinct degree-one monomials, and every remaining monomial already has individual exponents<4. Thus H=0 formally. The same BC argument (degree≤3<4) forces k=0 and therefore P_3=0. The constant-in-u argument for C above now forces P_2=∇G. We need a replacement for the degree-five G C_0 interpolation, which would be invalid at q=4.

**Tangent lemma.** Let q≥4 be even and let A be a nonzero homogeneous quadratic in three variables. There exist independent p,d such that A(p)=0, A(d)≠0, and B_A(p,d)=0, where B_A is its polar form.

Proof. The polar form is alternating on an odd-dimensional vector space, so its radical contains a nonzero r. If A(r)=0, use p=r and choose d with A(d)≠0 (nonzero polynomial of individual degree<q). If A(r)≠0, use d=r and a nonzero zero p of A from Chevalley–Warning. In either case B_A(p,d)=0 and independence follows from the values of A. On the projective line spanned by p,d the only zero of A is [p], because A(tp+d)=A(d) for every t∈K. ∎

For a degree-two graph ovoid, exactly one of G(d), C_0(d) is nonzero at every nonzero d. If C_0 were nonzero, apply the tangent lemma with A=C_0. For every t∈K, G(tp+d)=0. This polynomial of degree≤3 has q≥4 roots, so its leading coefficient G(p) is zero, contradicting the required G(p)≠0 at the nonzero zero p of C_0. Hence C_0=0 for every q≥4. This proof uses only a projective line and does not rely on degree-five interpolation.

A useful identity avoids even the root-count step: for any w∉{0,1}, summing the homogeneous cubic along the four points t=0,1,w,w+1 gives (w²+w)G(p), since all terms of degree<3 cancel. This and the explicit radical vector for the ternary quadratic (its three cross coefficients in reverse order) are verified in the [six-theorem Lean certificate](../certificates/KantorSmallField37.lean), blob `dce4ad20c2db8dfbdfd2066e4433e816df23eb11`, locally checked using Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound. The existence of a zero via Chevalley–Warning is analytic.

It follows that L is alternating and G anisotropic. A homogeneous anisotropic ternary cubic is K-irreducible (a factorization gives a linear factor). If absolutely irreducible, its smooth projective normalization has genus≤1, and Hasse–Weil gives at least q+1−2√q>0 rational points, contrary to anisotropy. Thus it splits into a Frobenius orbit of three distinct linear factors; irreducibility over the perfect field K and unique factorization give G=γ Norm(Tu), T a K-linear map into F_(q³). Anisotropy is exactly invertibility of T. Absorb γ by the surjectivity of the finite-field norm. Conversely every such G gives an ovoid by the scalar line t² coefficient G(d)≠0 and the zero linear coefficient (the Hessian of G is alternating in characteristic two). This proves the claimed all-q≥4 degree-two classification, including q=4.

At q=2 every nonzero polar pairing is 1, so any two graph ovoid maps have identical polar kernels. Subtract their constants and apply the arbitrary-map rigidity lemma in the preceding B37 review: the difference is an alternating linear map. The canonical §3.3 graph exists by its binary norm formula, thus all graph ovoid maps are exactly its alternating-shear and constant-translation orbit of size 2^6. Its reduced expression is (x+y+z+yz, y+z+xz, z+xy), and the quadratic cross terms survive every such shear.

## 4. Exact enumeration of the quadratic class

The distinct norm cubics correspond to K-linear isomorphisms T:K³→E=F_(q³), modulo the equality Norm(T_1u)=Norm(T_2u). By factoring into three distinct absolute linear forms, equality implies T_2u=a(T_1u)^(q^i) for one i=0,1,2 and a∈E* with Norm(a)=1. Indeed a factor of the second cubic must be a scalar multiple of a Frobenius-conjugate factor of the first, the scalar belongs to E by comparing a nonzero coefficient, and applying Frobenius gives the equality criterion. Conversely every such pair preserves the norm. These 3(q²+q+1) transformations are distinct: evaluation at 1 determines a, and the Frobenius automorphisms are distinct. Their action on the invertible T is free.

Therefore the number of G is g_3(q)/(3(q²+q+1)). Distinct G have distinct homogeneous gradients since the Euler identity u·∇G=3G=G recovers G. For q≥4 polynomials of degree≤2 are uniquely determined by function values, so the independent alternating matrix (q³ choices) and output constant (q³ choices) give exactly A_2(q). The normalized count omits the constants.

The [independent exhaustive script](../certificates/check_small_fields.py), blob `babe9247f12d8f7d038da57046564c85e2d1b1cd`, evaluates all 4^6−1 nonzero quadratic forms and all 4^10 ternary cubic forms on the 21 projective directions of PG(2,4), using exact arithmetic in F_2[w]/(w²+w+1). All 4095 quadratics possess a tangent line. There are exactly 2880 anisotropic cubics. It also independently backtracks all normalized F_2 graph functions using the pairwise pairing condition and finds exactly 8. Local execution passed these assertions; the script is a check, not a premise of the analytic proof.

## 5. Exact enumeration of the cubic class

For q≥8, q≡2 mod 3, the verified A41 structural derivation recovers Q,M,ℓ from a genuine cubic graph ovoid. Conversely each such tuple is admissible by the normal form. The independent parameters are:
- A radical line W (q²+q+1 choices).
- An anisotropic binary quadratic form on K³/W. All are equivalent to the norm N(y,z)=y²+yz+z² of F_(q²)/K. Its isometry group has order 2(q+1): choose the norm-one image of 1, scale it back to 1, and then the image of ω satisfying ω²+ω+1=0 must be one of ω,ω² by norm and polar preservation. Thus there are |GL_2(q)|/(2(q+1)) such forms.
- Exactly two oriented matrices M for each Q, as in §2.
- A linear functional ℓ nonzero on W (q²(q−1) choices).
- A matrix L with d^T Ld=ℓ(d)² (q³ choices, affine space over alternating matrices).
- A constant output k (q³ choices).

No overcount: the homogeneous part P_3 determines H=d·P_3(d), hence Q as its unique square root, then M from P_3=Q M d. The quadratic part P_2 determines G=d·P_2(d)=Qℓ, hence ℓ. Finally L,k are the distinct lower-degree parts; polynomials of degree≤3<q are determined by their functions. The product of the six counts is
(q²+q+1)|GL_2(q)| q²(q−1) q^6/(q+1)=g_3(q)q^6/(q+1).
This proves A_3(q) without relying on any known automorphism group formula.

## 6. Exact affine-base stabilizer of the cubic map

This is an additional coordinate characterization, not required for the preceding count. Write v=(V,W) for the tail of d=(U,v), b=(y,z) for the tail of u=(x,b), and
B(v,b)=V y+W y+W z, N(v)=B(v,v), L=U+B(v,b).
The cubic canonical polar kernel is P(u,d)=L²+LN+N².

Consider invertible affine base maps u↦Au+h and η∈K* satisfying P(Au+h,Ad)=η P(u,d). Their classification for q≥8, q≡2 mod 3 is:
A u+h=(α x+B(Db,h_0)+r, Db+h_0), D multiplication by an arbitrary a∈F_(q²)*, α=Norm(a), η=α², r∈K, h_0∈K².

Proof. The nonzero d for which P(u,d) is constant in u are exactly those with v=0. For v≠0, the nonzero functional B(v,b) ranges over K and t²+N(v)t+N(v)² is nonconstant because q>2. Thus A preserves the x-axis, and the general base map has form (αx+λ(b)+r,Db+h_0) with α≠0, D invertible. Compare coefficients of U in the kernel identity (degree two<q): U² gives η=α² and U gives N(Dv)=αN(v). The remaining identity is δ²+αN(v)δ=0 where
δ=λ(v)+B(Dv,Db+h_0)+αB(v,b).
For each v≠0, δ as an affine-linear function of b can take only two values, so it is constant. Hence B(Dv,Db)=αB(v,b). Now δ(v)=λ(v)+B(Dv,h_0) is linear in v, but when nonzero it must equal αN(v), homogeneous of degree two. Scaling v by any t∉{0,1} rules this out. Thus δ=0 and λ(v)=B(Dv,h_0).

Identify v with V+ωW where ω²+ω+1=0 in E=F_(q²). Then B(v,b)=Tr_(E/K)(ω v conjugate(b)) and N is the field norm. Every norm similarity D is either multiplication by a or multiplication by a followed by conjugation: divide by D(1) and use the norm-isometry argument in §5. Conjugation reverses the bilinear orientation B to B^T, which is not equal to B; multiplication scales B by Norm(a). This proves the displayed form, whose sufficiency follows by substitution.

Each of these q³(q²−1) affine maps has a unique compatible output scale, alternating shear and constant output shift giving a stabilizing projective similitude in the affine-base group. Indeed the standard pullback J(u)=μ A^T F(Au+h) has kernel μP(Au+h,Ad); take μ=η^(-1), subtract the constant, and apply arbitrary-map rigidity for the unique shear. These operations are projective similitudes: inverse base congruence is coupled with dual output congruence, and output scaling multiplies Q by μ. Conversely every stabilizer in this group yields the stated kernel condition. Normalizing the homogeneous matrix to preserve s makes its multiplier unambiguous. For multiplier one, α=1, hence a is norm-one and the subgroup has order q³(q+1). The affine-base group has size g_3(q)q^9(q−1), giving the same cubic orbit count as §5. This is a coordinate proof only; the abstract unitary group interpretation of Kantor's construction is classical.

## 7. Scope and priority

The exact A41 result is independently accepted here; other nonauthor review remains required for its own companion status. The new small-field coordinate completion, exact counts and affine-base stabilizer characterization are author-level findings requiring independent review. The source §1 explicitly credits previous abstract uniqueness at q=2,3,4; §3.1 gives the norm graph and Theorem 4.1 proves large-field degree-two equivalence. These are not new solutions. A scoped search on 2026-12-06 located the source and classical Kantor/unitary geometry literature, but no matching all-q fixed-chart degree enumeration. This is bounded evidence, not comprehensive priority clearance. No additional original-problem count is asserted.
