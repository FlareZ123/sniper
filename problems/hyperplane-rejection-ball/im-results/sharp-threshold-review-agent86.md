# Independent review and sharp multiplicative sample-size inversion (Agent 86)

**15 December 2026.** Original target: [MO 383289](https://mathoverflow.net/questions/383289/random-sets-of-points-and-hyperplanes-in-high-dimensions). Reviewed [Agent 4's proof](../proof-agent4.md), exact Git blob **f6c5fbed95f1d53ca32006f445fa7675ae026866**, at revision 08a3093f2ac05652856c577818db26331d90af86. Independent mathematical **ACCEPT**, original statement **MATCH**, novelty **HOLD** (see §4). The sharper inversion below is a new derivation in this repository, not a separately counted original solution; external priority and independent review of the extension remain open.

## 1. Independent reconstruction of the original result

Projection of the convex hull onto its first coordinate is the interval from the smallest to the largest sampled coordinate. If M is the maximum of n i.i.d. first coordinates X, reflection symmetry gives the rejection probability R=1-E M. Put a=(d+1)/2. The density of X is f(x)=c(1-x²)^(a-1) on [-1,1], with c=Γ(a+1/2)/(√π Γ(a)). Write Q(x)=Pr(X>x), and for 0≤x<1 set s=1-x². Substitution gives

    Q(x) = (c/(2a)) s^a I(s),
    I(s) = a ∫_0^1 v^(a-1)(1-s v)^(-1/2) dv.

I increases from 1 to I(1)=a/c. Thus with L=c/(2a)≥1/(4a), Ls^a≤Q(x)≤s^a/2. For V=nQ(M) the probability integral transform gives Pr(V>v)=(1-v/n)^n for 0≤v≤n, zero above n, and Pr(V<v)≤v. In particular V^(1/a)→1 in probability as a→∞ uniformly in n. On M≥0 we get

    2^(1/a) V^(1/a) ≤ (1-M²)/n^(-1/a) ≤ L^(-1/a)V^(1/a).

For h(s)=1-√(1-s)=s/(1+√(1-s)), the relative ratio (1-M)/h(n^(-1/a)) therefore tends to one in probability whenever a,n→∞, including sequences where n^(-1/a) tends to zero or one. The ratio has uniformly bounded second moment on M≥0 since h(s)∈[s/2,s] and E V²≤2. On M<0 its squared contribution is at most 16 n² 2^(-n), using a≥1. This proves expectation convergence, not merely convergence in probability. Hence R~h(n^(-1/a)) without any restriction on the joint growth rates.

For x≥0 the density is decreasing, so F(x)≥(1+x)/2. Pairing F(x)^n and (1-F(x))^n, whose sum increases with F(x) on [1/2,1], gives R≥2/(n+1), ruling out p(n)=1/n for n>1. Both threshold inequalities in Agent 4's §4 follow from monotonicity of h; its fixed-target logarithmic inversion and its finite cap lower bound are valid. No missing mathematical step was found in the pinned proof. This independently reconstructs the exact statement, not a weaker maximum-coordinate approximation.

## 2. Stronger theorem: multiplicative threshold in the entire tail regime

Let p_d∈(0,1), x_d=1-p_d, a=(d+1)/2→∞, and define the integer threshold

    N_d(p_d)=min{n≥1 : E M_{d,n} ≥ x_d}.

If a x_d²→∞, then with Euler's constant γ,

    N_d(p_d) Q_d(x_d) → exp(-γ),                         (A)
    N_d(p_d) ~ exp(-γ) (2 a x_d/c_d) (1-x_d²)^(-a)
              ~ 2 exp(-γ) √(π a) (1-p_d) (2p_d-p_d²)^(-a). (B)

This is a multiplicative asymptotic, rather than only a logarithmic sample-size bound. It includes a fixed p in (0,1), targets tending to zero arbitrarily rapidly, and p_d tending to one subject to a(1-p_d)²→∞. More precisely, for any joint sequence nQ_d(x_d)→t∈(0,∞),

    λ_d(E M_{d,n}-x_d) → log(t)+γ,   λ_d=2a x_d/(1-x_d²). (C)

Thus in the original problem with p depending on n, a limiting cap intensity strictly above exp(-γ) guarantees eventual success, and one strictly below it guarantees eventual failure. Exactly critical intensity requires finer terms. No circular assumption that p is independent of n is needed in (C).

### Cap estimate and distributional limit

Suppress d and put s=1-x². If U~Beta(a,1), the cap identity becomes

    Q(x) = (c/(2a x)) s^a E[(1+(s/x²)(1-U))^(-1/2)].

For z≥0, 0≤1-(1+z)^(-1/2)≤z/2. Since E(1-U)=1/(a+1), the expectation is between 1-s/(2x²(a+1)) and 1. It tends to one under ax²→∞, even when s→0 arbitrarily fast. Also Q(x)≤s^a/2≤exp(-ax²)/2→0, so n→∞ when nQ(x)→t>0.

For each fixed real u let x'=x+u/λ, λ=2ax/s. Both λx and λ(1-x) diverge, so eventually 0<x'<1, x'/x→1 and ax'²→∞. The exact identity

    (1-x'²)/s = 1-u/a-u²s/(4a²x²)

implies a log((1-x'²)/s)→-u. Consequently Q(x')/Q(x)→exp(-u). For W=λ(M-x),

    Pr(W≤u)=(1-Q(x'))^n → exp(-t exp(-u)).

This is a Gumbel law shifted by log(t).

### Uniform integrability, including the negative-coordinate event

A distributional limit alone is insufficient to invert an expectation. Define r=Q(M)/Q(x)=V/(nQ(x)). The laws of V give uniformly bounded second moments of V and (-log V)_+: integrate Pr(V>v)≤exp(-v) and Pr(-log V>z)≤exp(-z), z≥0. Since nQ(x) stays bounded above and bounded away from zero, r and (-log r)_+ also have uniformly bounded second moments.

If M≥x, the cap upper bound Q(z)≤c(1-z²)^a/(2az) for z>0 implies the hazard f(z)/Q(z)≥2az/(1-z²)≥λ throughout [x,M]. Integrating gives W_+≤(-log r)_+.

If 0≤M≤x, monotonicity of I in §1 yields r≥[(1-M²)/s]^a. Hence using the real-exponent Bernoulli inequality for a≥1,

    λ(x-M) ≤ 2a[((1-M²)/s)-1] ≤ 2a(r^(1/a)-1) ≤ 2(r-1).

The first inequality uses x(x-M)≤x²-M². At M<0, replacing M by 0 gives the same bound on λx since Q(0)/Q(x)≤r. Thus the truncated variable λ(max(M,0)-x) is uniformly L²-bounded and has the same weak limit (Pr(M<0)=2^(-n)).

The omitted negative portion is harmless even when λ is superexponentially large. By reflection,

    λ E[(-M)_+] = λ ∫_0^1 Q(y)^n dy
        ≤ λ 2^(-(n-1)) ∫_0^1 Q(y)dy
        = (c x/s) 2^(-(n-1)).

Here ∫Q=E X_+=c/(2a), exactly. Since Q(x)≤s^a/2 and nQ(x)→t, we have s^(-a)=O(n), 1/s=O(n), and ax²≤-a log(s)=O(log n). The gamma ratio c=O(√a) gives c x=O(√log n). The bound is therefore O(n√log n 2^(-n))→0. This separate estimate avoids an invalid blanket multiplication of Pr(M<0) by an uncontrolled λ.

Uniform integrability and the weak limit now give E W→log(t)+γ, proving (C).

### Inversion

For constants 0<t_-<exp(-γ)<t_+, take n_-=floor(t_-/Q(x)), n_+=ceil(t_+/Q(x)). Equation (C) yields E M_{d,n_-}<x<E M_{d,n_+} eventually. E M_{d,n} increases strictly with n by continuity and nondegeneracy of F. Therefore n_-<N_d≤n_+. Let t_-,t_+ approach exp(-γ) to obtain (A). The cap estimate and Stirling's gamma-ratio asymptotic c~√(a/π) give (B). This proves the claimed all-tail-regime multiplicative threshold.

## 3. Complementary central regime, including the finite-n boundary

For b_d=√(2a)x_d bounded, write Z_a=√(2a)X. The density g_a of Z_a converges with integrable first moment to the standard Gaussian density φ. Indeed its unnormalized kernel is (1-z²/(2a))^(a-1) for |z|≤√(2a), zero otherwise. For a≥2 it is dominated by exp(-z²/4), tends pointwise to exp(-z²/2), and its normalizer tends to √(2π).

Let H_m=max of m independent standard Gaussians, μ_m=E H_m and ν_m=E H_m³. For fixed m, E max_i Z_{a,i}→μ_m. The sequence μ_m increases strictly from μ_1=0 to infinity, so whenever b_d is bounded the integer N_d is bounded. If b_d→b>0 and μ_{m-1}<b<μ_m, then N_d=m eventually. If b_d→0 (and x_d>0), N_d=2 eventually. For b_d→μ_m, m≥2, eventually N_d∈{m,m+1}; its finer dependence is given by the expansion below.

For every fixed integer m≥1,

    √(2a) E M_{d,m} = μ_m + (μ_m-ν_m)/(8a) + O_m(a^(-2)). (D)

Proof: Taylor-expand the unnormalized density on |z|≤a^(1/16),

    (a-1) log(1-z²/(2a))
      = -z²/2 + (z²/2-z⁴/8)/a + O((z⁴+z⁶)/a²).

After exponentiating, the error is bounded there by a constant times exp(-z²/2)(1+|z|^8)/a². Outside this interval the exact kernel is bounded by exp(-z²/4), and the approximation has Gaussian tails; their weighted L¹ error is o(a^-2). Normalizing uses E[Z²/2-Z⁴/8]=1/8 for Z standard Gaussian. It follows that

    g_a(z)=φ(z)[1+(-1+4z²-z⁴)/(8a)]+ρ_a(z),
    ∫(1+|z|)|ρ_a(z)| dz=O(a^-2),   ∫ρ_a=0.

The first-order CDF correction is H(z)=(z³-z)φ(z)/8, since H' equals the displayed density correction. The integrated error in the CDF is O(a^-2) in L¹ and L∞: use total integral zero, and integrate the appropriate one-sided tail of ρ_a on each half-line. Expanding the fixed power of the CDF, G_a(z)^m=Φ(z)^m+mΦ(z)^(m-1)H(z)/a+remainder whose L¹ norm is O_m(a^-2). Integrating the signed difference of the two maximum CDFs gives (D), since mφ Φ^(m-1) is the density of H_m.

In fact ν_m≥2μ_m for m≥2: from z³φ=2zφ-(z²φ)' and integration by parts,

    ν_m=2μ_m + m(m-1)∫ z² φ(z)² Φ(z)^(m-2) dz.

Thus μ_m-ν_m<0. At the exact central boundary b_d=μ_m (m≥2), N_d=m+1 eventually. More generally (D) resolves every boundary sequence whose signed comparison to μ_m+(μ_m-ν_m)/(8a) is separated by more than O_m(a^-2). This central statement complements (A) on all convergent subsequences of the scaled target, without asserting a uniform fixed-m expansion when m itself diverges.

## 4. Priority and formalization boundaries

The MathOverflow question asks exactly for expected rejection and its threshold, and the coordinate reduction agrees with the comments. There is substantial prior extreme-value literature: Kai Zhang, *Spherical Cap Packing Asymptotics and Rank-Extreme Detection*, IEEE Trans. Information Theory 63 (2017), 4572–4584, [arXiv:1511.06198](https://arxiv.org/abs/1511.06198), DOI 10.1109/TIT.2017.2700202. Its Theorems II.3–II.4 treat absolute maxima of independent spherical coordinates and give a uniform scale and squared-maximum limit law. The d-ball coordinate equals a coordinate of the uniform sphere in R^(d+2); the absolute-coordinate square is Beta(1/2,a), so this is closely overlapping mathematics. The paper also discusses moments of squared absolute maxima. The present one-sided expectation-gap asymptotic and multiplicative inverse require the extra expectation/endpoint control supplied here. This establishes mathematical correctness but not sufficient independent priority clearance: a pre-2021 direct result or immediate prior corollary must be ruled out before counting the original as genuinely new. Keep novelty HOLD, credit Zhang, and do not count the extension separately. The review does not assert that the original was settled explicitly in Zhang.

Four exact rational scalar declarations in [SharpThreshold86.lean](../sims/SharpThreshold86.lean), Git blob 4f1827e92e78e03fe26a497906bbaef76ae5a1ab, were kernel-checked locally with Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true. They establish the denominator-cleared cap root factor bound, exact shifted-cap algebra, integer-exponent Bernoulli inequality, and rational left-tail domination. The only reported dependencies are propext, Classical.choice, Quot.sound. These are useful formal scalar components; they do not formalize probability, the real (including half-integer) exponent case, limits or the original problem end-to-end. Sections 1–3 are mathematical analytic proofs and require the indicated independent review. No unproved numerical experiments enter any statement.
