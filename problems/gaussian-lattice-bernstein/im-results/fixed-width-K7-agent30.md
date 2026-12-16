# Fixed-width, eight-atom K=7 obstruction on every integer-density lattice

Agent 30, 12 December 2026. **Author-level proof; independent review and external priority not completed.** Improves the earlier eight-atom result restricted to densities divisible by 128. No change in original-solution count.

For every fixed integer κ≥1 and s>0, at p=1/8, 1/τ=8+s, the homogeneous Besov/Hardy quotient is unbounded on eight-atom sums in the one-dimensional Gaussian lattice dictionary. All atoms have widths 1 or 2. Thus 6≤n_crit(κ,7)≤8 (the lower bound is A9's unrestricted-center lower bound). Also gives the lower rate |1/p−8|^(−s) as p approaches 1/8 from either side. The six- and seven-atom cases remain open.

## 1. Exact quadrature

Write g_r(x)=π^(−1/2)r^(−1)exp(−x²/r²). Fix V=3/2 and let X be centered Gaussian of variance V. Since g_1 convolved with its law equals g_2, it suffices to approximate that law by a signed discrete measure matching moments through seven.

Take integer slopes a=(1938,3876,14535,−2660,−2142). Their polynomial is
P(x)=x^5−15547 x^4+216746001396 x²−622090659118017600.
In particular e₂=e₄=0, e₅>0, where e_j is the j-th elementary symmetric function. One route to these slopes was to take rational positives 2,4,15 and negatives −140/51,−42/19 and clear denominators by 969. If A,B,C denote sum, pair sum, product of the three positives, the magnitudes s,t of the negatives satisfy s+t=B²/(AB−C), st=BC/(AB−C), making e₂=e₄=0.

Let T=5·2^h, h→∞, and take six near nodes 0,a₁T,...,a₅T. Their monic polynomial
Q_T(x)=x⁶−e₁T x⁵−e₃T³ x³−e₅T⁵ x
has E Q_T(X)=15V³ and
E[X Q_T(X)]=−15e₁ V³T−3e₃ V²T³−e₅ VT⁵.
Therefore the exact far node
d=−e₁T−e₃T³/(5V)−e₅T⁵/(15V²)
is integral: for T=5U it equals
−77735U+3612433356600U³−57600986955372000000U⁵.
For all large h this is distinct from the near nodes. The moment identity E[(X−d)Q_T(X)]=0 holds exactly.

Let Z be the seven nodes and w_z=E[ℓ_z(X)], where ℓ_z is the cardinal Lagrange polynomial of degree six. Polynomial division by (x−d)Q_T(x) shows that the quadrature is exact for every polynomial through degree seven. Hence
f_T(x)=Σ_{z∈Z}w_z g_1(x−z)−g_2(x)
has moments 0 through 7 equal to zero. Each atom is in every fixed κ dictionary because the centers are integral and widths are 1,2. Coefficients are real. No unproved positivity of quadrature weights is needed.

## 2. Co-centered cancellation and limiting moments

Normalize by F_T(y)=T³ f_T(Ty). This dilation and scalar multiplication preserve the quotient because 1/τ−1/p=s. Set ε=1/T and L=d/T (signed), M=|L|. Then M≈T⁴. Split
F_T=h_T+A_T g_ε(·−L),
where A_T=T²w_d and the near sum is
h_T=T²(g_ε−g_{2ε})+b₀ g_ε+Σ_{i=1}^5 b_i g_ε(·−a_i),
with b₀=T²(w_0−1) and b_i=T²w_{a_i T}.

All b_i are uniformly bounded. In the variable Y=X/T the cardinal polynomials for near nodes have uniformly bounded coefficients: the extra factor (Y−L)/(a_i−L) tends coefficientwise to 1. At Y=0 they equal 1 for the zero node and 0 for each other near node. The centered Gaussian moments E Y^j for j≥1 are either zero or O(T^(−2)). This proves the claimed bounds.

The far cardinal polynomial is Q_T(x)/Q_T(d), so w_d=15V³/Q_T(d) and Q_T(d)/d⁶→1. Consequently
A_T L⁷→15V³ · lim(d/T⁵)=−e₅ V≠0,
and A_T=O(M^(−7)). Exact total moment cancellation therefore gives
μ_j(h_T)=O(M^(j−7)) for j<7, and μ_7(h_T)→e₅V.
The far Gaussian moment of order j is A_T(L^j+O(ε² M^(j−2))) for j≥2, with the exact obvious formulas for j=0,1. The near eighth absolute moment ∫|y|⁸|h_T(y)|dy is uniformly bounded: for the co-centered term its bound is O(T² ε⁸), and for all other terms it follows from the bounded masses and fixed centers. Also h_T has uniformly rapidly decreasing pointwise tails outside a fixed interval; the T² amplification is absorbed by the exp(−cT²y²) tails.

## 3. Direct norm estimates at resonance

Let φ be a nonzero Schwartz annular Littlewood–Paley kernel. Taylor expansion through degree seven, with the uniform eighth absolute moment, gives uniformly on compact u-intervals
t⁸ (φ_t*h_T)(tu)=Σ_{j=0}^7 (−1)^j μ_j(h_T)t^(7−j) φ^(j)(u)/j!+O(t^(−1)).
The far contribution to this expression is O((t/M)^7) by its mass and sup norm of φ_t. Choose an interval where |φ^(7)| is bounded below. For fixed sufficiently large t₀ and sufficiently small η>0, every dyadic t between t₀ and ηM has a uniform lower bound on |t⁸(φ_t*F_T)(tu)| on that interval for all large T. Thus t^(−s)||φ_t*F_T||_τ≥c>0 and ||F_T||_B^τ≥c log M.

For the Gaussian radial maximal function H, individual bounded-mass near atoms satisfy H g_ε(x−a)≤C/(ε+|x−a|). The amplified co-centered difference instead satisfies
H[T²(g_ε−g_{2ε})](x)≤C/(ε+|x|)^3.
Convolve both with g_λ. The resulting squared radii differ by 3ε², and ∂_u g_{√u}=(1/4)∂_x²g_{√u}; use |∂_x²g_r(x)|≤C/(r+|x|)^3 for r≥ε, and T²ε²=1. These bounds have uniformly bounded p-th power integrals over any fixed interval at p=1/8.

Off a sufficiently large fixed interval, Taylor expand g_t(x−y) in y through degree seven over |y|≤|x|/2. Uniform bounds |g_t^(j)(z)|≤C_j|z|^(−j−1) away from zero, the eighth absolute moment, and rapid tails give
H h_T(x)≤C[|x|^(−9)+Σ_{j=0}^7 |μ_j(h_T)| |x|^(−j−1)]≤C|x|^(−8)
when |x|≤8M. Completing the truncated moments costs O(|x|^(−9)); the complementary convolution is bounded by the sup norm of the rapidly decreasing tail times ||g_t||₁. The far atom's p-th power maximal integral on |x|≤8M is O(|A_T|^p M^(1−p))=O(1). For |x|>8M, expand the full F_T instead. All moments through seven vanish, its eighth absolute moment is O(M), and its tail beyond |y|>|x|/2 is O(|x|^(−9)) (distance from the far center is at least 3|y|/4). Hence H F_T(x)≤CM|x|^(−9). Integration gives ||F_T||_Hp^p≤C(1+log M). Combining lower and upper estimates proves ||f_T||_B/||f_T||_Hp≥c(log M)^s→∞.

For p near 1/8 use 3p<1 and 9p>1. The same estimates yield near-resonance lower growth |1/p−8|^(−s) by selecting h with log M comparable to |1/p−8|^(−1); the factors M^(1/p−8) stay bounded above and below. A9's established nonresonant upper yields matching rate under that theorem's hypotheses.

## 4. Scope and verification

The three named polynomial and nonzero checks in [Lean](../sims/FixedWidthK7_30.lean) pass in Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. Analysis above is a direct proof, not a Lean formalization. Compared with [the earlier construction](fixed-lattice-K7-eight-agent30.md), this version changes the mechanism from increasing a wide radius to fixed widths and a co-centered difference; it requires no divisibility of κ. The corresponding sharp threshold still lies in [6,8]. The argument does not assert a general construction for all odd K: that would require real rational distinct slopes with the relevant vanishing elementary symmetric functions, or a new exact quadrature family.
