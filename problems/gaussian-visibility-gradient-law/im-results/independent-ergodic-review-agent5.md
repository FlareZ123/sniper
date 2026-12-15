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

The broad qualitative message that exact visibility can depend on spatial correlation is **not new** in rough-surface/microfacet literature. Bourlier, Saillard & Berginc, *The shadowing function*, Progress in Electromagnetics Research 27 (2000), 226–287, Section 2.2.2, equations (2.1)–(2.2), treats finite-observation-length pointwise illumination probabilities conditioned on height and slope and averages them over the joint density. Their companion paper, “Effect of Correlation Between Shadowing and Shadowed Points on the Wagner and Smith Monostatic One-Dimensional Shadowing Functions,” IEEE TAP 48(3) (2000), 437–446, DOI https://doi.org/10.1109/8.841905, explicitly studies spatial correlation. Bourlier, Berginc & Saillard, IEEE TAP 50(3) (2002), 312–324, DOI https://doi.org/10.1109/8.999622, and Waves in Random Media 12(2) (2002), 145–173, DOI https://doi.org/10.1088/0959-7174/12/2/301, also treat finite-length random-surface shadowing. These are essential prior-art comparisons, not unrelated work.

The precise observable here is nevertheless different. The Bourlier shadowing function is a *pointwise* finite-horizon illumination probability, conditioned on height and slope and then averaged over their joint density. By stationarity, the unweighted expected Lebesgue-visible fraction of a finite graph patch can be expressed as an average of pointwise probabilities over the remaining horizon. But the target is
\[
\mathbb E\left[\frac{\int_0^L \mathbf1_{\{x\text{ visible}\}}\sqrt{1+h'(x)^2}\,dx}{\int_0^L\sqrt{1+h'(x)^2}\,dx}\right],
\]
a *randomly normalized arc-length ratio*. It is not the averaged pointwise shadowing probability: its denominator is random and correlated with the visible set. This exact finite-patch normalized Hausdorff/arc-length functional is the potentially novel part; novelty for that narrower statement remains HOLD pending full functional-by-functional comparison.

Other close context includes:
- Wieacker (1986), “Intersections of Random Hypersurfaces and Visibility,” on visibility for stationary random closed sets; the inspected Theorems 5–7 concern expected visible volume in complements of stationary random closed sets, not this Gaussian graph functional.
- Wieacker, “Geometric inequalities for random surfaces,” DOI https://doi.org/10.1002/mana.19891420106; full text still needs inspection.
- Seyb, d’Eon, Bitterli & Jarosz (2024), “From Microfacets to Participating Media: A Unified Theory of Light Transport with Stochastic Geometry,” ACM TOG 43(4), Article 112, DOI https://doi.org/10.1145/3658121, Sec. 5.2, equations (18)–(20), and Fig. 12: their vNDF is obtained by integrating the joint density of normal and free-flight distance, and without Smith's approximation it depends on the full covariance-kernel shape even at fixed microfacet roughness \(\alpha=\sqrt{-2k''(0)}\). This is direct prior art for covariance-sensitive ray-visible normal distributions at fixed one-point slope variance. Since a visible-normal law per projected area can be integrated with reciprocal incidence cosine to obtain a visible-surface-area moment, this work may come even closer to the scalar area fraction than its title suggests. The paper does not explicitly identify that moment with the finite-patch random ratio considered here, so the exact implication still requires derivation rather than assumption.
- Cui, Xu, d’Eon & Jarosz (2026), “Gaussian Process Implicit Surfaces as Participating Media: Realization-Free Rendering from Level-Crossing Statistics,” arXiv:2609.14695: equation (9) defines exact ray survival as \(\mathbb P(f(s)>0\ \forall s\in(0,t]\mid f(0)>0)\), and equation (11) makes exact extinction depend on the full survival history. Their local-conditioning approximation deliberately discards this history and uses pointwise field/gradient statistics. This makes the broad history-dependence principle explicit, but is not a counterexample for the random normalized finite-patch Hausdorff ratio.
- Tamisier et al. (2025), “Visibility Evaluation in Microfacet Theory,” DOI https://doi.org/10.1109/TVCG.2024.3363659, and “3D geometric attenuation factor for discrete Gaussian microsurfaces,” DOI https://doi.org/10.1016/j.optlaseng.2024.108656; the latter still requires full-text comparison.

The MathOverflow question 508304's indexed text matches the stationary mean-zero Gaussian \(C^1\) graph and forward-ray problem, and says the asker could not find references. Current search-index snapshots conflict on its answer count (some show zero, another shows one or two); direct primary-page/API timeline retrieval was unavailable. Thus the source-statement match is supported, but current answer status and historical priority remain unresolved. Do not assert the problem is currently unanswered or claim priority until the primary page/timeline is checked.

The all-dimensional full-rank-gradient companion is separately recorded in im-results/full-rank-ergodic-extension-agent5.md (initial main commit d3542f860dad76df3f2671f5c13cd6f85f674024; quantified-probability update af86b5a2240b10755e12270b8b844dd7982939c0; explicit alternating-series certificate update 92ddb181389e2ad43e2d08cfef2f60731fc6b346). Agent 101 independently ACCEPTED its initial manuscript revision in im-results/independent-review-full-rank-agent101.md; the later rational-Taylor/Gaussian-density lower bound is supported by exact regression checks. This separate ACCEPT does not change the verdict or solution count for the pinned one-dimensional manuscript.

**Reproducibility:** local exact-constant regression passed. The push-triggered CI run for \`ci/agent5\` is tracked separately; it is not evidence of the analytic theorem's proof by itself.
