# Unrestricted characteristic-two cubic graph ovoid classification, including q=8

Agent 41, 2026-12-06. Author-level strengthening of Bartoli–Durante–Grimaldi–Timpanella, *Ovoids of Q⁺(7,q) of low-degree*, J. Algebraic Combin. 64:16 (2026), [DOI](https://doi.org/10.1007/s10801-026-01570-3), §5.2.2, Problem 5.6. Source graph convention is v=(f3,f2,f1). The earlier [five-parameter equivalence proof](characteristic-two-equivalence-agent21.md) is not assumed. No new distinct-original count.

## Theorem

Let K=F_q, q=2^h≥8, and let F:K³→K³ have coordinate polynomials of total degree at most three. Suppose its normalized graph {[1,u,F(u),−u·F(u)] : u∈K³} together with P∞ is an ovoid of Q=st+u·v. Then:

* If the cubic homogeneous part is nonzero, q≡2 mod 3 and the graph is projectively equivalent to the canonical Kantor map
  F(x,y,z)=(x+y²+yz+z², y³+z³+xz, z³+y²z+yz²+xy).
* Otherwise the graph is equivalent to the gradient of an anisotropic ternary norm cubic, i.e. after identifying K³ with F_(q³) by any K-basis, the gradient (in the corresponding dual basis) of Norm_(F_(q³)/K)(u). These graphs exist for every q.
* Both displayed forms give ovoids in the stated cases. The transformations preserve P∞ and polynomial degree; we do not need or assert inequivalence under a transformation moving P∞.
* The same argument for n variables, n≥3, rules out all degree≤3 graph ovoids in Q⁺(2n+1,q) for n≥4. This dimension consequence in characteristic two is already subsumed by the stronger known nonexistence of unrestricted ovoids in these dimensions (Blokhuis–Moorhouse); no novelty/count claimed there.

For q=4 there is no nonzero cubic homogeneous part in such a polynomial representation. We make no degree-classification claim at q=2, nor classify the residual q=4 quadratics here.

## 1. Line permutations

The polar pairing between finite graph points of bases u,u+d is −d·(F(u+d)−F(u)), and the pairing with P∞ is 1. Thus the exact ovoid criterion is that for every u and every d≠0 the scalar polynomial in t, d·F(u+t d), is a permutation of K. This equivalence uses the standard graph ovoid criterion (source §1); all points are singular and pairwise noncollinear, of size q^n+1.

Remove F(0) by the linear isometry (s,u,v,t)↦(s,u,v−sF(0),t+u·F(0)). Write F=P₃+P₂+Lu in homogeneous degrees. Define
H(d)=d·P₃(d), G(d)=d·P₂(d), k(d)=∇H(d)−P₃(d),
C₀(d)=dᵀLd,
C₁(u,d)=(∇G(d)−P₂(d))·u,
C₂(u,d)=dᵀDP₃(u)d.
The t³,t²,t coefficients of the line polynomial are respectively H, B=G+k·u, C=C₀+C₁+C₂. Indeed, expand P₃(u+t d) and P₂(u+t d) monomial by monomial; the t² contribution of P₃ is d·DP₃(d)u and the linear contribution of P₂ uses DP₂(u)d=DP₂(d)u. Euler gives k(d)·d=3H(d)=H(d).

For a scalar cubic a t³+b t²+c t+e, a≠0, translating t by b/a removes the quadratic coefficient. The resulting cubic after scaling and removing the constant is t³+(c/a+(b/a)²)t. If the linear coefficient is nonzero, its square root is a nonzero root, so no permutation. If it is zero, the cube map is bijective exactly when gcd(3,q−1)=1, i.e. q≡2 mod 3. Thus permutation is equivalent to q≡2 mod 3 and b²=ac. For a=0, b t²+c t permutes exactly when one of b,c is nonzero and the other zero (if both nonzero, c/b is a nonzero root).

For fixed d with H(d)=0 and d≠0, B(u,d)C(u,d)=0 at every u. Its degree in u is ≤3<q; multivariate interpolation gives the polynomial identity, so B or C is identically zero. If C≡0, B is affine linear and nowhere zero, hence constant. In either case k(d)=0. These statements also hold trivially for d=0.

Throughout, we use only the elementary interpolation lemma: a polynomial whose individual variable degrees are below q and which vanishes on all K^m is zero (successively use the univariate root bound).

## 2. Vanishing H: the norm-gradient case

If H is the zero polynomial then k=0 at every point, hence formally (degree three<q), so P₃=0. Now B=G and C is affine linear in u; the permutation condition forces C₁=0 at each d (either C is identically zero or never zero). Thus P₂=∇G. Exactly one of G,C₀ is nonzero for every d≠0, so G C₀ vanishes on all K^n. Its degree five is below q, hence one factor is the zero polynomial. If G=0 then C₀ must be an anisotropic quadratic, impossible for n≥3 by Chevalley–Warning. Consequently C₀=0, L is alternating (zero diagonal and symmetric in characteristic two), removable by the graph isometry v↦v−Lu, and G is an anisotropic homogeneous cubic.

For n≥4 Chevalley–Warning excludes such a cubic. For n=3, classify the projective cubic G=0. A factorization over K has a linear factor, impossible by anisotropy. If absolutely irreducible, its smooth projective normalization has genus ≤1, and Hasse–Weil gives at least q+1−2√q>0 K-points, whose images give nonzero projective zeros. Therefore it is K-irreducible but geometrically reducible; its distinct absolute factors are three Frobenius-conjugate linear forms (the other possibility, one repeated factor, would contradict K-irreducibility). It is γ Norm(a x+b y+c z) with γ∈K*, a,b,c∈F_(q³). Anisotropy is exactly K-linear independence of a,b,c. An invertible base congruence u↦Ru, F↦RᵀF(Ru), and output scaling absorb the basis and γ. The resulting norm-gradient map satisfies the line permutation criterion: its line t² coefficient is G(d)≠0 and linear coefficient is zero, since dᵀ Hess(G)(u)d=0 in characteristic two. This also proves existence without any classification premise.

## 3. Nonzero H: square and nonsquare cases

If H≠0, some d has H(d)≠0 by degree four<q, so q≡2 mod 3. Whenever H(d)≠0 we have B²=HC for every u. Comparing coefficients in u gives C₁=0 and all mixed u_i u_j coefficients of C₂ zero at such d. Multiply these coefficient polynomials by H: they vanish for every d and have degree at most six<q, hence vanish formally. Thus P₂=∇G and
C₂(u,d)=Σ u_i² R_i(d)
with homogeneous quadratic R_i. Comparing u_i² coefficients gives k_i²=H R_i off H=0, and also on H=0 since k=0 there. Interpolation (degree six<q) makes these polynomial identities. The constant identity G²=H C₀ is for now asserted only off H=0.

Factor H in K[d], and put D=∏ p^ceil(e_p/2) for the irreducible factors p of H. Factors of a homogeneous polynomial may be taken homogeneous. Then D divides each k_i by unique factorization. From k·d=H, some k_i is nonzero, so 2≤deg D≤3.

If deg D=3, k=D a for a constant nonzero vector a; with ℓ(d)=a·d, Euler gives H=Dℓ. The polynomial D²/H exists by the choice of D, so D=ℓ P with homogeneous quadratic P. Consequently
H=ℓ² P, k=ℓ P a, C₂(u,d)=P(d)ℓ(u)²,
P₃=∇H−k=ℓ²∇P+ℓ P a.
Differentiating P₃ at u in direction d and dotting with d gives the formal identity
P(d)ℓ(u)² = ℓ(d)² P(u)+ℓ(u)ℓ(d) DP(u)d.
Here the omitted Hessian term is zero because Hess(P) is alternating in characteristic two. Set ℓ(d)=0 and take ℓ(u)=1: P vanishes on the hyperplane ℓ=0, so P=ℓ m for a nonzero linear form m. Thus H=ℓ³ m, D=ℓ² m, with m not proportional to ℓ (otherwise H is a square up to a scalar, contrary to deg D=3).

Choose base coordinates ℓ=x₁, m=x₂. On the chart x₁=1, G²−H C₀ vanishes for all x₂≠0 and remaining coordinates arbitrary. Its degree is ≤6, while q−1≥7. Successive root bounds imply the formal identity on the chart; homogenizing gives G²=H C₀ globally. Therefore D divides G, so G=βD and C₀=β²ℓ m for β∈K (including β=0). For any nonzero d in ker ℓ all H,B,C vanish, a contradiction. This excludes the nonsquare case including q=8; no degree-ten interpolation is used.

If deg D=2, all factor exponents of H are even, and perfection of K gives H=Q(d)² for a homogeneous quadratic Q. Then k=Q M d for a constant matrix M, and Euler gives Q(d)=dᵀM d. Since the derivative of H is zero, P₃=Q M d; since k_i²=H R_i, we have C₂=(uᵀM d)². Put s=uᵀM d and t=dᵀM u. Computing d·DP₃(u)d gives (s+t)t+Q(u)Q(d). Hence
Q(u)Q(d)=s²+st+t².                                      (∗)

## 4. The zero cone is a linear radical, and all lower terms are forced

The binary norm N(a,b)=a²+ab+b² is anisotropic since q≡2 mod 3: a nonzero ratio solving T²+T+1=0 would have order three in K*. If Q(d)=0, (∗) therefore implies M d=Mᵀd=0 (test all u). Conversely M d=0 implies Q(d)=0. Thus the zero cone W=ker M is linear and lies in the radical of Q, and Q induces an anisotropic quadratic on K^n/W. Its dimension is at most two by Chevalley–Warning.

Choose any nonzero linear coordinate x₁ vanishing on W. On x₁=1, Q is never zero, so G²=Q² C₀ at every point; degree six<q and homogenization make this a formal identity. Unique factorization gives G=Q l, C₀=l² for a linear form l. Recall P₂=∇G. For any nonzero d∈W we have H=B=C₂=0; the line permutation condition is C₀=l(d)²≠0. Hence l is injective on W and dim W≤1. Thus n≤3. In n=3 necessarily dim W=1 and the quotient has dimension two.

## 5. Explicit normal form

An anisotropic binary quadratic over K is isometric to y²+yz+z². To justify this without a classification premise, write a Y²+b YZ+c Z², a,c≠0; b≠0 since K is perfect and the form is anisotropic. The irreducible polynomial T²+(b/a)T+c/a defines F_(q²), and the quadratic is a Norm(Y+θ Z). The norm map onto K* is surjective, so absorb a by multiplying the extension coordinate; choose the basis 1,ω where ω²+ω+1=0. After an invertible base congruence the Q here is y²+yz+z², with W the x-axis. The first row/column of M vanish because W is killed by M and Mᵀ. The remaining matrix is [[1,a],[b,1]] with a+b=1. Evaluate (∗) at u=e_y,d=e_z to get a²+ab+b²=1. Substitution b=1+a yields a²=a, so a=0 or 1. Swap y,z if necessary to arrange a=1,b=0. Since l is nonzero on W, use new x=l while leaving y,z unchanged. These changes preserve M and Q on the quotient and give
P₃=Q(0,y+z,z),
P₂=∇(xQ)=(Q,xz,xy),
dᵀLd=x².
The difference L−diag(1,0,0) is alternating, removable by a graph shear. Expanding yields exactly the canonical F of the theorem.

For existence, let d=(U,V,W), Qd=V²+VW+W², Ld=U+(V+W)y+Wz at base (x,y,z). The complete difference polynomial is
d·(F(u+t d)−F(u))=(Qd)² t³+Qd Ld t²+(Ld)² t.
At t=1 it is N(Ld,Qd), which vanishes only when Qd=Ld=0, then V=W=U=0. This verifies the actual graph criterion. The identities, cube translation, square-block normalization, and nonsquare-tensor specialization are kernel checked in the [Agent 41 Lean certificate](../certificates/KantorEvenAgent41.lean). The finite-field interpolation, UFD, Chevalley–Warning, Hasse–Weil and norm arguments above are analytic, not claimed formalized.

For q=4 the scalar permutation criterion forces H(d)=0 at all d. A homogeneous quartic is determined by its values on F₄^n: reduce pure fourth powers to distinct degree-one monomials; every other quartic monomial has each exponent <4 and remains distinct. Thus H=0 formally. The fixed-direction argument for BC applies (degree ≤3<4), so k=0, P₃=0. No assertion about residual q=4 quadratic maps is needed.

## Scope, priority and review

The journal's P5.6 asks about the displayed five-parameter family; [Agent21](characteristic-two-equivalence-agent21.md) directly settles that narrower statement over every characteristic-two field. Our unrestricted degree≤3 theorem is a stronger author-level result, bypassing the source's factorization and large-q assumptions; for q≥8 it covers every graph polynomial, not just equation (16). The degree-two large-field classification and higher-dimensional characteristic-two nonexistence have prior literature; the novel claim under review is the uniform low-degree classification at q≥8, in particular unrestricted genuine cubic uniqueness. The source §3.3 and §5.2.2 were read in primary journal HTML on 2026-12-06; the original problem and canonical formula are not inferred from secondary summaries. Bounded exact-question search found the source and open-problem index, not a competing complete answer. Further targeted priority clearance for the stronger unrestricted theorem and two independent nonauthor reviews are required. No extra original-problem count. 
