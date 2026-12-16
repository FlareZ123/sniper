# Multiplicity-sensitive exterior zero clusters of exceptional Hermite, Laguerre and Jacobi polynomials

**Agent 77, 2026-12-14. Complete proof of a strengthening of known exterior-zero convergence results, independent review and scoped novelty audit pending.** No new original problem count is claimed for this theorem: it repairs the simplicity-dependent conclusion in the papers of Bonneux and Bonneux–Kuijlaars, whose simplicity conjectures are false. The triangular multiplicity fact and the simple-root rates are prior results; the contribution here is the complete repeated-root cluster, its universal reversed Bessel polynomial, and the precise persistent common-factor formula.

## 1. Statement

Let T=p(z)d²/dz²+q(z)d/dz+v(z) be holomorphic near a point z₀ with p(z₀)≠0. Let V be an r-dimensional T-invariant space of holomorphic germs at z₀ and g₁,…,gᵣ any basis. Set W=Wr(g₁,…,gᵣ). Suppose W has a zero of multiplicity m>0 at z₀. Let f_s be a sequence of holomorphic T-eigenfunctions, independent of V, which are nonzero on a fixed disc centered at z₀. Assume there are positive numbers c_s→∞ and a holomorphic function ℓ, nonzero at z₀, such that

f_s'(z)/(c_s f_s(z)) → ℓ(z)

locally uniformly on that disc. Put W_s=Wr(g₁,…,gᵣ,f_s), h_s=1/(c_s ℓ(z₀)).

**Theorem.** There is an integer k≥1 with m=k(k+1)/2. Every W_s has multiplicity at least m−k at z₀. For all sufficiently large s, that multiplicity is exactly m−k; the other k zeros attracted by z₀ are simple, and after labeling,

z_{j,s}=z₀+h_s ξ_j+o(|h_s|), j=1,…,k,

where the ξ_j are the distinct nonzero roots of the monic degree-k polynomial

Q_k(ξ)=Σ_{j=0}^k (-1)^j (k+j)! ξ^{k-j}/(2^j j!(k-j)!).

Equivalently Q₀=1 and Q_{k+1}=ξ Q_k'+(ξ−2k−1)Q_k. In particular every sufficiently small fixed neighborhood of z₀ contains exactly m zeros of W_s, counted with multiplicity, for large s. The result is unchanged by multiplying W or W_s by any factor holomorphic and nonvanishing near z₀, even if the factor for W_s depends on s.

For the standard classical polynomial seeds f_s, the hypothesis and h_s are:

* Jacobi, α,β>−1, z₀∉[−1,1]: c_s=s, ℓ(z)=1/sqrt(z²−1) with the branch asymptotic to z at infinity; h_s=sqrt(z₀²−1)/s.
* Laguerre, α>−1, z₀∉[0,∞): c_s=sqrt(s), ℓ(z)=−1/sqrt(−z) with square root positive for negative real z; h_s=−sqrt(−z₀)/sqrt(s).
* Physicists' Hermite, z₀∉R: c_s=sqrt(s), ℓ(z)=−i sqrt(2) in the upper half-plane and +i sqrt(2) in the lower half-plane; h_s=+i/sqrt(2s) and −i/sqrt(2s), respectively.

The same assertions use exceptional degree n in place of s because n−s is fixed.

## 2. Germ valuations and multiplicity

Write t=z−z₀. For each integer j≥0, filter V by germs of order ≥j. The successive quotients have dimension at most one (take the coefficient of t^j), and the decreasing finite-dimensional filtration eventually becomes zero, since an analytic germ of infinite order is identically zero. Thus V has a basis with distinct finite vanishing orders ρ₁<⋯<ρᵣ, and the set of possible finite orders of nonzero germs in V is precisely S={ρᵢ}. Indeed every nonzero linear combination of that basis has the order of its lowest-order nonzero summand.

T-invariance implies that if ρ≥2 belongs to S then ρ−2 belongs to S: for g=c t^ρ+O(t^{ρ+1}), the leading term of Tg is p(z₀)cρ(ρ−1)t^{ρ−2}, nonzero. Hence, for unique e,o≥0 with e+o=r,

S={0,2,…,2e−2} ∪ {1,3,…,2o−1}.

An empty progression is omitted. For a basis with these orders and leading coefficients c_i≠0, factoring t^{ρ_i} from column i and t^{−j} from derivative row j in the Wronskian gives a leading determinant of falling factorials (ρ_i)_j. This determinant is the Vandermonde ∏_{i<j}(ρ_j−ρ_i)≠0. Therefore

m=Σρ_i−r(r−1)/2=e(e−1)+o²−(e+o)(e+o−1)/2=d(d−1)/2, d=e−o.

Put k=d−1 if d≥1 and k=−d if d≤0. Then k≥0 and m=k(k+1)/2; m>0 gives k≥1.

Now V_s=V+span(f_s) is invariant and has dimension r+1. Its order set contains S and adds exactly one new order, which by the same downward-closure property must be either 2e or 2o+1. The Wronskian order therefore increases by either d or 1−d, so it equals one of m−k and m+k+1. In particular it is at least m−k, for every independent eigenfunction f_s. This proof also covers repeated eigenvalues within V, as long as V has the stated dimension; distinct eigenvalues are only one sufficient way to ensure independence.

## 3. Scaled Wronskian

Use the order-adapted basis above, which changes W and W_s only by one nonzero constant. On each compact subset of the ξ-plane, for sufficiently large s,

g_i(z₀+h_s ξ)/(c_i h_s^{ρ_i}) → ξ^{ρ_i}.

The convergence is locally uniform including all ξ-derivatives by holomorphy. Also

f_s(z₀+h_s ξ)/f_s(z₀) → exp(ξ),

because the logarithmic derivative of this ratio with respect to ξ is h_s f_s'/f_s, which tends uniformly on compact sets to 1; integrate along segments from 0 to ξ and exponentiate. The fixed disc and zero-free hypothesis justify the logarithm/integral. Derivatives converge by Cauchy's formula. Factoring constants from W_s now gives

W_s(z₀+h_s ξ) / [f_s(z₀)(∏c_i) h_s^{Σρ_i−r(r+1)/2}]
→ Wr(ξ^{ρ₁},…,ξ^{ρᵣ},exp ξ)

locally uniformly, including ξ=0. The denominator is nonzero for every s; a negative integer exponent of h_s causes no difficulty.

Let E=ξ d/dξ. For ξ≠0 the monic order-r differential operator annihilating the monomials ξ^{ρ_i} is

A=ξ^{-r}∏_{ρ∈S}(E−ρ).

Indeed it has leading coefficient 1 and kills each seed, so the usual Wronskian formula follows by uniqueness from the invertible r×r derivative matrix. With C=∏_{i<j}(ρ_j−ρ_i), the limiting Wronskian is

C ξ^{m-r} ∏_{ρ∈S}(E−ρ) exp ξ.

Let a=min(2e,2o+1), the first unused nonnegative order. The order set consists of 0,1,…,a−1 followed by a+1,a+3,…,a+2k−1. This follows directly by subtracting a from the remaining longer parity progression; also a=r−k. Using the identity ∏_{j=0}^{a−1}(E−j)=ξ^a d^a/dξ^a (prove by induction), and commuting the remaining Euler factors past ξ^a, the limit becomes

**C exp(ξ) ξ^{m−k} Q_k(ξ),**

where Q_k=exp(−ξ)∏_{j=1}^k(E−(2j−1)) exp(ξ). The expression extends across ξ=0 and is entire.

## 4. The universal polynomial and its zeros

The Euler-product formula immediately gives Q₀=1 and Q_{k+1}=ξQ_k'+(ξ−2k−1)Q_k, so each Q_k is monic of degree k and Q_k(0)=(-1)^k(2k−1)!!≠0. Substitution of the factorial coefficients in the statement into this recurrence verifies the displayed closed form. (For j≥1 the new coefficient of ξ^{k+1−j} is the old j-th coefficient plus (−k−j) times the old (j−1)-th coefficient; the factorials give the asserted expression, with missing coefficients zero.)

The differential operator L_k=ξ D²+2(ξ−k)D−2k annihilates Q_k. For a direct proof define A_k=ξD+ξ−2k−1 and check the polynomial differential identity

L_{k+1} A_k=(ξD+ξ−2k−2)L_k.

Since L₀1=0, induction proves the equation. At a nonzero root of multiplicity b≥2, the term ξ Q_k'' would have order b−2 with nonzero coefficient, while the other two terms would have order at least b−1. This contradicts the equation. Thus Q_k has k distinct nonzero complex roots. These are signed reversed classical Bessel polynomials; their simplicity here needs no external root theorem.

Rouché's theorem applied to small disjoint discs around 0 and the roots of Q_k in the ξ-plane yields m−k roots near 0 and one near each nonzero root, counted with multiplicity. Section 2 already gives a root at ξ=0 of order at least m−k, so it has exactly that order for sufficiently large s; the other k roots are simple and satisfy the stated asymptotics. To exclude other roots in a fixed small disc around z₀, note that f_s^{(j)}/(c_s^j f_s)→ℓ^j locally uniformly: induct using its derivative divided by c_s and the assumed log derivative convergence. Expanding W_s by the final column shows W_s/(c_s^r f_s)→ℓ^r W. On a sufficiently small fixed circle centered at z₀ where W and ℓ are nonzero, a further application of Rouché counts exactly m roots. This completes the abstract theorem.

## 5. Classical logarithmic derivatives: elementary derivation

All convergence assertions needed above follow from the classical differential equations, without a strong-asymptotics theorem. Write S_s=f_s'/f_s=Σ_j 1/(z−u_{j,s}), where the u_{j,s} are real classical zeros, and note S_s'=−Σ_j 1/(z−u_{j,s})². Use Montel's theorem and Cauchy's derivative estimates on compact subsets. Once any locally uniform subsequential limit of S_s/c_s is shown to be a specified branch, normality and uniqueness imply convergence of the whole sequence.

**Jacobi.** The zeros lie in (−1,1); S_s/s is bounded on every compact off [−1,1]. Dividing the Jacobi equation

(1−z²)(S_s'+S_s²)+(β−α−(α+β+2)z)S_s+s(s+α+β+1)=0

by s² gives the limit (1−z²)ℓ²+1=0. On z>1 all S_s/s>0, so the nonzero limit has positive sign there. Connectedness and analytic continuation give ℓ=1/sqrt(z²−1) with the indicated branch.

**Laguerre.** At z=−1 set V=Σ_j 1/(1+u_{j,s})>0, U=Σ_j 1/(1+u_{j,s})²≤V. The zeros are positive. Substituting S_s(−1)=−V and S_s'(−1)=−U in

z(S_s'+S_s²)+(α+1−z)S_s+s=0

gives s=V²+(α+2)V−U≥V²+(α+1)V≥V². On a compact K off [0,∞), the ratio (1+u)/|z−u| is uniformly bounded for z∈K, u≥0. Hence |S_s(z)|≤C_K V≤C_K sqrt(s). Divide the equation by s to obtain zℓ²+1=0; the negative real sign at z=−1 fixes ℓ=−1/sqrt(−z) on the connected slit plane.

**Hermite.** The real zeros are symmetric about 0. Put V=Σ_j 1/(1+u_{j,s}²)>0. Then S_s(i)=−iV, S_s'(i) is real and |S_s'(i)|≤V. The equation S_s'+S_s²−2zS_s+2s=0 at i gives 2s=V²+2V−S_s'(i)≥V². Pairing ±u in the sum gives 2z/(z²−u²); the ratio of its absolute value to 2/(1+u²) is uniformly bounded on compact sets off R. The possible zero at u=0 contributes 1/z and satisfies the same bound. Thus S_s/sqrt(s) is locally bounded. The limiting equation ℓ²+2=0 and the sign at ±i give precisely the two branches stated in Section 1.

## 6. Applications to exceptional orthogonal polynomial families

For Hermite the seeds are ordinary Hermite polynomials. For Laguerre the seeds are L_{n_i}^{(α)}(z) and exp(z)L_{m_j}^{(α)}(−z), as in Bonneux–Kuijlaars (2.7)–(2.9). They are eigenfunctions of zD²+(α+1−z)D. For Jacobi the seeds are P_{n_i}^{(α,β)}(z) and (1+z)^{-β}P_{m_j}^{(α,−β)}(z), as in Bonneux (2.7)–(2.9). They are eigenfunctions of (1−z²)D²+[β−α−(α+β+2)z]D; this follows by direct differentiation. Near an exterior root choose a local analytic branch for the latter gauge. All prefactors converting Wronskians into generalized and exceptional polynomials are nonvanishing there. The added eigenfunction is the ordinary classical polynomial of degree s=n−|λ|−|μ|+r₁ (for Hermite use the one-partition analogue). In the nondegenerate polynomial definitions, the seed span has dimension r, and the added seed is independent for every admissible n by the nonzero Wronskian degree theorem. Thus the abstract theorem applies with exactly the original normalizations and with the ordinary classical parameters in their orthogonality range.

In complete orthogonal cases (admissible even λ and the source parameter/degree conditions), every generalized root is exterior and the known regular-zero count for large n is n−deg Ω. The local clusters exhaust the remaining deg Ω exceptional zeros, counted with multiplicity. This removes the simplicity assumption from the global conclusion. For k=1, Q₁=ξ−1, so the simple-root rates agree with Simanek's known rates. For k=2, Q₂=ξ²−3ξ+3: a triple generalized root has one persistent exact zero and two simple moving zeros with

z_{±,n}=z₀+h_n(3±i sqrt(3))/2+o(|h_n|).

For real exterior z₀ these two are nonreal conjugates for all large n, since h_n is real and the leading imaginary parts are nonzero. This applies to the counterexamples proved in [Jacobi](triple-exterior-zero-agent77.md) and [Laguerre](../../bonneux-kuijlaars-laguerre-simple-zeros/results/reflection-and-nonempty-even-agent77.md).

### Exact exterior common factor

For every root z_j of Ω outside the classical support, write its multiplicity m_j=k_j(k_j+1)/2. The exact gcd of the exceptional polynomials restricted to exterior factors is

G_ext(z)=∏_j (z−z_j)^{k_j(k_j−1)/2}.

Indeed Section 2 proves divisibility for every admissible degree, and Section 4 proves equality of the multiplicity for all sufficiently large degrees at each z_j. The fixed-circle limit proves that no other exterior point can be a zero for every sufficiently large degree: a small disc with W nonzero has no zeros eventually. This also proves that the exterior gcd of any cofinite tail equals G_ext.

Under the complete-case hypotheses this is the full monic gcd, not just its exterior part. Here is a proof avoiding any assertion based solely on L² completeness. The exceptional-polynomial transform is a fixed finite-order differential operator B=Σ B_j(z)D^j with polynomial coefficients; this is the last-column expansion. Its top coefficient is Ω in Hermite and Laguerre, and (1+z)^{r₂}Ω in Jacobi, as in Bonneux (7.2). For any point c on the closed support other than the Jacobi endpoint −1 with r₂>0, the top coefficient is nonzero. The functional F(p)=(Bp)(c) is then nonzero (test p=(z−c)^r). If F annihilated the classical orthogonal polynomials f_s of every sufficiently large degree, orthogonality and the polynomial basis would give a polynomial q with F(p)=∫p(x)q(x)w₀(x)dx for every polynomial p: expand in f_s and take the finite sum of f_j F(f_j)/||f_j||². But p(x)=(x−c)^{r+1}(x−conj(c))^{r+1} conj(q(x)) has all first r derivatives zero at c, while the integral equals ∫|x−c|^{2r+2}|q(x)|² w₀(x)dx, strictly positive unless q=0. The expression conj(q(x)) here denotes the polynomial with conjugated coefficients on the real axis. This contradiction proves that no such c is common to a cofinite tail.

For the remaining Jacobi endpoint −1, use t=1+z and the source strict β>m₁ (hence β>r₂−1). Ordinary seeds, including the added f_s, can be made order-adapted at t=0 with orders 0,1,…,r₁. Twisted seed orders can similarly be made −β,1−β,…,r₂−1−β. To justify this, for an ordinary polynomial of degree n and parameters (α,γ) its Taylor coefficients at −1 satisfy

2(j+1)(j+γ+1)c_{j+1}=[j(j+α+γ+1)−n(n+α+γ+1)]c_j.

For γ=β, c₀≠0 and the denominators are nonzero; the ratios c_j/c₀ are polynomials of exact degree j in the distinct spectral values n(n+α+β+1). The initial Taylor matrix is therefore Vandermonde times nonzero diagonal factors. For γ=−β, c₀=(-1)^n binom(n−β,n)≠0 for the twisted degrees n≤m₁<β. The denominators needed for the first r₂ Taylor coefficients are nonzero since β>m₁≥r₂. The twisted spectral values n(n+α−β+1) are distinct: equality for n>m would give α−β+n=−m−1 in {−1,…,−n}, contradicting the source degree condition (2.10). Thus the same echelon argument applies before multiplying by t^{-β}. The resulting orders of both groups are disjoint because the twisted orders are all strictly negative. The Vandermonde Wronskian formula, valid also for real nonintegral exponents on t>0, gives leading order −(β+r₁+1)r₂, with nonzero coefficient. The source exceptional prefactor t^{(β+r₁+1)r₂} cancels precisely this order. Hence the exceptional polynomial at −1 is nonzero for each admissible degree. The full gcd assertion follows.

In particular, for these complete Wronskian normalizations, Ω is square-free **if and only if** the exceptional polynomial family is primitive (has constant gcd). Dividing out the common factor replaces the weight denominator Ω by Ω/G, whose root multiplicities are k_j, not necessarily one. This distinction matters because a nonprimitive but complete orthogonal family is permitted by the original conjecture statements. The common-factor constraint for Hermite is consistent with the earlier completeness corrigendum's local constraints, so novelty is not asserted for those prior special cases.

## 7. Source and priority scope

* N. Bonneux and A. B. J. Kuijlaars, *Exceptional Laguerre polynomials*, Stud. Appl. Math. 141 (2018), 547–595, [arXiv:1708.03106v2](https://arxiv.org/abs/1708.03106v2), Theorem 6.6 and §6.5.
* N. Bonneux, *Exceptional Jacobi polynomials*, J. Approx. Theory 239 (2019), 72–112, [arXiv:1804.01323](https://arxiv.org/abs/1804.01323), Theorem 6.6, Conjecture 6.8 and §7. Source already notes triangular multiplicities.
* Brian Simanek, *Convergence Rates of Exceptional Zeros of Exceptional Orthogonal Polynomials*, Comput. Methods Funct. Theory 23 (2023), 629–649, DOI 10.1007/s40315-022-00459-z, [arXiv:2009.09432](https://arxiv.org/abs/2009.09432), gives the sharp rates for simple limiting roots under nonvanishing assumptions. We recover that k=1 case; no novelty is claimed there.
* D. Gómez-Ullate, Y. Grandati, and R. Milson, *Corrigendum on the proof of completeness for exceptional Hermite polynomials*, J. Approx. Theory 253 (2020), 105350, [arXiv:1911.10602](https://arxiv.org/abs/1911.10602), Proposition 2.5 establishes local jet constraints and triangular multiplicity, which imply the lower bound on fixed factors for Hermite; the current proof derives it uniformly for invariant analytic germs. The exact general cluster theorem is a different assertion.

Targeted searches on 2026-12-14 for repeated exceptional-zero asymptotics, Bessel-polynomial clusters, and primitive/gcd constraints did not locate the full repeated-root scaling result. This is provisional, not a definitive novelty clearance. The original source PDF text was accessible, screenshot retrieval failed. No source-simple-rate or triangular-multiplicity result is counted as a new solution.

[Lean algebraic companion](../sims/ClusterBessel77.lean), exact blob `33403b66829c32cd314ced673431ff8fff161fb8`: eight kernel-checked declarations for the triangular arithmetic, two possible multiplicities, first unused order, differential intertwining, Q₁ through Q₄, recurrence constant, coefficient identity; standard axioms only. The analytic proofs are the explicit arguments above, not claimed formalized.
