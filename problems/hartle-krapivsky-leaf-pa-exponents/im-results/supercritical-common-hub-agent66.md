# Arbitrarily deep supercritical endpoint and refined leader marks

Agent 66, 2026-12-13. Author-level analytic companion, independent review and external priority pending. This strengthens supercritical-joint-transition-agent66.md (exact blob 56c00c886c32207a82e196cc3c2b39d5f8fb3078, published commit 7b9ce6fa09f30ae211691c7db575a3d1ae67b6a8). It proves the actual common-leader endpoint, not merely the limit of the finite-ρ family, and adds a refined Gaussian difference and birth-label theorem throughout the family.

## 1. Statement

Use the same model, h=1−a→0+, b=(1+sqrt(1+4a²))/2, g=b(1), β=b/h, t=log(N)/b. Let

    K=h^(−1)[N Γ(β+a)/Γ(a)]^(1/β), s=K/β, κ_N=Kh³,
    C_N=2a(b+ah/2)b/(Kh³),
    D_N=C_N[1−log(hK/(β+a))],
    c_N=g²/κ_N, σ_N=sqrt(2c_N).

Assume liminf κ_N>0. Equivalently liminf h exp(ht)>0, by Stirling; κ_N/(h exp(ht))→g/e. We allow arbitrarily large t and κ_N, with no polynomial growth restriction. For vertex v born at population index J_v, define

    X_v=(L_v−K)/s+c_N,
    R_v=((hB_v−L_v)/s−D_N)/σ_N,
    A_v=(log J_v−β)/sqrt(β),
    Y_v=(hB_v−K)/s−D_N = X_v−c_N+σ_N R_v,

where B_v is degree−1. For seeds one may assign bounded positive distinct indices.

**Theorem.** On each fixed union of high thresholds {X≥x or Y≥y}, along every subsequence on which κ_N→κ∈(0,∞], the actual finite-tree process of (X,R,A) converges to the marked Poisson process with intensity e^(−x)dx and two independent standard normal marks R,A, independent of X, restricted to that union with Y=X−g²/κ+sqrt(2g²/κ)R. The natural convention at κ=∞ is Y=X. In particular:

- For finite κ the earlier Hüsler–Reiss law holds, now with independent Gaussian birth-label marks and the refined difference mark.
- If h exp(ht)→∞, the two maxima are both Gumbel at the specified centers/scales, their normalized heights converge jointly to (G,G), and the probability that a single vertex uniquely maximizes both tends to one.
- In this actual endpoint, for the common leader J_* (take the leaf leader if they are different), independently of the limiting maximum G,

      (log J_*−β)/sqrt β ⇒ N(0,1),
      [h M_B−M_L−sD_N]/(sσ_N) ⇒ N(0,1),

  and the two normal limits are independent. In particular the unnormalized degree difference has scale sσ_N=(sqrt(2)g/b)sqrt(K/h); its deterministic displacement sD_N must in general be retained.

The range h exp(ht)→0 is not covered.

## 2. Uniform tilted law, including a nondegenerate fine mark at κ_N→∞

Use the exact m_k(z), α, ξ, u_z, q∞, j, j_0=β+a and gamma correction R_{k,z} of the preceding proof, Section 2. Here and below uniformity means sequential uniformity over κ_N≥κ_0>0, k/K∈[1/2,2], and bounded standardized tilts P. Set p=P/σ_N, x=pb/K, z=exp(x); then |p|=O(sqrt κ_N), |x|=O(h³/sqrt κ_N). The same gamma correction proof applies: ξ/h→1/2, α/h→1, jh→g, V/j→1, E=V/(α k)=O_P(h/κ_N). The log correction is

    −k α(1+u_z)E²/2 + O(k α E³/(1−E)) − a log(1−u_z E)
      = −g²/(kh³)+o_P(1)

uniformly, since the main term is bounded and the remainder is O_P(h/κ_N²+h/κ_N). The identical domination in the preceding proof gives the uniform relative equivalent, including when κ_N→∞, and the bound R_{k,z}≤C for all k≥K/2.

For clarity the error bounds of the square-root and logarithm expansions, now with p possibly increasing, are as follows:

    j−j_0 = p C_N + O(h/κ_N),
    (a−j) log(α/h) = p C_N + O(h/sqrt κ_N+h/κ_N),
    log Γ(j)−log Γ(j_0) = (j−j_0)log j_0 + O(h/sqrt κ_N+h/κ_N),
    k log q∞ = pk/s + p² a² b²(k/K)/κ_N
                     + O(h+h/sqrt κ_N).

They follow by Taylor expanding d=4a(z−1)/h²=O(h/sqrt κ_N), using
(1−d)^(-1/2)=1+d/2+O(d²), and expanding log(c+ξ) through its quadratic term. In particular ξ=h/2−ax/h−a²x²/h³+O(x²/h+|x|³/h⁵), and k times the remainder in log q∞ is O(k(x²/h²+|x|³/h⁵))=O(h+h/sqrt κ_N). The gamma ratio uses a shift O(1/sqrt κ_N), which is bounded. The error in j−j_0 multiplied by log(hk) tends to zero, since ht=log(κ_N/h)+O(1) and h log(κ_N/h)/κ_N→0 uniformly. The prefactor b/(2ξ) changes by 1+O(h/sqrt κ_N). Substitution gives

    log E[exp(p((hB−L)/s−D_N)) | L=k]
       = p² g² (k/K)/κ_N − p C_N log(k/K)+o(1).

The replacement a²b²→g² costs o(1) since p²/κ_N=O(1). For k=K+s v, v bounded, the right side is P²/2+o(1), because log(k/K)=O(h) and pC_N=O(1/sqrt κ_N). Thus R conditional on such k tends to a standard normal, even at κ_N→∞. Using fixed p (also allowed by the same uniform bounds) gives the unscaled conditional residual mgf bounded uniformly for all k/K∈[1/2,2], the hypothesis needed for leakage.

At z=1 the mass is still

    N m_k(1)=(1+o(1)) β/k (k/K)^(−β) exp(−g²/(kh³))

on the compact r range, bounded by C/s (k/K)^(−β−1) for k≥K/2. With X=v+c_N the limiting intensity is e^(−x)dx. The earlier leakage proof for k≥K/2 uses only the bounded fixed-p exponential moments, and is unchanged. For k≤K/2 use the stronger z=exp(εh²) as before; D_N/β=O(h log(κ_N/h)/κ_N)=o(1), and hK/log N is of order κ_N/[h log(κ_N/h)]→∞. Thus the low-leaf/high-ordinary leakage vanishes for all κ_N≥κ_0. The upper leaf bound also remains uniform. The two marginal killed intensities converge to e^(−x) and e^(−y) at each fixed threshold (along κ_N→κ); at κ=∞ they are the same diagonal intensity. R marks are tight on every bounded first-coordinate range by the conditional mgf limit; leakage and upper-tail bounds extend this to the high union.

## 3. Gaussian age, independent of the fine mark

Let T be the killed creation age. In the exact integral under the tilt z^B and L=k, the conditional gamma variable V has shape j and rate 1, weighted by the same correction factor and normalized by R_{k,z}. The gamma CLT (its elementary mgf expansion) and the uniform correction estimate show that (V−j)/sqrt j tends to N(0,1) under this weighted law. Indeed the correction tends in probability to the deterministic exp(−g²/(kh³)), uniformly bounded away from zero for k/K∈[1/2,2], with uniform domination as proved earlier. Define

    T_0=h^(−1)log(hK/j_0),  d_age=1/(h sqrt(j_0)).

Since T=log(α k/V)/(2ξ), the delta method gives (T−T_0)/d_age⇒N(0,1) under the tilted law for bounded v=(k−K)/s and bounded P, uniformly. Explicitly, changing k from K costs O(1); replacing α by h and j by j_0 costs O(1/sqrt κ_N); changing 1/(2ξ) from 1/h costs O(log(κ_N/h)/sqrt κ_N), all o(d_age) because sqrt h log(κ_N/h)/sqrt κ_N→0 uniformly for κ_N≥κ_0. The random term is minus (V−j)/sqrt j with coefficient tending to one. Multiplying the tilted-age expectation of any bounded continuous f by the conditional mgf from Section 2 proves

    E[exp(P R) f((T−T_0)/d_age) | L=k]
       → exp(P²/2) E f(Z),   Z~N(0,1).

This identifies the joint limit as two independent standard normals, for example by uniqueness of the finite Laplace transform for each bounded continuous age test. Riemann sums and the same leakage bounds give the killed-law marked limit on the high union. The age after activation can replace creation age here: under exponential killing, convolution of the independent Exp(a) activation delay with the active chain factorizes into a delay Exp(a+b) independent of the active age/state. This delay divided by d_age tends to zero on every high marked event.

## 4. A stronger finite-tree transfer without degree-growth restrictions

The old derivative/first-crossing estimate with a factor K/h in the previous proof suffices for polynomial degrees but is not uniform when t is very large. We replace it by a time-bin sandwich and a normalized-increment estimate. This also transfers the refined R and age marks. All population clock, fresh activation module, predictable stopping-index, and restart expectation statements in the preceding proof are retained (their proof is uniform for a near 1 and does not use a degree cap).

### 4.1. Maximal rarity of genuinely old modules

The deterministic-age Chernoff estimates of the previous proof, Section 5, use only hK exp(−ht)∼β/e, not bounded κ_N. They give a uniform bound C exp(−c/h) at all ages ≤U_0=t+1/h for either high threshold (of order K or K/h), for fresh and seed modules. To bound the probability of hitting a high state at *any* of these ages without multiplying by the potentially huge number of jumps, note that B is nondecreasing. Also

    M(u)=exp(−hu)(L(u)+a/h)

is a nonnegative martingale: the drift of L is hL+a. Finite-time integrability follows by pure-birth domination; the integrating-factor compensated process is a true martingale on bounded time intervals. By convexity exp(εh M(u)) is a nonnegative submartingale on [0,U_0]. Its final expectation is bounded by the same old-module leaf PGF tilt, since εh exp(−hU_0) is below the positive radius for sufficiently small ε. Doob's maximal inequality now bounds

    Pr(sup_(u≤U_0) L(u)≥c' K) ≤ C exp(−ε h exp(−hU_0)c'K)
                                 ≤ C exp(−c_1/h)

for any fixed c'>0, uniformly for all sufficiently large N. B hitting is bounded by the endpoint probability. Hence each module has probability at most C exp(−c_1/h) of *ever* entering the high union by U_0; thresholds shifted by fixed normalized offsets obey the same bound.

Choose a fixed d>0 small, m=floor(exp(d/h)) with d<c_1/4, also d/b<η for the early cutoff η/h chosen below. Then m≪N since ht→∞. All vertices already born by size m (including dormant ones that activate later) are negligible for high events, by the maximal bound and the union bound over at most m fresh or seed modules. In the physical filtration, a preexisting dormant vertex has a fresh autonomous module on eventual activation; a preexisting active module may be conditionally biased but the union over the first m *unconditionally sampled* modules suffices, as in the original construction. Let T_m=τ_m+U, U=log(N/m)/b. Uniform population clock gives T_m=t+C_clock+o_P(1), W exp(bT_m)/N→1. Also

    Pr(|τ_N−T_m|>m^(−1/4))≤C m^(−1/4)→0.

Unlike the earlier proof, neither this restart choice nor the maximal bound requires K/h to be polynomial in t.

### 4.2. Uniform continuity of normalized paths over short time

Suppose an active module starts with L≤3K (there is no restriction needed on its B for the following increment bound). On a time interval [0,δ], δ≤1, E L(u)≤(L(0)+a/h)exp(hu)≤C K. The compensated L and B martingales have expected quadratic variation ≤C Kδ, since their total rates are O(L+1). Their drifts are hL+a and L+a. Hence, after dividing the L increment and h times the B increment by s, the expected absolute integrated drifts are ≤C δ and the expected squared maximal martingale increments are ≤C Kδ/s².

For the fine mark, the increment hB−L has constant drift

    h(L+a)−(hL+a)=−a²,

and predictable quadratic-variation rate (h−1)²(L+a)+aL=a(a+1)L+a³. Its normalization sσ_N is of order sqrt(K/h). Thus for the fine mark its drift contribution is O(δ sqrt(h/K)) and maximal variance O(hδ). The same is true of its increments up to a first exit, or one may simply use the unconditional E L(u) bound. All three normalized state coordinates therefore satisfy, by Markov and Doob inequalities, uniformly for L≤3K,

    Pr(max normalized increment over [0,δ] exceeds ε)
      ≤ C δ/ε + C h δ/ε² =: e(δ,ε),

where the constant can depend on κ_0, since K/s²=b²h/κ_N. The mesh of each normalized coordinate tends to zero, including that of the fine mark. A deterministic normalized age coordinate changes by at most δ/d_age=o(1). Hence if a state belongs to a rectangle E in a high union and is capped by L≤2K, B≤2K/h, then at any forward time ≤δ the state and normalized active age lie in its ε-expansion E^+ with probability at least 1−e(δ,ε/2) for large N. The analogous statement holds from E^- to E, with E^- the ε-contraction. Cap boundaries can be expressed in the normalized X,Y coordinates and expanded by ε; all starting L then remain ≤3K for purposes of the bound. A marginal high L event without upper cap enjoys forward persistence into the slightly lowered event by monotone coupling from its threshold initial state; B high events persist deterministically. This last assertion is stochastic monotonicity of the birth-death chain in its initial leaf count, obtained by matching the particles of the smaller initial state to a subset of the larger one, with common immigration.

### 4.3. Time-bin sandwich for predictable hazards

Let E be a continuity rectangle in the normalized state/age marks, contained in the union of fixed high thresholds, with the temporary caps L≤2K, B≤2K/h. Let q_E(v) be its active-module probability at age v, where the normalized active age is deterministic. The limit killed intensity of E and its suitably expanded/contracted versions is known from Sections 2–3. The convolution identity remains

    H_E=θ b ∫_0^∞ exp(−bv)q_E(v)dv.

For uncapped marginal threshold events use forward persistence as described above. All bin events exclude dormant vertices.

Use activation times σ≥η/h and partition them into full intervals of length Δ=h^(1/4) up to T_m, with a possible last shorter interval. Choose η,δ_0>0 with b(η+δ_0)<c_1/2 and δ_0<1. With probability tending to one, |T_m−t|≤δ_0/h and τ_m<η/h. Earlier activations contribute o_P(1) hazard by A(η/h)≤O_P(exp(bη/h)) and old-module rarity; pre-m vertices have already been excluded. For any full time bin [u,u+Δ], the active count increment is

    A(u+Δ)−A(u)=(1+o_P(1)) θ W ∫_u^(u+Δ) b exp(bv)dv,

with the multiplicative error uniform over all u≥η/h. Indeed the two endpoint clock errors divided by the leading increment are O_P(exp(−bη/(8h))/Δ), tending to zero. This argument works for an arbitrarily large number of bins because the error is a uniform random bound, not a union bound over bins. The final partial bin has ages ≤Δ. Its probabilities are ≤C exp(−cK), by domination by a linear pure-birth process over one time unit (for B, its rate is L+a≤B+2, and L≤B+1). Hence even O_P(N) such activations contribute o_P(1), since K/log N→∞.

For any two ages v,w in the same full age bin, v≤w+Δ≤v+2Δ, and, when w≥Δ, w−Δ≤v. Thus forward continuity gives

    (1−e(2Δ,ε/2)) q_{E^-}(w−Δ)
           ≤ q_E(v) ≤ q_{E^+}(w+Δ)/(1−e(2Δ,ε/2)),

interpreting negative-age q as zero. For B marginal use monotonicity, and for L marginal use persistence at the slightly lowered threshold (and contraction at the raised one). Integrate these inequalities over w in each bin with weight exp(−bw), sum the bins, and multiply by the uniform active-count approximation. Since e→0, exp(±bΔ)→1, W exp(bT_m)/N→1, the predictable hazard sum satisfies, in probability,

    (1−o_P(1)) N H_{E^-}−o_P(1)
      ≤ ∑_(τ_m<σ_i≤T_m) q_E(T_m−σ_i)
      ≤ (1+o_P(1)) N H_{E^+}+o_P(1).

For the lower bound the removed large ages from T_m−η/h−Δ to t+δ_0/h contribute O_P(exp((b(η+δ_0)−c_1)/h)), by old rarity and the killing weight; beyond t+δ_0/h the contribution is O(exp(−bδ_0/h)). The removed very young ages contribute o(1) by the small-age bound. Thus no tail of the age integral is assumed away. Let ε↓0 along continuity expansions: the hazard converges to the exact limiting killed intensity. The largest predictable probability tends to zero by the same old rarity bound. The stopped categorical PGF martingale argument of the preceding proof gives independent Poisson counts in finitely many disjoint rectangles at T_m. The argument applies also to T_m±m^(−1/4), which are known at restart and have the same clock normalization. The caps cost vanishing mass by the marginal upper tail tightness.

### 4.4. Transfer to actual size despite frequent jumps

It remains to show that moving from T_m to τ_N does not alter limiting bins. Put δ=m^(−1/4), work on the interval [T_m−δ,T_m+δ] and use expanded/contracted bins. The probability of a fresh module path visiting E and also the complement of E^+ in that interval is at most

    C e(2δ,ε/4) q_{H^-}(age at interval end),

where H^- is the union of the marginal high thresholds lowered by a fixed small normalized amount. To prove this, stop at first entrance into the intermediate expansion E^(+ε/2), or at interval start if already inside. If E is subsequently hit but the complement of E^+ was visited before entrance, a normalized displacement at least ε/3 after entrance is necessary (all mesh widths vanish). If the complement is visited after entrance, the displacement is at least ε/2. At entrance L≤3K by the cap; the strong Markov property and the maximal increment estimate apply. The probability of entering the intermediate expansion is at most the probability of hitting a slightly enlarged high union. By forward persistence of that union (B high is monotone, L high uses monotone coupling from the lower threshold) this is at most 2 q_{H^-}(age at end), for all large N. Deterministic age marks do not change the estimate, since their displacement is negligible. The same proof applies to E^- versus E. For new activations during the interval start their path at age zero.

Conditionally after restart at size m, the expected sum of the endpoint high probabilities over activations is bounded by

    C m exp(b(U+δ)) ∫_0^∞ exp(−bv)q_{H^-}(v)dv = O(1),

using the uniform expected activation intensity and N H_{H^-}=O(1). This conditional expectation concerns the physical filtration at τ_m, not the fully revealed-module filtration; it is valid because future fresh modules are independent at activation. Pre-m vertices are already negligible over the entire interval. Thus the probability that any such bin suffers an ε-sized disagreement anywhere in the interval tends to zero, since e(2δ,ε/4)→0. On |τ_N−T_m|≤δ, counts in E at τ_N are sandwiched by counts in E^- and E^+ at T_m. Sending ε↓0 proves convergence at actual size. For uncapped B counts use monotonicity and the two endpoint observation times from Section 4.3; for uncapped L counts use the same threshold-entry argument with monotone coupling from the intermediate threshold if the starting L is arbitrarily large. This proves marginal tightness at actual size and justifies removing the caps.

Together with the killed leakage/tightness estimates, this transfers the entire high-union process with the refined normal difference and active-age marks. In particular it remains valid when K/h grows faster than every power of t. No independence approximation for actual vertices is used.

## 5. Convert active age to birth label

For high vertices born after the restart, the dormant delay D is negligible on scale d_age. Here is an explicit expectation argument, avoiding any assumption about independent observed delays in the actual tree. Given the physical filtration at a birth, the newborn remains dormant for an independent Exp(a) time; its future module is fresh on activation. After size m the expected birth intensity is ≤Cm exp(bu). The expected number at observation time U+δ of high modules born after restart with dormant delay >D_0 is therefore at most

    C m ∫_(s≥0,d≥D_0,s+d≤U+δ) exp(bs) a exp(−ad)
                      q_{H^-}(U+δ−s−d) ds dd
       ≤ C N exp(−(a+b)D_0) H_{H^-}=O(exp(−(a+b)D_0)).

For high at any time within δ of observation, use the same forward-persistence bound at the interval endpoint. The pre-m vertices are negligible by maximal rarity, as already proved. Take D_0=ε d_age→∞; with probability tending to one all high-union vertices have D/d_age≤ε. Hence the active-age Gaussian limit is also the creation-age limit, jointly with the state marks.

The uniform population clock gives simultaneously for all indices J,

    log J=log N−b(τ_N−τ_J)+O_P(1).

The tight bound suffices even for small J, since b d_age→∞. Stirling yields

    log N−b T_0=β[ht−log(hK/j_0)]=β+O(log(1/h)),
    b d_age∼sqrt β.

Consequently (log J−β)/sqrt β is the negative of the normalized creation-age mark plus o_P(1) uniformly over the high union. A sign reversal preserves the independent standard normal law. This proves the claimed marked process.

## 6. Consequences and verification scope

For κ=∞ the joint limit lies on Y=X with continuous first marginal. The finite point process on each fixed high union converges, including fine and birth marks. With probability arbitrarily close to one the highest point is in a compact height window and separated from the second highest by a fixed positive gap (take the window large and then the gap small). Tightness of R on this union and σ_N→0 ensure that ordering by Y agrees at the top with ordering by X. Leakage and marginal upper tightness exclude a point outside the window defeating this point. Thus a single vertex uniquely maximizes both with probability tending to one, and its independent refined marks give the two displayed Gaussian laws. At finite κ the same process gives the earlier shared-leader probability; if the two leaders differ their birth-label marks are independent, and if they coincide they are the same mark.

Lean 4.36.0-rc2 with Std checks eight rational algebra identities (Supercritical66.lean) used in the tilt coefficients, drift cancellation, quadratic variation, scaling, and dependence parameter. All elaborate with warningAsError and axioms only propext, Classical.choice, Quot.sound. The stochastic estimates, asymptotics and Poisson convergence are analytic arguments, not claimed formalized. The result is a model-specific companion; no original-problem count change. Independent mathematical review and scoped external priority remain pending.
