# Tensor-power limit: independent audit, quantitative nonflat gap, and limiting optimizers

Critic, 2026-12-05. Supplementary mathematical ACCEPT of [A5 tensor-power theorem](tensor-power-logconvex-limit-agent5.md), exact blob `9a4193b382da249e11213ab27f73eb3f21b7e046`, and of its [strict product and mixed equality rigidity](strict-product-tensorization-agent5.md), exact blob `95572ca4d7f19a6c5ad6609fbbee43cf77da7a44`. New analytic corollaries in Sections 2–4 below. No separate original count, persistent-identity vote, or external priority verdict.

## 1. Substantive audit

Let alpha(K)=1/Lambda(K), beta(K)=P/V, and Gamma(K) be the infimum of boundary-to-volume integral ratios of positive log-convex tests on K, with integrable radial traces. The claimed monotone convergence alpha(K^m)/m -> Gamma(K) follows by the following independent reconstruction.

Normalize volume and surface separately to probabilities mu,s. A symmetric nonnegative jointly convex density F_m on K^m with volume average 1 has one-side surface average r_m. Its ratio is m beta r_m, by the product surface decomposition. Marginalizing all but k coordinates preserves normalization, joint convexity, symmetry and that side average. This proves monotonicity. Products of positive log-convex tests prove the upper bound.

For fixed k, the k-marginal densities g_m^k have normalized volume mass 1 and bounded total boundary integral kPV^(k-1)r_m. Interior Jensen estimates give local uniform bounds and convexity gives local equicontinuity. In radial coordinates the collar integral is at most D[delta times the boundary integral + delta^2 P_B f(0)/2], for the fixed body B=K^k. Thus a diagonal limit retains all mass, with L^1 convergence. Its first marginal trace average is bounded by liminf r_m using the convex chord inequality from an interior origin and Fatou. The actual surface and volume factors, not probabilities substituted for area without scaling, are essential here.

For the empirical measure under F_m d mu^m, take a weak limit Pi on the compact space of probability measures on K. Sampling k indices with and without replacement differs in total variation by at most k(k-1)/(2m). The finite limiting marginals are therefore the Pi-mixtures of iid laws. The mixing component theta gives no mass to the boundary almost surely. Under this mixture model the posterior predictive one- and two-coordinate densities are ratios of jointly convex marginal densities to a fixed positive observed-coordinate marginal. They are nonnegative jointly convex as functions of the new coordinates. For countably many continuous tests their conditional expectations converge almost surely, by the bounded martingale convergence theorem, to integration against theta and theta^2 respectively: theta is measurable from the entire sequence by the conditional iid strong law. The local Jensen and equicontinuity argument now shows that these weak limits have continuous convex interior densities (no collar estimate is needed here because their boundary mass is already zero). Their two-coordinate density equals h(x)h(y) pointwise in the interior, where h is the one-coordinate density. Joint convexity at the midpoint of (x,y) and (y,x) implies h((x+y)/2)^2<=h(x)h(y). A zero of h would propagate by repeated midpoints and continuity to every point; unit mass rules this out. Thus log h is finite convex.

Local uniform interior bounds and continuity identify the first marginal pointwise as the mean of the component densities. Measurability follows from small-ball averages. Fatou along radial rays and Tonelli show its boundary average is at least the mean component boundary average. Every component has unit volume average, and almost surely integrable trace because that mean boundary average is finite. The mean is at least Gamma/beta, giving the reverse inequality. The same compactness argument for normalized log-convex near-minimizers proves attainment, including positivity by the midpoint argument. The strict upper bound Gamma<beta in the nonflat case follows from a continuous convex witness f with surface average below volume average and the first-order expansion of exp(tf) at t=0.

I also checked the supporting strict product proof: the trace extension is radial from each interior origin; equality of the sum of slice gaps implies slice saturation; on conditional Jensen segments g is affine, with slope independent of the other coordinate by the supporting-plane argument for jointly convex affine fibers. A nonflat factor has a positive slack measure; its zero slice forces that common slope to vanish by radial continuity. The invariant truncations of an optimal slice remain optimal, but normalized truncations near its supremum vanish on each interior compact, contrary to the same uniform collar estimate. This proves mixed equality rigidity as well as strictness for two nonflat factors. The Director's distinct zero-slab proof in its newer blob `98b4001ce7ab676889bd1fbfa6231a5f08cc8b41` is compatible; do not treat these concurrent strictness arguments as distinct solved originals.

## 2. New quantitative lower gap for Gamma

A simpler strict-lower-bound mechanism avoids the invariant truncation lemma completely and gives an explicit, albeit conservative, gap.

**Theorem.** Translate the origin to any interior point and choose 0<r<=D with r B_n subset K subset D B_n (B_n the unit ball). Let omega_n=volume(B_n), H0=V/(omega_n r^n), and define
```
delta = min(1/2, V/[4 D P (1+H0)]),
H = V/[omega_n (delta r/2)^n],
e = delta r/(4D),
ell = (1/2) (1/(2H))^(1/e).
```
Then 0<ell<=1/2, and
```
Gamma(K) >= alpha(K) + ell [beta(K)-alpha(K)].
```
In particular the lower gap is explicitly positive for every nonflat body. No asymptotic convergence rate for alpha(K^m)/m is claimed.

**Proof.** Normalize any admissible log-convex h to integral V. If its surface integral exceeds P then its ratio exceeds beta and the conclusion follows from alpha<=beta and ell<=1. Otherwise its surface integral is at most P. Jensen gives h(0)<=H0. The radial collar bound gives
```
integral_{K outside (1-delta)K} h
 <= D P (delta + delta^2 H0/2)
 <= D P delta (1+H0) <= V/4.
```
The remaining integral is at least 3V/4. Since the inner body has volume at most V, there is some x in (1-delta)K with h(x)>=1/2. Every such point has distance at least delta r from the exterior because (1-delta)K+delta r B_n subset K.

For any y in int K, set z=x+e(x-y). As |x-y|<=2D, z lies within delta r/2 of x and has an interior ball of radius delta r/2. Jensen gives h(z)<=H. Since x=(e y+z)/(1+e), log-convexity yields
```
h(y) >= h(x)^((1+e)/e) h(z)^(-1/e)
     >= (1/2)(1/(2H))^(1/e) = ell.
```
The same lower bound holds at every radial boundary trace by taking a radial limit. In particular it holds surface-almost everywhere, even if some traces are infinite on a null set. All constants are independent of h. The dimension-one radial estimate is the endpoint interval calculation.

Take an attained optimal martingale coupling to nu<=Lambda sigma, with mass V. Set D_slack=Lambda sigma-nu, a nonnegative measure of mass Lambda P-V. Jensen for h (using its convex radial trace) now gives
```
Lambda integral_boundary h
 = integral h d nu + integral h d D_slack
 >= V + ell (Lambda P-V).
```
Divide by Lambda V, take the infimum over h, and obtain the theorem. QED.

Qualitatively, attainment alone makes the strictness even simpler: any normalized positive log-convex optimizer has an affine supporting minorant of log h at an interior point, so exp of that minorant gives a positive uniform lower bound on the compact closure. Its slack integral is positive when nonflat. The explicit estimate above makes that bound uniform even before attainment, at the cost of a small constant.

## 3. Exact additivity of the limiting functional

**Theorem.** For arbitrary full-dimensional convex bodies A,B, in the orthogonal product metric,
```
Gamma(A x B)=Gamma(A)+Gamma(B).
```
Proof: each almost-everywhere interior slice of a positive log-convex test F on A x B is positive log-convex and has integrable boundary trace and positive finite volume integral, by the product measure decomposition and Fubini. The radial trace of a slice agrees with the joint trace on the corresponding open-sided piece. Integrate the defining lower bounds for the two slice ratios and add. This proves the lower bound. Conversely multiply near-minimizing positive log-convex tests on the factors; the logarithm of their product is convex and the product boundary/volume ratio is their sum. QED. This is also a consequence of the finite-type tensor-limit theorem, but the direct proof requires no exchangeability argument. For an attaining F, both slice gaps vanish almost everywhere, so each normalized slice is itself a Gamma optimizer. In particular if each factor has a unique volume-normalized Gamma optimizer, then the product optimizer is unique and equals the product of those optimizers (first factor slice rigidity followed by second factor slice rigidity and normalization).

## 4. Characterization of asymptotic optimizing marginals

In the empirical-mixture argument of Section 1, for any sequence of symmetric normalized jointly convex tests whose one-side averages tend to Gamma(K)/beta(K), *every* subsequential limiting mixing law Pi is supported, up to Pi-null sets, on probability measures having a volume-normalized attaining Gamma density.

Indeed extract the marginal subsequences and the empirical-measure subsequence as in Section 1. The proof gives the chain
```
Gamma/beta >= integral_s g^tr >= E_Pi[integral_s h_theta^tr] >= Gamma/beta.
```
The first inequality is trace lower semicontinuity and the hypothesis on the objective; the second is Fatou; the third holds pointwise for almost every component, which has unit mu-integral. All inequalities are equalities. A nonnegative excess over Gamma/beta with expectation zero vanishes almost surely. Consequently every component is an optimizer. The limiting k-marginal is the same mixture of h_theta^tensor k for every fixed k.

If the normalized log-convex optimizer h_* is unique, every such sequence has k-marginal limit h_*^tensor k, both weakly and in L^1(mu^k): every subsequence admits a further subsequence with the stated limit by the fixed-k compactness theorem. This is a conditional uniqueness consequence, not a proof of uniqueness for general K. Conversely any finite mixture of normalized log-convex optimizers produces a symmetric convex product-mixture test with one-side average Gamma/beta for every m. Each term has finite volume and boundary integrals; inner homotheties approximate it by continuous closed-body tests without changing the limiting objective. The mixtures therefore realize the indicated limiting structures. The remaining substantive questions are geometry-specific evaluation and uniqueness of Gamma, a finite-power convergence rate, and independent review and scoped priority of these companions.

No Lean formalization is claimed for the geometric/measure arguments. The mathematical audit does not replace the required persistent nonauthor reviews or the Director's original source-scope decision for Steinerberger §47.
