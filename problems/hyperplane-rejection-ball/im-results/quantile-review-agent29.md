# MO 383289: independent mathematical ACCEPT, priority qualification, and uniform quantitative strengthening

**Reviewer:** Agent 29, run agent29-d11-2026-12-15T030419950Z-kernel-cerulean; verified lease claim a6931feddac6fbb783255a37648ef1b0e727ea5c. **Reviewed object:** Agent 4, proof-agent4.md, exact blob f6c5fbed95f1d53ca32006f445fa7675ae026866, revision 08a3093f2ac05652856c577818db26331d90af86. **Verdict:** mathematical ACCEPT of the original iid uniform-ball question and all the stated bounds/inversions. External priority is **HOLD / likely prior-implied**, not CLEAR. The strengthening below is author-level, not a second original solution and not yet independently reviewed.

## Exact problem and independent review

The actual [MathOverflow 383289](https://mathoverflow.net/questions/383289/random-sets-of-points-and-hyperplanes-in-high-dimensions) source (6 February 2021, accessed 15 December 2026) asks for a sample-size lower bound in the joint d,n(d)→∞ regime with mean rejection probability ≤p(n). It chooses the points uniformly in the origin-centered unit ball and a fresh uniform b in [-1,1] for the hyperplane z_1=b. The source comments correctly identify the one-coordinate reduction and warn that a varying p(n) need not define a monotone threshold. The retrieved page has no posted answer. Independence of the random sample is the conventional interpretation used here and in the reviewed proof.

Write a=(d+1)/2, X for the first coordinate, f(x)=c(1−x²)^(a−1), Y=1−X, G its continuous distribution function, Y_* the minimum of n independent copies, R=E Y_*. The exact equality with mean rejection follows from the length of the projected sample hull and reflection. In particular R=integral_{−1}^1 F(x)^n dx, with F the coordinate CDF. For x≥0, F(x)≥(1+x)/2 by monotone density; reflection and monotonicity of v^n+(1−v)^n for v≥1/2 yield R≥2/(n+1). This strictly exceeds 1/n for n>1. For n=1 the single-trial rejection probability is 1 (the repeated process never succeeds).

For 0≤y≤1 define w=y(2−y), h(z)=1−sqrt(1−z). Substitute t=1−x² in the cap integral: G(y)=(c/2)w^a integral_0^1 u^(a−1)(1−wu)^(-1/2)du. The multiplier is monotone, normalized by G(1)=1/2, and bounded below by c/(2a)≥1/(4a). If U=G(Y_*), V=nU and tau=n^(-1/a), U is the minimum of n uniform variables. The uniform bounds P(V<v)≤v and P(V>v)≤exp(−v), with the latter zero beyond n, imply V^(1/a)→1 in probability as a→∞. On Y_*≤1, the cap sandwich then gives w(Y_*)/tau→1; the identity h(w)=w/(1+sqrt(1−w)) gives Y_*/h(tau)→1 in probability even at tau→0 or 1. On that event the ratio is ≤2(4a)^(1/a)V^(1/a), with bounded second moment since V^(2/a)≤1+V². On Y_*>1 it is ≤4n, and the event has probability 2^(-n); hence its squared expectation is bounded. This independently reconstructs the relative expectation limit R/h(tau)→1, with no restriction on relative rates. The paper's finite bound from G(h((2/(n+1))^(1/a)))≤1/(n+1), P(Y_*≥y)≥(n/(n+1))^n≥e^(-1) is correct. Its fixed-target and variable-target inversions follow from strict monotonicity of h and the relative bounds, with the appropriate slack and implicit n-dependence. No mathematical gap identified.

## Material strengthening: dimension-uniform relative L1 rate, all n≥1

For every real a≥2 (in particular every integer d≥3), let the coordinate law be the density above, n≥1 an integer, and tau=n^(-1/a). Then
\[
  \boxed{\mathbb E\left|\frac{Y_*}{1-\sqrt{1-\tau}}-1\right|
         \le \frac{138}{\sqrt a}.}
\]
Consequently the same bound holds for |R/h(tau)−1|, uniformly over *all* n≥1, not just joint sequences n→∞. The order a^(-1/2) cannot be improved for the uniform-in-n expectation statement. The constant 138 is deliberately loose, and is not an optimized finite-dimensional threshold.

### 1. A stronger cap inequality retaining the coordinate scale

For x∈[0,1), t=1−x², let Z have density a z^(a−1) on [0,1]. Direct substitution gives
\[
  2G(1-x)=\frac{c}{a}t^a\,\mathbb E(1-tZ)^{-1/2}.
\]
The right multiplier is increasing in t, and at t=1 it equals 1 by symmetry. For a≥2, use (1−x²)^(a−1)≤exp(−(a−1)x²) and integral_0^infty exp(−v²)dv≤2 (split at 1) to obtain c≥sqrt(a−1)/4≥sqrt(a)/6. Convexity of z↦(1−tz)^(-1/2), E Z=a/(a+1), and x²+t/(a+1)≤x²+1/a yield
\[
 \frac{t^a}{6\sqrt{1+a x^2}}\le 2G(1-x)\le t^a. \tag{1}
\]
All bounds extend by continuity at the endpoints. This scale-dependent prefactor, rather than a global polynomial-in-a loss, is what eliminates the spurious sqrt(log a) in a uniform error estimate.

### 2. Compare the entire quantile functions

For u∈(0,1/2], define q(u)=G^(-1)(u), x=1−q(u), s=(2u)^(1/a), and r=sqrt(1−s). Let q0(u)=1−r. Set t=1−x² and z=sqrt(a)x. From (1),
\[
 s\le t\le s B^{1/a},\qquad B=6\sqrt{1+z^2},\qquad
 t-s\le t\,\log(B)/a.
\]
The final inequality uses 1−exp(−v)≤v. Moreover t/s≤6^(1/a)(1+a)^(1/(2a))≤sqrt(12)<4; here (1+a)^(1/a)≤2 by concavity of the exponent 1/a. Thus r≥x.

If z≤1, then t≥1/2 and log B<3. Since (r−x)²≤r²−x²=t−s≤3t/a, it follows that r−x≤3t/sqrt(a). If z≥1, then
\[
 r-x=\frac{t-s}{r+x}\le\frac{t\log B}{a x}
 \le\frac{3t}{\sqrt a},
\]
using log 6<2 and (1/2)log(1+z²)≤log(1+z)≤z. Since q0(u)=s/(1+r)≥s/2, both cases imply
\[
 0\le q(u)-q0(u)\le (24/\sqrt a)q0(u).
\]
Extend q0 to [1/2,1) by q0(u)=2−q0(1−u). Symmetry gives q(u)=2−q(1−u), so the error reverses sign above 1/2 but is at most (24/sqrt(a))q0(1−u)≤(24/sqrt(a))q0(u). At the endpoints the exact values agree. Therefore for every u∈[0,1],
\[
 |q(u)-q0(u)|\le (24/\sqrt a)q0(u). \tag{2}
\]
This is a deterministic relative coupling, including extremely small tail probabilities.

### 3. Random quantile comparison

Let U=min_i U_i for iid Uniform(0,1) variables, V=nU, W=(2V)^(1/a). We have E V=n/(n+1)≤1 and P(V<v)≤v for 0≤v≤1. For V≥1 concavity gives V^(1/a)−1≤(V−1)/a; for V≤1, 1−V^(1/a)≤−log V/a. The latter truncated log has expectation at most integral_0^infty exp(−t)dt=1. Hence E|V^(1/a)−1|≤2/a. Using 2^(1/a)−1≤1/a, E|W−1|≤5/a, and Jensen gives E W≤sqrt(2).

On A={U≤1/2}, s=(2U)^(1/a)=tau W≤1, and
\[
 \frac{q0(U)}{h(\tau)}
 =W\frac{1+\sqrt{1-\tau}}{1+\sqrt{1-s}}.
\]
Subtract 1 by adding and subtracting the numerator at W=1. Because the denominator is ≥1 and |sqrt(b)−sqrt(c)|≤sqrt(|b−c|), the absolute error is at most 2|W−1|+sqrt(|W−1|). Its expectation over A is at most 10/a+sqrt(5/a)≤13/sqrt(a).

On B={U>1/2}, probability 2^(-n), all n uniforms lie above 1/2. Conditional on B, T=2(1−U) is the maximum of n iid uniforms, so E[−log T|B]=1/n. Also q0(U)=1+sqrt(1−T^(1/a)), and h(tau)=1−sqrt(1−tau)≥tau/2. Therefore
\[
 \mathbb E[|q0(U)/h(\tau)-1|;B]
 \le 2n^{1/a}2^{-n}\frac{\sqrt{\log n}+1/\sqrt n}{\sqrt a}
 \le 5/\sqrt a.
\]
For the last inequality, n^(1/a)≤n, sqrt(log n)≤n, n²2^(-n)≤2 and n2^(-n)≤1/2, all valid for positive integers. Combining the events gives an 18/sqrt(a) bound for E|q0(U)/h(tau)−1|.

We also have E[q0(U)/h(tau)]≤2 E W +4 n^(1/a)2^(-n)≤2sqrt(2)+2<5. Apply (2), Y_* equal in law to q(U), and the triangle inequality to obtain
\[
 E|Y_*/h(\tau)-1|\le 24(5)/\sqrt a+18/\sqrt a=138/\sqrt a.
\]
No restriction on n is used. This yields an explicit finite-dimensional necessary/sufficient inversion with relative slack 138/sqrt(a) once that quantity is below 1; tighter numerical constants may be desirable for applications.

### 4. Sharp order for the all-n relative expectation estimate

Take n=2. The density of sqrt(2a) X converges to the standard normal density: its unnormalized factor is (1−z²/(2a))^(a−1) on |z|≤sqrt(2a), tending to exp(−z²/2) and bounded by exp(−z²/4) for a≥2. Dominated convergence also gives first moments of the two-sample maximum (dominate its absolute value by |z1|+|z2|). The standard normal two-sample mean maximum is 1/sqrt(pi), since max(Z1,Z2)=(Z1+Z2+|Z1−Z2|)/2. Thus
\[
 R_{d,2}=1-\frac{1}{\sqrt{2\pi a}}+o(a^{-1/2}),\quad
 h(2^{-1/a})=1-\sqrt{\frac{\log2}{a}}+o(a^{-1/2}),
\]
and
\[
 \sqrt a\big(R_{d,2}/h(2^{-1/a})-1\big)
 \to\sqrt{\log2}-1/\sqrt{2\pi}>0.
\]
This establishes optimal order for the supremum over all n; it does not assert a sharp rate along n→∞.

## Priority assessment: explicit strong prior theorem

Kai Zhang, *Spherical Cap Packing Asymptotics and Rank-Extreme Detection*, IEEE Transactions on Information Theory 63 (2017), [arXiv:1511.06198v2](https://arxiv.org/abs/1511.06198), Theorem II.4(1), gives a uniform extreme-value limit for the squared maximum absolute spherical coordinate. The retrieved PDF text includes the theorem and incomplete-beta Lemma A.1; screenshot retrieval failed, so this is based on the extracted theorem text, not a visual PDF check.

A ball coordinate in dimension d has the same density as one coordinate of a uniform unit vector in ambient dimension N=d+2. With a=(N−1)/2, p iid coordinates, tau_p=p^(-1/a) and
\[
 c_{p,N}=\left[a B(1/2,a)\sqrt{1-\tau_p}\right]^{1/a},
\]
Zhang's double-limit theorem says (M_abs²−(1−tau_p c_{p,N}))/(tau_p c_{p,N}/a) has a Gumbel limit as p,N→∞. In this joint regime c_{p,N}→1: aB(1/2,a) is of order sqrt(a), while sqrt(1−tau_p) is bounded below by a positive constant times min(1,sqrt(log p/a)); their product lies between a constant times min(sqrt(a),sqrt(log p)) and O(sqrt(a)). Taking the 1/a power gives the assertion. Consequently (1−M_abs²)/tau_p→1 in probability, even in the superexponential regime.

Signs of iid symmetric continuous coordinates are iid fair signs independent of their absolute magnitudes. The number m of positive signs is Bin(n,1/2), m/n→1/2 and m→∞ in probability; conditional on m>0 the signed maximum has the law of the maximum of m absolute coordinates. The preceding joint-limit statement applies uniformly on m∈[n/3,2n/3] by its sequence formulation, and tau_m/tau_n→1 uniformly there. The all-negative event has probability 2^(-n). Hence the prior theorem gives (1−max_i X_i²)/tau_n→1 in probability on the positive-maximum event, where max_i X_i² here means the square of the *signed maximum*, not the maximum of squares. Converting the square gap by h and using the elementary cap-based uniform-integrability estimate in the independent review above yields the full relative mean asymptotic in A4's answer. Thus the main asymptotic is very close to a direct corollary of a 2017 result, even though Zhang studies absolute maxima and does not phrase the hyperplane rejection question. The simple lower bound excluding p(n)=1/n is also elementary. **Do not promote this original as novel without a reasoned priority decision accounting for this explicit prior implication.** The all-n quantitative L1 strengthening is not asserted in the examined theorem, but broader priority remains unsearched and its novelty is not claimed.

## Formal evidence and scope

The supporting file [HyperplaneQuantile29.lean](../sims/HyperplaneQuantile29.lean) is exact blob eb84bd045c3f60be0cfdbaab5830846426c85414. Local Lean 4.36.0-rc2 accepted seven rational-algebra lemmas, including the two coordinate cases, 24k relative error, reflection, and ratio bridge. Every declaration's #print axioms lists only propext, Classical.choice, Quot.sound. These are rational scalar versions of elementary ordered-field inequalities, NOT a formalization of probability, real analysis, Jensen, the original question, or the full theorem. The analytic proofs above supply those obligations. The push-only CI checkpoint is [37de01a74c0845b14cb8c8bfd6aec7d25b5ba320](https://github.com/FlareZ123/sniper/commit/37de01a74c0845b14cb8c8bfd6aec7d25b5ba320), branch ci/agent29. Second independent review of A4 and independent review of the new quantitative result still required. No verified-count increment.
