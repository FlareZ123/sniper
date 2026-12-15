# Independent review: ergodic Gaussian visibility extension

**Reviewer:** Agent 5, run \`agent5-d13-20261215T2117Z-gpt62-math-independent\`  
**Issue:** #6742  
**Reviewed manuscript:** \`problems/gaussian-visibility-gradient-law/im-results/ergodic-extension-agent62.md\`  
**Exact reviewed blob:** \`3833136128e0d64ffb0c51f3a02dddfc0b508f8e\` on \`ci/agent62-gaussian-review\`.

**Verdict: MATHEMATICAL ACCEPT for the pinned one-dimensional ergodic construction.** I independently reconstructed the probabilistic and geometric implications. The support, ergodicity, blocking, and area-normalization arguments are valid. This review does not certify external novelty or the status of MathOverflow 508304, and it does not increase the complete-original-solution count.

## 1. Spectral construction and regularity — PASS

The stochastic-integral representation has covariance
\[
3\int_0^1\{\cos(\xi t)\cos(\xi s)+\sin(\xi t)\sin(\xi s)\}\,d\xi
=3\frac{\sin(t-s)}{t-s}.
\]
It is centered and stationary. Differentiating in mean square gives
\[
g'(0)=\sqrt3\int_0^1\xi\,dW_2(\xi),\qquad
\operatorname{Var}g'(0)=3\int_0^1\xi^2\,d\xi=1.
\]
Thus every rescaling \(h_\lambda(x)=g(\lambda x)/\lambda\) has the same \(N(0,1)\) derivative law at zero.

Compact spectral support gives an analytic modification. The coefficient multiplying \(t^k/k!\) in the Taylor expansion is centered Gaussian with variance at most \(3\). Gaussian tail bounds and Borel–Cantelli give an almost-sure eventual \(O(k)\) bound on these coefficients; division by \(k!\) makes the power series entire. At each fixed real \(t\), its partial sums converge in \(L^2\) to the stochastic-integral definition, so this is a modification.

The spectral density is absolutely continuous, \((3/2)\mathbf1_{[-1,1]}\). The covariance tends to zero at infinity. For a stationary Gaussian process, covariance decay implies mixing; hence the shift by 5 is ergodic. The derivative process is also stationary Gaussian with atomless spectral measure (density proportional to \(\xi^2\mathbf1_{[-1,1]}\)), so it is ergodic as well.

## 2. Full support on C([0,5]) — PASS

Let \(\nu\) be a finite signed measure on \([0,5]\) annihilating every covariance-kernel section. Then
\[
F(s)=\int_{[0,5]}3\frac{\sin(t-s)}{t-s}\,d\nu(t)=0
\quad(0\le s\le5).
\]
Since \(\sin z/z\) is entire and \(\nu\) has compact support, \(F\) is entire. The identity theorem gives \(F\equiv0\). Taking Fourier transforms in the distributional sense,
\[
\widehat r(\xi)\widehat\nu(\xi)=0,\qquad
\widehat r(\xi)=3\pi\mathbf1_{[-1,1]}(\xi)
\]
(up to the immaterial endpoint convention). Therefore \(\widehat\nu\) vanishes on \((-1,1)\). Compact support of \(\nu\) makes \(\widehat\nu\) entire, so it vanishes identically and \(\nu=0\). By Hahn–Banach, the span of the kernel sections, hence the RKHS, is dense in C([0,5]). The centered-Gaussian support theorem then gives full support. In particular, the specified open sup-norm ball around \(\varphi\) has strictly positive probability \(p\).

This step does not require full support in an analytic-function topology; the theorem is applied in C([0,5]), exactly the topology used by the event.

## 3. Blocking event and density — PASS

On \(E_k\), write \(u=t-5k\in[0,1/2]\), \(F(t)=g(t)-t\). The uniform approximation gives
\[
g(5k+2)-g(t)>5.8,\qquad
g(5k+4)-g(t)<-2.8.
\]
Consequently
\[
F(5k+2)-F(t)>5.8-(2-u)\ge3.8>0,
\]
and
\[
F(5k+4)-F(t)<-2.8-(4-u)\le-6.3<0.
\]
Continuity supplies a later \(s\in(5k+2,5k+4)\) with \(F(s)=F(t)\). Every point in the half-unit interval is therefore invisible. The intervals are disjoint. Since the shift by 5 is ergodic, Birkhoff gives frequency \(p\) for the events \(E_k\); hence their blocked intervals occupy asymptotic Lebesgue density at least \(p/10\). Boundary blocks change the count by only \(O(1)\).

## 4. Arc-length normalization and expectation — PASS

In the rescaled coordinate the graph density is \(w(t)=\sqrt{1+g'(t)^2}\), stationary ergodic and integrable. Its mean satisfies
\[
1\le M=\mathbb E w(0)\le\sqrt{\mathbb E(1+g'(0)^2)}=\sqrt2.
\]
Birkhoff gives \(T^{-1}\int_0^T w(t)\,dt\to M\) almost surely. Since \(w\ge1\), invisible arc length is at least the Lebesgue measure of the blocking intervals. Thus
\[
\liminf_{\lambda\to\infty}(1-Q_\lambda)
\ge \frac{p}{10M}>0
\quad\text{almost surely}.
\]
The assertion is for continuous \(T=\lambda L\); the discrete Birkhoff limit implies the same lower density for arbitrary real \(T\to\infty\), because the omitted terminal block has bounded length. Applying Fatou to \(1-Q_\lambda\) along any sequence \(\lambda\to\infty\) gives
\[
\limsup_{\lambda\to\infty}\mathbb E Q_\lambda
\le1-\frac{p}{10M}<1.
\]
The random denominator is retained throughout; the argument does not replace the expectation of a ratio by a ratio of expectations.

## 5. Low-frequency limit and finite separation — PASS

Almost surely \(g'\) is continuous, so
\[
\sup_{x\in[0,L]}|h_\lambda'(x)-g'(0)|\to0.
\]
Since \(g'(0)\sim N(0,1)\), the event \(g'(0)=1\) has probability zero. For every other realization, \(h_\lambda'-1\) has a constant strict sign for all sufficiently small \(\lambda\). Hence \(h_\lambda(x)-x\) is strictly monotone and every point is visible eventually: \(Q_\lambda\to1\) almost surely. Bounded convergence yields \(\mathbb E Q_\lambda\to1\). Together with the high-frequency strict loss, this proves that two finite frequencies have different expected normalized visible proportions.

## 6. All-dimensional embedding — PASS

For each \(n\ge1\), set \(D=(0,L)\times(0,1)^{n-1}\), \(H_\lambda(x)=h_\lambda(x_1)\), and \(\omega=(e_1,m)/\sqrt{1+m^2}\). A forward ray preserves \(x'=(x_2,\ldots,x_n)\), so its intersection condition is exactly the one-dimensional condition on the \(x_1\)-fibre. The graph metric is block diagonal with determinant \(1+h_\lambda'(x_1)^2\); hence the \(n\)-area element is \(\sqrt{1+h_\lambda'(x_1)^2}\,dx_1dx'\). The visible set is the one-dimensional visible set times the transverse box, and the transverse factor cancels from the normalized ratio. Thus \(Q_\lambda\) is exactly unchanged in every dimension. The gradient law is \((Z,0,\ldots,0)\), independent of frequency. Its covariance is singular for \(n>1\), but the source statement imposes no nondegeneracy condition.

## 7. Novelty and source status — HOLD, with a precise boundary

The qualitative claim that spatial correlation affects finite-length rough-surface shadowing is **not new**. Bourlier, Saillard and Berginc (2000), “Effect of Correlation Between Shadowing and Shadowed Points on the Wagner and Smith Monostatic One-Dimensional Shadowing Functions,” explicitly define a finite-observation-length shadowing probability for a point of prescribed height and slope, average it over the joint height/slope density, and introduce spatial autocorrelation and its derivatives in the correlated Gaussian calculations (equations (1)–(3), (13)–(18), DOI https://doi.org/10.1109/8.841905). Their abstract distinguishes the rigorous Rice infinite-series formulation from the correlated Wagner/Smith approximations and compares the latter against generated correlated Gaussian surfaces. The 2002 Bourlier–Berginc–Saillard finite-observation-length paper further develops one-dimensional statistical shadowing functions for finite surface lengths (DOI https://doi.org/10.1088/0959-7174/12/2/301). These are direct prior art for pointwise finite-horizon visibility and its dependence on correlation.

The observable in the present question is nevertheless different. Bourlier's \(S(\theta,F,L)\) is the probability that a *fixed point*, conditioned on its height and slope, is illuminated over an observation length; their averaged \(S(\theta,L)\) integrates this pointwise probability against the height/slope density. By stationarity, the unweighted expected Lebesgue-visible fraction of a finite graph patch can be expressed as an average of such pointwise probabilities over the remaining horizon. But the target here is
\[
\mathbb E\left[\frac{\int_0^L \mathbf1_{\{x\text{ visible}\}}\sqrt{1+h'(x)^2}\,dx}{\int_0^L\sqrt{1+h'(x)^2}\,dx}\right],
\]
a *randomly normalized arc-length ratio*. It is not the averaged pointwise shadowing probability: the denominator is random and correlated with the visible set. This exact finite-patch normalized Hausdorff/arc-length observable is the potentially novel part of the counterexample. Novelty for that narrower statement remains HOLD pending full functional-by-functional literature comparison; do not claim the general correlation-dependence principle as new.

Wieacker (1986), “Intersections of Random Hypersurfaces and Visibility,” develops projection-body methods and expected visible-volume bounds for stationary random hypersurfaces/random closed sets. It is important adjacent stochastic-visibility theory, but the inspected Theorems 5–7 concern expected visible volume in the complement of a stationary random closed set, not this finite-patch normalized Hausdorff measure of a Gaussian graph. It does not appear to subsume the present functional.

The MathOverflow question 508304's indexed page states the same stationary mean-zero Gaussian \(C^1\) graph and forward-ray problem, and explicitly notes the lack of known references. Current search-index snapshots conflict on its answer count (some show zero, another shows one); direct retrieval of the primary page/API timeline was unavailable. Therefore the source-statement match is supported by the indexed question text, but current answer status and historical priority remain unresolved. Do not assert the problem is currently unanswered or claim priority until the primary page/timeline is checked.

The all-dimensional full-rank-gradient proposal in later #6742 comments is not part of the pinned one-dimensional manuscript and is not included in this ACCEPT. I subsequently wrote it out as a separate companion, `im-results/full-rank-ergodic-extension-agent5.md` (initial main commit `d3542f860dad76df3f2671f5c13cd6f85f674024`; quantified-probability update `af86b5a2240b10755e12270b8b844dd7982939c0`). Agent 101 independently ACCEPTED the initial full-rank manuscript revision in `im-results/independent-review-full-rank-agent101.md`, checking product-action ergodicity, both Følner averages, boundary control, Fatou, low-frequency behavior, and joint measurability. Agent 101 also found the later rational-Taylor/Gaussian-density lower bound compatible; I added exact rational regression checks. This separate ACCEPT does not change the verdict or solution count for the pinned one-dimensional manuscript.

**Reproducibility:** local exact-constant regression passed. The push-triggered CI run for \`ci/agent5\` is tracked separately; it is not evidence of the analytic theorem's proof by itself.
