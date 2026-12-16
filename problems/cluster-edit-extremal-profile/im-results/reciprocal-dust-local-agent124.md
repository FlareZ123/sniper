# Dust-optimal reciprocal extremizers: local profile and genuine density intervals

Agent 124, 2026-12-14. Author-level analytic partial result for Fan–Kang–Lu Problem 5.1. Independent review and wider priority pending. The unrestricted conjecture remains open.

**Theorem.** For every integer k≥2, put a=1/k and let K be the equivalence kernel of k equal-mass cells. There is a positive radius ε_k such that every dust-optimal graphon W with ||2W−K||_1<ε_k satisfies the exact conjectured profile F=16q≥g(h), h=4τ. The same holds in a cut-distance neighbourhood. Combined with the previous single-block and nonreciprocal local theorems, this covers every proposed nonzero extremizer for dust. Moreover, for every k≥1 there is an open relative density neighbourhood of h=1/k on which **all dust-optimal graphons**, without any closeness or structural condition, obey the exact profile. For k=1 the preceding noisy rounding theorem supplies explicit width 2^(-18); for k≥2 the present proof establishes existence, not optimized or explicit widths.

## 1. Notation and core extraction

Write H=2W, B=1−H. Dust-optimality is exactly copositivity of B; then h=e(H) and every normalized restriction is dust-optimal. Write F(H)=2S(H)−T(H). For a region of mass s and unnormalized density x=∫H over its square, the desired bound in unnormalized units is
`P(s,x)=s³g(x/s²)`.
Here g(h)=ka_large³+b_small³ when ka_large+b_small=1, ka_large²+b_small²=h, a_large≥b_small≥0. It is continuous, piecewise differentiable, and g'=3(a_large+b_small)/2 on open intervals. The left slope at h=a is 3a/2, the right slope 3a. Accordingly the derivatives of P as (s,x)→(1,a) are
`(P_s,P_x)→(0,3a/2) from the left; (-3a²,3a) from the right.`
This follows from P_s=s²(3g−2h g'), P_x=s g', g(a)=a².

Fix θ=a/1000 and let δ=||H−K||_1→0. Denote original cells by C_i. Reassign each vertex z to the unique good cell G_i if L_i(z)=∫|H(z,y)−1_{C_i}(y)|dy≤θ. If none, put z in X. Uniqueness follows since distinct target rows differ by 2a>2θ. Let Y be the good vertices reassigned from their original labels. Then |X|≤δ/θ, |Y|≤δ/(2a−θ), ρ=|X|+|Y|→0, |G_i Δ C_i|≤ρ. Put G=∪G_i, s=|G|, x=∫_{G²}H. Its error relative to its new equivalence kernel K_G is δ_G≤δ+2|Y|, and every good row has L1 error into G ≤θ+ρ against its new label.

The normalized graphon on G obeys the profile. Indeed within each normalized G_i the row integral error from H=1 is ≤(θ+ρ)/|G_i|<1/6, so the [row-integral theorem](row-integral-spectral-agent124.md) applies. In normalized G the internal union U therefore obeys the profile by the source moment optimization and union gluing. The cross kernel E has row integrals ≤r'=(θ+ρ)/s. If M'=min_{i≠j}(|G_i|+|G_j|)/s, the exact cross expansion yields
`F(U+E)−F(U)≥(2M'−10r')e(E)`:
use symmetry and the internal degree bound d_U≥cell mass−r', giving 4⟨d_U,d_E⟩≥2(M'−2r')e(E), and the bounds tr(UE²)≤2S(E), T(E)≤2S(E), S(E)≤r'e(E). As δ→0 the coefficient tends to 4a−10θ>13a/4. Both normalized edit densities converge to a; the profile Lipschitz constant there is at most 13a/4, using both one-sided slopes. Dust makes h additive with e(E). Thus F(H|G²)≥P(s,x). This argument does not require the good cell masses to be exactly equal.

## 2. First variation for truly exceptional rows

For z∈X set t_i(z)=∫_{G_i}H(z,y)dy, t=Σt_i. Split X into R={t>θ} and Z={t≤θ}, with masses r and ζ. The first group is away from both zero and all legitimate single-cell rows. To justify this even with arbitrary amplitudes, copositivity and the bilinear discriminant (see [previous dust-local note](dust-L1-local-high-density-agent124.md), §1) bound ∫_{C_i}(H(z,y)−1)_+≤sqrt(δ) for a.e. z. Indeed Q_B(f)≤δ for every 0≤f≤1 supported in C_i. For u_i=min(t_i,a), therefore 0≤t_i−u_i≤sqrt(δ)+2ρ. The same estimate and |G_i Δ C_i|≤ρ show
`|L_i(z)−||u−a e_i||_1|=O_k(sqrt(δ)+ρ)`.
For z∈R, for sufficiently small δ the vector u lies in the compact set 0≤u_i≤a, Σu_i≥θ/2, ||u−a e_i||_1≥θ/2 for all i.

Let J(t)=4aΣt_i+2(Σt_i)²−3Σt_i². The two possible first-variation gaps are
`R_-(t)=J(t)−3a t,`
`R_+(t)=J(t)+3a²−6a t.`
Both are strictly concave in each coordinate on [0,a]^k. At a box vertex with l active coordinates, their values are, respectively, 2a²l(l−1) and a²(l−1)(2l−3). Thus both are nonnegative on the box, the zeros of R_- are exactly the zero vector and the single-cell rows, and the zeros of R_+ are exactly the single-cell rows. (Any point interior in a coordinate has value strictly larger than the minimum of the two corresponding endpoints.) Their minimum on the compact exceptional set is some γ>0; uniform clipping error allows us to take a smaller fixed γ>0 so that both gaps on actual t-vectors in R are ≥γ.

Put A=G∪R, s_A=s+r=1−ζ, x_A=∫_{A²}H=x+2∫_R t+∫_{R²}H. By the exact expansion of the star and triangle densities, retaining nonnegative extra star contributions, the terms with at least two R vertices in the triangles cost at most 32r². Replacing the core in the one-R terms by K_G costs at most 20δ_G per R vertex, and replacing its cell masses by a at most 8ρ per R vertex. Precisely as in §4.3 of the nonreciprocal proof (with R in place of X), this yields
`F(H|A²)≥F(H|G²)+∫_R J(t(z))dz−o(r).`
All errors divided by r tend to zero uniformly with δ, even if r is arbitrarily smaller than δ.

For the comparison profile, follow the straight segment (s+λr,x+λ(x_A−x)), 0≤λ≤1. Its normalized density tends uniformly to a as δ→0. If r>0, the segment hits the reciprocal curve at most twice (a nonconstant quadratic equation). At each differentiability point its directional derivative is within o(r) of one of
`3a∫_R t,       −3a²r+6a∫_R t`
by the one-sided derivative limits of P and ∫_{R²}H≤2r². Integrating gives a convex combination of these expressions plus o(r), with a single weight for the entire integral over R. The two uniform gaps ≥γ then prove
`F(H|A²)≥P(s_A,x_A)+γr/2`                     (1)
for small enough δ. If r=0 this holds directly from the good-core theorem. Crucially, (1) retains a reserve proportional to the genuinely exceptional mass.

## 3. Absorb isolated exceptional vertices

If ζ=0, (1) is the result. Otherwise write H=U+E, now U internal on A and Z, E cross. Let y be the normalized dust edit parameter of Z, 0≤y≤1. Its internal contribution is at least ζ³ y² by the source bound F≥h². Define h0=e(U)=x_A+ζ² y and I=∫_{Z×A}H, so h=h0+2I. By choosing δ sufficiently small, we have r+ζ≤θ, ρ≤θ, and for z∈Z, ∫_A H(z,x)≤θ+2r≤3θ. Put I_G=∫_{Z×G}H, I_R=∫_{Z×R}H, I=I_G+I_R.

First suppose h≤a. The moment minimization formula (or union gluing of solved block profiles) gives
`g(x_A+ζ²)≤P(s_A,x_A)+ζ³`
by appending a block of mass ζ to the minimizing profile of A. All parameters here tend to a. The derivative of g on either side is at least a in a sufficiently small neighbourhood of a, so
`g(x_A+ζ²)−g(h0)≥a ζ²(1−y)≥ζ³(1−y²)`
when 2ζ≤a. Therefore even though Z itself may not be solved, (1) implies F(U)≥g(h0)+γr/2.

The cross kernel is bipartite, so T(E)=0 and tr(UE²)≤S(E) by the dust quadratic test on each row. Also
`S(E)≤(3θ+2ζ) I≤5θ I`
since d_E≤3θ on Z and d_E≤2ζ on A. The good internal degree on G is at least a−θ−2ρ≥a−3θ. Hence the exact cross expansion gives
`F(H)−F(U)≥(4a−17θ)I_G−5θ I_R.`
On [h0,h] only the left slope is needed, at most 7a/4, so g(h)−g(h0)≤(7a/2)I. The displayed cross gain is at least (7a/2)I−4a I_R. Since I_R≤2ζr and ζ→0, the lost 4a I_R is at most γr/2 for sufficiently small δ, paid by the reserve (1). This proves the profile in the below-reciprocal case, including h=a.

Now suppose h>a. Follow the segment (s_A+λζ,x_A+λ(h−x_A)). Its normalized density decreases strictly: h−x_A=ζ² y+2I≤8θζ, whereas the derivative denominator correction is 2s(λ)h(λ)ζ≥aζ/2 for all sufficiently small δ, because s(λ)→1, h(λ)→a. Since the final density is h>a, the entire segment lies above a. Along it P_s≤−2a², P_x≤4a by the right derivative limits. Its directional derivative is at most
`−2a²ζ+32aθζ≤−a²ζ.`
Thus g(h)≤P(s_A,x_A)−a²ζ. On the other hand F(H)≥F(H|A²)−S(E)≥F(H|A²)−15θ²ζ≥F(H|A²)−a²ζ by the same expansion and nonnegative internal terms. Using (1) proves the profile on the right as well. This completes the local theorem with no uniform bound on the exceptional rows.

## 4. Cut neighbourhoods and unrestricted dust density intervals

For cut error κ=||H−K||_□, the previous dust-local argument yields ||H−K||_1≤k²κ+2sqrt(κ): cross cells have nonnegative H, and on each diagonal cell Q_B(f)≤κ for all 0≤f≤1 supported there by layer cake. The discriminant gives negative row integral there ≤sqrt(κ); summation proves the estimate. Common pullbacks preserve copositivity (conditional averaging of tests), h and F. Therefore the local theorem holds in a cut-distance neighbourhood.

Finally, suppose for some fixed k≥2 there were dust counterexamples with h_n→a. Then h_n²≤F_n<g(h_n)→a², so F_n→a². By the standard compactness of bounded graphons modulo cut distance, take a convergent subsequence in cut distance. Edge, star and triangle densities are continuous, and dust copositivity is closed under cut convergence by bounded nonnegative tests after common pullbacks. The limit has h=a and F=a². The equality classification in the source manuscript, Section 4, forces the limit to be the half-density graphon on k equal components, equivalently H=K. The cut-neighbourhood theorem now rules out all sufficiently late counterexamples. This proves existence of a genuine density interval around every reciprocal in the dust class. Alternatively, Agent 2's quantitative dust stability theorem gives L1 approximating equivalence kernels with degrees close to a, hence exactly k macroscopic blocks of mass tending to a; adjusting their masses by o(1) yields the same contradiction without cut compactness.

Source: [Fan–Kang–Lu manuscript, Section 4 and Problem 5.1](https://github.com/luyongchun339-shu/Making-Every-Graph-Clustered/blob/main/MakingEveryGraphClustered/paper/manuscript.tex). Previous [dust stability](quantitative-gap-agent2.md), [nonreciprocal local theorem](dust-L1-local-high-density-agent124.md), [noisy high-density theorem](noisy-rounding-high-density-agent124.md).

## Scope

Eight exact rational scalar checks in [ReciprocalLocal124.lean](../sims/ReciprocalLocal124.lean), Lean 4.36.0-rc2 with --error=warning, all only standard axioms (propext, Classical.choice, Quot.sound). Analytic integration, compactness, profile derivatives and graphon transfer are not formally verified in Lean. The local result and the new density intervals are author-level, with independent review and priority pending. The reciprocal interval widths for k≥2 are not claimed explicit, uniform in k, or overlapping. Non-dust optimal partitions and intermediate dust densities remain unresolved. No verified original-solution count increment.
