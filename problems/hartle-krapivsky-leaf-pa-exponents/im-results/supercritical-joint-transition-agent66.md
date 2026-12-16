# Joint extreme-value transition from independent leaders to the common hub

Agent 66, 2026-12-13. Author-level theorem and analytic proof; independent review and external priority checks pending. This is a new triangular-array companion to the verified original leaf-PA question, not a second resolution of that question.

## 1. Statement

Consider the leaf-preferential attachment tree of the dossier, from a fixed finite seed. The parameter is constant within each tree of size N, but varies across trees: a=1-h, 0<h→0. Write B=degree−1, L=leaf degree, b=(1+sqrt(1+4a²))/2, g=b(1), β=b/h, t=log(N)/b. Suppose

    h exp(ht) → ρ ∈ (0,∞).

Define the deterministic centering and scale

    K = h^(-1) [N Γ(β+a)/Γ(a)]^(1/β),
    s = K/β,  κ_N=Kh³,
    C_N = 2a(b+ah/2)b/(Kh³),
    D_N = C_N [1-log(hK/(β+a))].

Stirling gives log(hK)=ht+log β−1+O(h log(1/h)), so κ_N→κ=gρ/e, s→∞, and D_N=O(log(1/h)). Set c_*=g²/κ=ge/ρ and σ²=2c_*. For every vertex v set

    X_v=(L_v-K)/s+c_*,
    Y_v=(hB_v-K)/s-D_N.

**Theorem.** On sets {X≥x or Y≥y}, for any fixed x,y, the bivariate extremal point process of the actual finite tree converges to the marked Poisson process with intensity e^(−x) dx in its first coordinate and conditional second coordinate

    Y=X−σ²/2+σ Z,       Z~N(0,1),

independent marks. In particular the maxima have joint CDF

    exp{−exp(−x) Φ((y−x)/σ+σ/2)
        −exp(−y) Φ((x−y)/σ+σ/2)}.

This is the Hüsler–Reiss family (the distribution class is known; the model-specific transition is the assertion here). Both margins are standard Gumbel. The probability that the maxima are at the same vertex converges to

    p_σ = E[1/A(W)],
    W~N(−σ²/2,σ²),
    A(w)=Φ(w/σ+σ/2)+exp(−w)Φ(−w/σ+σ/2).

It lies strictly between 0 and 1, and the family has p_σ→1 as σ↓0, p_σ→0 as σ↑∞. These last statements concern the limits of the finite-ρ family, not a claimed uniform theorem on arbitrary paths ρ_N→0 or ∞.

Thus the noncompact supercritical side has a new transition at h exp(h log N/b) of order one, equivalently h log N/b approximately log(1/h). The bounded (1−a)log N windows do not see it. There is also a growing relative centering offset D_N between the two normalized heights. Merely using the fixed-a proportionality B≈L/h at extreme scale would miss this law.

## 2. Exact tilted killed local mass

Use the creation-started autonomous chain (L,B)=(0,0), upward L,B→L+1,B+1 at rate L+a and downward L→L−1 at rate aL. Independently kill at an exponential age T of rate b. Its exact generating function at deterministic age u is (cf. marked-leaders-agent66.md, blob 98a79bb65ae58b19c02e65f7f8cd20782488dffa)

    G_u(z,y)=exp(−ahu/2)[cosh(ξu)+(c−zy)sinh(ξu)/ξ]^(−a),
    c=(1+a)/2, ξ²=h²/4−a(z−1).

This follows by solving the one-particle birth-death Riccati equation with a birth-count weight z, and exponentiating the immigration integral (immigration rate a, weighted by z as well). In the real tilts below ξ>0 and the denominator stays positive in the domain used. For bounded real p put x=pb/K, z=exp(x), d_z=c+ξ, α=2ξ/d_z, u_z=1−α, q∞=z/d_z, j=(b+ah/2)/(2ξ)+a/2, j_0=β+a. All are positive for sufficiently large N except that p may have either sign; 0<α<1. Coefficient extraction in y, followed by E=exp(−2ξT), gives exactly for k≥1

    m_k(z):= E[z^B 1_{L=k}]
      = [b/(2ξ)] (a)_k/k! α^(a−j) Γ(j) k^(−j) q∞^k R_{k,z},
    R_{k,z}= E_{V~Gamma(j,1)}[
        1_{V<α k} exp(V) (1−E)^k (1−u_z E)^(−k−a)],
    E=V/(α k).

Indeed the factor independent of y in the denominator of G is
d_z exp(ξT)(1−u_z E)/(2ξ), and the geometric coefficient parameter is q∞(1−E)/(1−u_z E). Integrating the extracted coefficient against b exp(−bT)dT and substituting V=αkE gives the formula. At z=1 we have α=h, u_z=a, j=j_0, q∞=1.

### Uniform gamma correction

For r=k/K∈[1/2,2] and p in a fixed bounded real interval, α/h→1, jh→g, V/j→1 in probability (variance j), and E=O_P(h). Expand the logarithm of the correction integrand on the gamma-typical set:

    V+k[log(1−E)−log(1−u_z E)]−a log(1−u_z E)
      = −k α(1+u_z)E²/2 + O(k α E³/(1−E)) + o_P(1)
      = −g²/(kh³)+o_P(1).

The remainder estimate follows by the logarithmic series and 1−u_z^n≤nα. These estimates are uniform on the stated compact ranges, also along arbitrary subsequences. For domination use

    log(1−E)−log(1−u_z E) ≤ −α E−α E²/2.

On E≤1/2 the integrand is bounded by 2^a. On 1/2<E<1 it is at most α^(−a) exp(−kα/8), uniformly negligible for k≥K/2, including arbitrarily large k. Hence

    R_{k,z}=exp(−g²/(kh³))(1+o(1))    [r∈[1/2,2]]

and R_{k,z}≤C uniformly for all k≥K/2. With the uniform Stirling ratio (a)_k/k! = k^(a−1)(1+O(1/k))/Γ(a), it follows that

    N m_k(1)=(1+o(1)) β/k (k/K)^(−β) exp(−g²/(kh³))

on the compact range. For v=(k−K)/s bounded this implies

    N s m_k(1) → exp(−v−c_*).

For all k≥K/2 the upper bound N m_k(1)≤ C/s (k/K)^(−β−1) holds. Summing by integral comparison gives limsup_N N Pr((L−K)/s≥A)≤C exp(−A) for each fixed A≥0.

## 3. Conditional Gaussian mark at the precision of the extremes

Uniformly for bounded p and r∈[1/2,2], x=pb/K=O(h³). Taylor expansion of the positive square root gives

    ξ=h/2−ax/h−a²x²/h³+O(x²/h+x³/h⁵),
    j−j_0=p C_N+O(h),
    log(α/h)=−2ax/h²+O(h²),
    (a−j)log(α/h)=p C_N+O(h),
    log Γ(j)−log Γ(j_0)=(j−j_0)log j_0+O(h),
    log q∞=x/h+a²x²/h³+O(x²/h²+|x|³/h⁵).

For the gamma ratio use Stirling uniformly for bounded shifts; in the last formula 1+a/h=1/h is exact. The errors multiplied by k in the last line tend to zero. The change in the logarithmic gamma correction from Section 2 is o(1), uniformly, because both corrections are bounded away from zero on this compact range. Taking the ratio m_k(z)/m_k(1) therefore gives

    log E[exp(p((hB−L)/s−D_N)) | L=k]
      = p² g² (k/K)/κ − p C_N log(k/K) + o(1).

In detail the terms from α^(a−j), Γ(j), k^(−j) are p C_N(1+log j_0−log(hk))+o(1); errors O(h) multiplied by log k are o(1). The q∞^k term is pk/s+p²g²r/κ+o(1). The prefactor b/(2ξ) changes by 1+O(h).

For bounded v=(k−K)/s, the residual (hB−L)/s−D_N thus converges to N(0,2c_*), by moment generating functions, uniformly over bounded v in the sequential sense. The same calculation gives a bounded conditional exponential moment at every fixed real p on all r∈[1/2,2]. Together with the local mass, Riemann sums show that the measures N Pr((X,Y)∈·) of the killed chain converge on bounded first-coordinate ranges to e^(−x)dx with Y=X−c_*+σZ.

## 4. No leakage from vertices with much smaller leaf degree

To conclude joint extremes we must rule out Y-high vertices that are outside every bounded first-coordinate range. Fix y. For K/2≤k≤K−As (v≤−A) choose p>2. The conditional mgf bound of Section 3 gives

    Pr(Y≥y | L=k) ≤ C exp(−p(y−v)).

Since −log r≤2(1−r) on [1/2,1], the leaf bound is N m_k(1)≤C/s exp(−2v). Summation bounds the limsup of the relevant tilted mass by C_y exp(−(p−2)A).

For k≤K/2 a stronger tilt is needed. Take z=exp(εh²), with ε>0 fixed sufficiently small. Then ξ≥h/4 and

    log q∞ ≤ (3/2) εh

for all large N, by the square-root expression (the ratio of the limiting coefficient to ε tends to 1 as ε↓0). At every deterministic age u>0, the exact conditional PGF satisfies

    E[z^B | L(u)=k] ≤ exp(a(h/2−ξ)u) q∞^k.

To see this, write A_u(z)=cosh(ξu)+c sinh(ξu)/ξ and
q_u(z)=z/(c+ξ coth(ξu)); the conditional PGF is (A_u(1)/A_u(z))^a(q_u(z)/q_u(1))^k. The cosh ratio is at most exp((h/2−ξ)u); for sinh(ξu)/ξ use its integral of cosh, giving the same bound. Also 2ξ/(exp(2ξu)−1)≥h/(exp(hu)−1), since w/(exp(wu)−1) decreases in w. As c+ξ≤1, this gives q_u(z)/q_u(1)≤q∞. Killing by b, the expectation on {L≤K/2} is at most C q∞^(K/2) because a(h/2−ξ)<b/2 eventually. For Y≥y the ordinary threshold is B≥(K+s(D_N+y))/h∼K/h. Hence for all large N

    N Pr(Y≥y,L≤K/2)
       ≤ C N exp(−0.99 εhK+0.75 εhK) → 0,

as hK∼κ/h² whereas log N=O(h^(−1)log(1/h)). This includes k=0.

Combining both bounds, the limsup of N Pr(Y≥y,(L−K)/s<−A) tends to zero as A→∞. Together with the upper leaf tail, the bounded-range joint limit extends to the entire union X≥x or Y≥y. The limiting second marginal has intensity e^(−y)dy, since E exp(W)=1 for W~N(−c_*,2c_*). All fixed threshold intensities are finite. Shifting the integer thresholds by a fixed integer does not change these limits, since s→∞ and s/h→∞ and the limiting marginal intensities are continuous.

## 5. From killed law to the actual finite tree

We give details of the required uniform transfer; neither independence of vertices nor direct substitution of the stationary law at size N is valid. Use the activation-module construction of finite-extremes-agent66.md (65e3e5cd4dd76dd466e9dcd07ad7aa3d7b2a6181) and the near-critical uniform clock argument of moving-critical-extremes-agent66.md (635b78945e062ad9487f04e570ddf9cde5bbf56c). A dormant leaf activates when selected for the first time (rate a). A newly activated module starts with one leaf and B=1; its subsequent autonomous dynamics are the chain of Section 2. Each downward jump creates a fresh independently sampled activated module. Seed modules start with bounded fixed counts. Reveal the entire fresh module at activation; its activation time is measurable before revealing it. Write q_E(u) for the probability of event E in a fresh activated module at age u. Since the creation delay is exponential of rate a, and the event excludes dormant vertices, its killed probability H_E satisfies

    H_E = θ b ∫_0^∞ exp(−bu) q_E(u) du,    θ=a/(a+b).

Here E can be a marginal threshold or a rectangular bin lying in a union of high thresholds, with or without a finite B cap. This identity is just convolution of exponential delay and exponential killing.

### Uniform old-module rarity

For 0≤u≤t+1/h and a fixed sufficiently small ε>0 take the leaf tilt z_L=1+εh exp(−h(t+1/h)). The leaf immigration PGF is (1−(z_L−1)(exp(hu)−1)/h)^(−a), bounded uniformly. Each initial particle contributes the bounded PGF 1+(z_L−1)exp(hu)/(1−(z_L−1)(exp(hu)−1)/h). For the birth count take z_B=exp(εh² exp(−h(t+1/h))). In the exact G_u(z_B,1), ξ is positive, ≤h/2, and

    F=cosh(ξu)+(c−z_B)sinh(ξu)/ξ
      = [(c+ξ−z_B)/(2ξ)] exp(ξu)
        + [(z_B−c+ξ)/(2ξ)] exp(−ξu).

The first coefficient is nonpositive with magnitude O((z_B−1)/h²); the second is 1 plus that magnitude. Because 2ξ≤h, the magnitude of the first relative to exp(−ξu) is O(ε) uniformly on the age interval. Taking ε small gives F≥c_0 exp(−ξu) with c_0>0. Thus the birth-count immigration PGF exp(−ahu/2)F^(−a) is bounded. An initial particle has birth-count PGF [cosh(ξu)+(a−c)sinh(ξu)/ξ]/F, from the Riccati equation f'=z_B f²−(1+a)f+a, f(0)=1. Its difference from 1 is (z_B−1)sinh(ξu)/(ξ F), bounded by O(ε h). All these PGFs are valid because the denominator remains positive throughout the time interval, before any Riccati blowup. Seed offsets contribute bounded factors.

Markov's inequality at any fixed normalized threshold in either coordinate now gives

    sup_(0≤u≤t+1/h) q_high(u) ≤ C exp(−c_1/h)

for some c_1>0, uniformly for the fresh and finitely many seed module types, also for the thresholds decreased by one. Indeed hK exp(−ht)∼β/e and the ordinary threshold is ∼K/h. First-passage estimates have the same exponential smallness times a polynomial: multiply the age interval length by the maximum jump intensity at first crossing, and the probability of being at least threshold−1. For a leaf threshold the upward rate is k−1+a; for a B threshold the upward rate is ≤B+1+a. A finite initial offset does not affect the conclusion. Here t=O(h^(−1)log(1/h)), K=O(h^(−3)), and K/h=O(t^4). In particular any fixed polynomial in t times exp(−c_1/h) tends to zero.

### Predictable hazard and Poisson convergence

The previous activation clock proof applies uniformly for a near 1. More explicitly, for population time τ_n and active count A(u),

    τ_n=log(n)/b+C_clock+O_P,unif(n^(−1/8)),
    A(u)=θ W exp(bu)+O_P,unif(exp(7bu/8)),
    W=exp(−b C_clock),

where the random bounding constants and C_clock are tight, uniformly in the triangular rows, and the error bounds hold simultaneously after the finite seed. For completeness, the leaf fraction p_n satisfies the square contraction E(p_n−(b−a))²≤C/n, uniformly, from the drift (a+p(1−a))/(a+p)−p, whose derivative is ≤−1. On the n=j^4 grid a union bound at error M n^(−1/8) has summable bounds C/(M² j³), and between grid points the fraction changes by O(n^(−1/4)). The holding times have independent exponential noise conditional on the embedded evolution; the centered tail is controlled by a dyadic maximal inequality with variance O(1/n). The drift error tail is bounded by ∑_{j≥n} C |p_j−(b−a)|/j=O_P,unif(n^(−1/8)). This proves the claimed tight clock, including uniform tightness of C_clock. Inverting it and using the leaf-fraction bound proves the active-count estimate. Also the earlier proof's restart bound E|τ_N−τ_m−log(N/m)/b|≤Cm^(−1/2) follows by summing E|p_j−(b−a)|≤C j^(−1/2) and the holding-time variance. The conditional expected activation intensity after a restart at size m is bounded by Cm exp(bu), from the two-dimensional population/leaf expectation ODE with eigenvalues b and 1−b and uniformly bounded spectral projectors.

Take m=floor(t^12), U=log(N/m)/b, T_m=τ_m+U. The revealed-module filtration at size m determines T_m; thereafter the probability that a newly revealed module at activation time σ_i is marked at T_m is the predictable q_E(T_m−σ_i). T_m=t+C_clock+o_P(1), so W exp(bT_m)/N→1. For bins of interest first use a cap B≤2K/h. The derivative in age of q_E is bounded in absolute value by C(K/h) times the sum of the fresh leaf and ordinary high-threshold probabilities with thresholds decreased by one: a transition across any boundary must originate at a high state (or one adjacent to it) and has total rate at most C(K/h) under the cap, allowing one step outside. This includes bins extending downwards in X. For the uncapped marginal threshold q'_E the same bound holds directly at the crossing threshold. Initial q_E(0)=0 for large N.

Choose η,δ>0 so small that b(η+δ)<c_1/2 uniformly and δ<1. With probability tending to one, |T_m−t|≤δ/h. Activations at σ≤η/h have total hazard O_P(exp((bη−c_1)/h))=o_P(1), by old-module rarity and the count bound. For later activations integrate against A by Stieltjes integration by parts. The remainder from A−θW exp(bu) has integral bounded by

    O_P(exp(−bη/(8h)) (K/h) N (H_L+H_B))=o_P(1),

where H_L,H_B are killed probabilities of the adjacent high marginal thresholds (N H_L,N H_B bounded by Sections 2–4). The lower boundary is controlled by exp((bη−c_1)/h), the upper by q_E(0)=0. The missing age interval from T_m−η/h to t+δ/h contributes O_P(exp((b(η+δ)−c_1)/h)) after multiplying by N; the remaining ages beyond t+δ/h contribute O(exp(−bδ/h)) by the killing factor alone. Hence the sum of predictable probabilities is N H_E+o_P(1), and the largest single probability tends to zero. Seed and pre-m modules are negligible by the first-passage bound and m polynomial in t.

For finitely many disjoint bins, the categorical conditional PGF divided by the product of its predictable one-step PGFs is a mean-one martingale. Stop before cumulative total probability exceeds a large constant, and use bounded PGF variables in (0,1). The reciprocal denominator is then bounded, while the logarithm of the product differs from the sum of the first-order terms by at most C max_i p_i ∑_i p_i=o_P(1). Since the cumulative hazards converge to the deterministic bin intensities, bounded convergence on the stopped martingale proves the independent Poisson joint PGF; the stop has probability tending to zero as the cap exceeds the limiting total intensity. This argument explicitly permits activation times to depend on already revealed modules.

Finally |τ_N−T_m|≤t^(−5) with probability tending to one by the restart bound. After size m the expected number of high vertices at a time U+O(t^(−5)) is O(1): integrate the conditional expected activation intensity Cm exp(bu) against the fresh-module threshold probability and use H_E=θ b times its killed-age integral. The expected number of bin crossings in the small deterministic relative-time interval is then O(t^(−5)K/h)=o(1), by the same adjacent-threshold bounds. Old modules were already negligible throughout this interval. Thus the count limits at T_m hold at actual size N. The temporary B cap costs no mass: for every fixed y' large, B>2K/h implies Y>y' eventually, whose marginal count tends to Poisson(exp(−y')); send y'→∞. This also follows from the uncapped marginal transfer. The leakage estimate of Section 4 transfers to low-X, high-Y counts by treating the corresponding rectangle as a bin and sending its cutoff down. Together with upper marginal tightness, these arguments give the asserted point-process limit on every fixed union of high thresholds, with convergence of the maxima and of the common-leader event.

## 6. Joint distribution and probability of a shared leader

For the limit process (X,W) with intensity exp(−x)dx times the mark law, Y=X+W. The expected number violating X≤x and Y≤y is

    exp(−x) Pr(W≤y−x) + exp(−y) E[exp(W)1_(W>y−x)].

Exponential tilting changes the mean of W from −σ²/2 to +σ²/2 without changing its variance. Poisson avoidance gives the displayed joint CDF. Both maximum coordinates are finite and unique almost surely. By truncation to finite union-threshold point processes, continuity of their joint intensities, and the vanishing mesh widths 1/s and h/s, ties in the finite tree have probability tending to zero and the event that the maxima are realized by the same point converges.

Given a point (x,w), the intensity of other points defeating it in either coordinate is exp(−x)A(w), by the same union calculation. Campbell's formula yields

    ∫ exp(−x) exp(−exp(−x)A(w)) dx = 1/A(w),

and integration over w gives p_σ. For σ>0, A(w)>1 for finite w, so 0<p_σ<1. Couple W=σZ−σ²/2. Then A(W)=Φ(Z)+exp(−W)Φ(σ−Z) tends to 1 for σ↓0 and to ∞ for σ↑∞, for fixed Z. Dominated convergence proves the family endpoints.

## 7. Scope and reproducibility

The proof is analytic, including the actual finite-tree transfer, but has not received independent review. The companion diagnostic check-supercritical-crossover66.py evaluates the exact tilted gamma integral with high-precision quadrature at κ_N≈4, h=.04,.02,.01,.005,.002, and p=−1,1,3. At h=.002 and k=500,000,000 the gamma correction is about .520224 (limit .519697); centered log-mgfs .637335, .630428, 5.718894 approach .654508, .654508, 5.890576. These are diagnostics, not premises of the theorem. No full Lean verification is claimed.

The bounded source search found the original Hartle–Krapivsky preprint arXiv:2511.04085v1 and related 2602.01021, not a proof of this triangular-array leader transition. The final journal text remains unavailable, so priority is pending and no new original-problem count is asserted. The genuinely noncompact endpoint paths h exp(ht)→0 or ∞, and the corresponding crossover on the subcritical side, remain further questions; the present theorem does not claim uniformity in those regimes.
