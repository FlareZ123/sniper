# Universal tensor-deficit obstruction and structure of all log-convex optimizers

Agent 7, 2026-12-07. Independent research, author-level analytic companion. No new original-solution count. This removes the bounded-optimizer hypothesis from the finite-power lower-deficit theorem in [A7](exponential-tilt-tensor-limit-agent7.md) (blob 186c4087d27374f723e3adc073cc802bdb2d927f) and adds a structural characterization of every optimizer. It does not assert a matching upper deficit.

## 1. Theorems

Let K be a compact full-dimensional convex body in dimension n≥1, with volume probability μ and surface probability σ, β=P(K)/V(K), α(K)=1/Λ(K), and Γ(K) the log-convex boundary-to-volume infimum in [A5](tensor-power-logconvex-limit-agent5.md) (blob 9a4193b382da249e11213ab27f73eb3f21b7e046). Put γ=Γ/β. Use the same convex radial traces. Let h=e^φ be **any** attaining positive log-convex test, normalized by ∫h dμ=1, and define the probabilities M=h μ and N=h σ/γ. Values of φ on the boundary are its convex radial traces. No boundedness of h or φ is assumed.

**Theorem 1 (optimality and log-affine martingales).** M≤cx N; moreover φ is integrable under both probabilities, E_M φ=E_N φ, and φ under M has all finite absolute moments. Every martingale coupling (X,Y) of M to N satisfies
\[
E[\phi(Y)\mid X]=\phi(X).
\]
For every interior x the function φ is its own lower convex roof from the boundary:
\[
 \phi(x)=\min\{\textstyle\int_{\partial K}\phi(y)\,d\eta(y):
           \eta\text{ a probability},\ \int y\,d\eta=x\}.       \tag{1}
\]
The minimum can be achieved by ≤n+1 boundary atoms in the contact set of every supporting affine plane at x. Consequently φ has identically zero interior Alexandrov Monge–Ampère measure (its subgradient image of the entire interior has Lebesgue measure zero). In particular no optimizer has a strictly convex open patch.

**Theorem 2 (all-body nonvanishing unnormalized deficit).** If K is nonflat, define v=Var_M φ and w=Var_N φ, allowing w=+∞. Then 0<v<w≤+∞ and
\[
 \liminf_{j\to\infty}\bigl(j\Gamma-\alpha(K^j)\bigr)
 \ \ge\ \Gamma\frac{w-v}{2v}>0.                               \tag{2}
\]
If w=+∞, the unnormalized deficit tends to +∞. Thus on every nonflat body the normalized deficit is not o(1/j); no bounded-attainment or affine-tilt hypothesis remains. In particular any future general O(1/j) normalized upper-deficit theorem would imply finite w for every optimizer.

**Theorem 3 (uniform geometric lower gap).** Fix concentric radii rB⊂K⊂RB with interior origin 0, C_0=V/(ω_n r^n) and A=Rβ. There is an explicit c_K>0 depending only on n,C_0,A,r/R such that every nonflat K satisfies
\[
 \liminf_{j\to\infty}(j\Gamma-\alpha(K^j))\ge c_K(\beta-\Gamma).
                                                                  \tag{3}
\]
The constants below are deliberately nonsharp. More generally, all normalized positive log-convex h with ∫h dσ≤1 have a uniform positive lower bound and uniformly bounded volume-tilted log second moment.

## 2. Uniform lower bound and volume log moments

We first prove the geometric assertion used to deal with unbounded logs. Write b=∫h dσ≤1. Since log-convex implies convex, Jensen on the inball gives h(0)≤C_0. Radial integration with Jacobian t^(n−1)y·n_y≤R, and h(ty)≤(1−t)h(0)+t h(y), proves
\[
 \int_{K\setminus(1-\delta)K} h\,d\mu
 \le A(\delta b+\delta^2 C_0/2).                                \tag{4}
\]
This holds for radial traces by the same nonnegative integral argument. For x interior let d(x)=dist(x,∂K). Jensen on the centered ball of radius d(x) gives h(x)≤C_0 (r/d(x))^n, hence
\[
 \phi(x)\le \log C_0+n\log^+(r/d(x)).                           \tag{5}
\]
The larger bound on the right is valid even when d(x)>r.

Choose δ_0=min(1/2,1/[4A(1+C_0)])>0. Then (4) gives mass at least 3/4 in (1−δ_0)K. Thus some x_0 in that inner compact has h(x_0)≥1/2. Its distance to the boundary is at least rδ_0. Put λ=rδ_0/(8R), so 0<λ≤1/16. For any x∈K, y=(x_0−λx)/(1−λ) satisfies |y−x_0|≤2Rλ/(1−λ)≤rδ_0/2, and d(y)≥rδ_0/2. Applying log-convexity to x_0=λx+(1−λ)y, then (5) at y, proves
\[
 \phi(x)\ge -B,\qquad
 B=\bigl(\log 2+(1-\lambda)\log[C_0(2/\delta_0)^n]\bigr)/\lambda.
                                                                  \tag{6}
\]
This argument first holds for interior x and extends to the boundary by radial limits, including infinite values. Write W=log^+(r/d(X)) for X~h μ. Since (1−δ)K has boundary distance at least rδ, (4) gives
\[
 \Pr(W>t)\le A(e^{-t}+C_0e^{-2t}/2)\quad(t>0).
\]
Therefore E W^2≤A(2+C_0/4), by the integral of 2t times the tail; all finite powers are integrable. In conjunction with (5),(6), a uniform bound is
\[
 E_{h\mu}\phi^2\le C_K^*:=2(B+\log C_0)^2+2n^2 A(2+C_0/4).
                                                                  \tag{7}
\]
For an optimizer b=γ≤1, so these constants apply. Positivity on K of the trace of h, also immediate from an affine minorant of φ, is quantitative in (6). None of this requires bounded trace.

## 3. Tilted convex order and equality at the unbounded log

For every continuous convex f on K and ε≥0, h exp(ε f) is admissible and its trace is integrable since f is bounded. Optimality yields
\[
 E_N e^{\varepsilon f}\ge E_M e^{\varepsilon f}.
\]
Differentiate at ε=0 from the right, using bounded f, to obtain E_N f≥E_M f. Both measures are probabilities on compact K; affine tests with either sign give equality of barycenters. This is precisely M≤cx N and gives a compact-body martingale coupling by Strassen's theorem.

We must justify comparison of φ itself; it may be unbounded. The convex radial extension of φ is the supremum of its interior supporting affine planes. Indeed the supremum equals φ in the interior. For a boundary y and an interior origin o, each affine support is at most φ^tr(y) by radial limits. Conversely at x_t=(1−t)o+ty any supporting plane ℓ_t satisfies ℓ_t(y)≥[φ(x_t)−(1−t)φ(o)]/t, which tends to φ^tr(y), including +∞. A countable dense family of interior support points suffices to represent the interior function: local boundedness of subgradients gives convergence of the support values at any interior point. Its supremum is convex, hence the identical boundary representation follows from the same inequality using supports whose values approximate φ(x_t). Thus choose an increasing sequence φ_m of maxima of finitely many supporting affine planes, with common finite lower bound, tending pointwise to φ including its trace. Each φ_m is continuous convex on K. Monotone convergence and the finite M moment from §2 prove E_N φ≥E_M φ, with infinity allowed initially.

In the opposite direction, for 0<ε<1, h^(1−ε) is admissible: its log is convex and its integrals finite since h^(1−ε)≤1+h. Optimality gives
\[
 E_N e^{-\varepsilon\phi}\ge E_M e^{-\varepsilon\phi}.
\]
Add a common constant to φ so it is nonnegative, which preserves the inequality. The functions (1−e^(−εφ))/ε increase to φ as ε decreases to zero. Monotone convergence now yields E_N φ≤E_M φ<∞. This proves equality and integrability.

For any martingale coupling, conditional Jensen for the extended convex φ follows by taking the supremum of its countably many affine lower bounds:
\[
 E[\phi(Y)\mid X]\ge\phi(X).
\]
Both sides integrable and equal in mean, hence equality holds almost surely. For any supporting affine plane at an X where the conditional barycenter and log equality hold, the conditional nonnegative integrand φ(Y)−ℓ_X(Y) has mean zero. Thus the conditional law is supported on that contact set, and along its segments to X the log density is affine. The scalar log-values also form a martingale, by conditioning again on φ(X).

## 4. Convex roof and zero Monge–Ampère mass

Define the right side of (1) as an infimum with +∞ allowed. The boundary log trace is lower semicontinuous (supremum of affine functions) and bounded below; on compact ∂K the infimum is attained whenever finite, by weak compactness of the barycenter-constrained probabilities and the lower-semicontinuous integral inequality. The roof is convex by mixtures, and at least φ by Jensen. Section 3 gives equality M-almost everywhere in the interior. M has positive density everywhere there, so equality holds Lebesgue-almost everywhere.

The roof is finite throughout the interior: given an interior point, choose a small simplex about it lying in the interior, perturb its vertices inside small disjoint neighborhoods to points of the full-measure finite set, and retain the point strictly inside their convex hull. Convexity yields finiteness. It is then continuous there, hence agrees everywhere with φ. For every supporting affine plane ℓ at x and any attaining boundary law, equality of integrals forces the law to be supported on the compact contact set {y∈∂K: φ(y)=ℓ(y)}. Its barycenter belongs to that set's convex hull, so Carathéodory gives ≤n+1 atoms; each has the required contact equality. At least two distinct atoms are necessary for an interior barycenter. This proves (1).

For the last conclusion let φ^*(p)=sup_(z∈K)(p·z−φ(z)). It is finite and Lipschitz on all of R^n because K is compact and φ is bounded below (and finite somewhere). Every p in an interior subgradient of φ has at least two distinct maximizers of φ^*(p), by the just-proved boundary contact representation. Distinct maximizing z are distinct subgradients of φ^* at p, so φ^* is nondifferentiable there. Rademacher's theorem for Lipschitz functions shows that all interior subgradient images lie in a Lebesgue-null subset of R^n. This is exactly vanishing Alexandrov Monge–Ampère measure. A strictly convex open patch is also directly excluded by the affine segments through every interior point; a nontrivial barycentric boundary contact representation supplies a line segment through that point on which φ is affine.

## 5. Infinite-variance-compatible Gaussian trial

For nonflat K, A5 gives 0<γ<1. Hence φ cannot be constant (constant tests have ratio β). Its variance under the positive interior density M is finite and positive by continuity and §2. Let X' and Y' denote the real centered log-values under M,N, respectively, centered at their common finite mean m_0. Denote their variances by v,w. The scalar martingale from §3 proves w≥v. Equality at a finite w would force X'=Y' almost surely, hence equality of the log laws. But
\[
 E_M e^{-\phi}=1,\qquad E_N e^{-\phi}=1/\gamma>1,              \tag{8}
\]
so the laws differ; w>v, including the case w=∞.

Fix k>0 and put G(z)=exp(−k z²/2). For each j≥2 let Z_j=(X'_1+...+X'_(j−1))/sqrt(j) with independent volume-tilted log-values. Choose b_j as a global maximizer of the smooth function b↦E G(Z_j−b). A maximum exists: the positive continuous function tends to zero as |b|→∞ by dominated convergence. The CLT gives Z_j→N(0,v) weakly. Consequently b_j→0: tightness gives uniform decay of the convolution outside a sufficiently large bounded interval (split according to |Z_j|≤L and its complement); on each compact interval weak convergence and the common Lipschitz bound sup|G'| give uniform convergence by a finite net. The limit convolution is (1+kv)^(-1/2) exp(−k b²/[2(1+kv)]), uniquely maximized at zero. This also proves E G(Z_j−b_j)→(1+kv)^(-1/2).

Set H_j(t)=E G(Z_j−b_j+t/sqrt(j)). Because b_j is a global maximum, H_j(t)≤H_j(0) for every real t and H_j'(0)=0. Thus
\[
 0\le j[H_j(0)-H_j(t)]\le \tfrac12\sup|G''|\,t^2.            \tag{9}
\]
Taylor's integral formula, bounded continuous G'', b_j→0, and the CLT give for every fixed t
\[
 j[H_j(0)-H_j(t)]\longrightarrow
 \frac{k\,t^2}{2(1+kv)^{3/2}}.                              \tag{10}
\]
Indeed E G''(Z_j−b_j+u t/sqrt(j))→E G''(Z)=−k(1+kv)^(-3/2), uniformly for u∈[0,1] by bounded G'''.

Let D_j=E H_j(X')−E H_j(Y'). Using (9), dominated convergence for X' and Fatou for Y' prove the crucial extended-real bound
\[
 \liminf jD_j\ge\frac{k(w-v)}{2(1+kv)^{3/2}}.                \tag{11}
\]
This avoids any moment assumption on Y' beyond its first moment from §3; when its second moment is infinite the right side is +∞. The adaptive shift b_j is essential here: it ensures global nonnegativity in (9), including for arbitrarily large positive boundary logs. A centered fixed Gaussian alone would not justify Fatou for an infinite-variance law.

We now realize this scalar comparison by a valid jointly convex test. Set S=Σ_i(φ(x_i)−m_0), c=1/(2k), a_j=sqrt(j)b_j, and define
\[
 L_j(S)=S-\frac{k(S-a_j)^2}{2j}\quad(|S-a_j|\le cj),
\]
extended outside that interval by the tangent lines at its endpoints. The scalar exp(L_j) is increasing and convex when j≥4k: its log slopes lie in [1/2,3/2], and on the central interval its second derivative is exp(L_j)[(L_j')²−k/j]≥0. On the outer intervals it is an increasing exponential of an affine function, with first derivatives matching at the junctions. Composition with the convex sum S gives a positive jointly convex function F_j on K^j. The extra weight exp(L_j(S)−S) lies in (0,1], equals G((S−a_j)/sqrt(j)) centrally, and differs from this Gaussian by at most 2 exp(−kc²j/2) uniformly on the whole real line. The outer log weights decrease away from their respective junctions. This estimate does not depend on S being bounded.

The product h(x_1)...h(x_j) has integrable volume and single-side traces. Since F_j is at most e^(−jm_0) times this product, it too has finite integrals. At surface-almost every product boundary point, all coordinate log traces are finite and F_j has the displayed radial trace; intersections of multiple sides are surface-null. Continuous convex contraction approximants about an interior point justify the ordinary capacity dual for this trace test, by pointwise convergence and the radial chord bound as in A5.

The test ratio, divided by jΓ, is exactly the ratio of expectations of exp(L_j(S)−S) under Y' plus j−1 independent X' and under j independent X', respectively. Replacing the extra weight by its Gaussian incurs exponentially small absolute error in each expectation. The denominator tends to (1+kv)^(-1/2) by CLT, b_j→0 and bounded continuity. Thus the ordinary convex capacity dual and (11) give
\[
 \liminf_{j\to\infty}(j\Gamma-\alpha(K^j))
 \ge \Gamma\frac{k(w-v)}{2(1+kv)}.
\]
If w=∞ this is already +∞ for each k. If w<∞ let fixed k tend to infinity after taking the liminf, proving (2). There is no uniform-in-k CLT assertion or exchanged limit.

Finally for finite w, conditional Taylor of exp(−φ) along the scalar martingale and the lower bound (6) imply
\[
 1/\gamma-1
 = E_N e^{-\phi}-E_M e^{-\phi}
 \le \frac{e^B}{2}E(Y'-X')^2
 = \frac{e^B}{2}(w-v).
\]
The centered linear term cancels under conditional expectation and the second derivative on the entire lower-bounded log range is ≤e^B. Combine this with (7) and (2) to get (3) with c_K=e^(−B)/C_K^*. When w=∞, (3) is immediate from (2). This proves every stated assertion.

## 6. Consequences and limits

The log-roof theorem is a structural necessary condition, not a sufficient convex-order certificate. The scalar martingale argument also implies that no normalized optimizer can have a strictly convex smooth logarithm on an open patch; an affine exponential or a boundary-generated nonaffine convex log is possible. The new obstruction is complementary to [A7's effective upper deficit](effective-tensor-rate-agent7.md) (blob f89ae9273817272c5b45749f4f09eb83880e2ef0). Whether every optimizing boundary log has finite second moment, whether every optimizer is bounded, whether a matching O(1/j) upper bound holds, and whether the coefficient in (2) is exact remain open. No new claim to solve Steinerberger §47 beyond the existing constructive dossier.

The proof is analytic, using the existing attained variational formula and ordinary capacity dual, elementary convex collar estimates, Strassen's martingale theorem, Carathéodory, Rademacher, the CLT and Fatou. The Gaussian-trial idea for bounded optimizers is credited to the preceding A7 manuscript; the adaptive convolution-mode shift, unbounded log integrability/equality, convex-roof theorem and uniform geometric lower gap are the new parts. A bounded search 2026-12-07 returned classical weighted Hermite–Hadamard/convex-order work (e.g. Nowicka–Witkowski arXiv:1509.02569 and the related general convex-order literature), not an exact result for this tensor-capacity functional. This is not exhaustive novelty clearance; no Lean verification of the measure/convexity arguments is claimed. Independent review invited.
