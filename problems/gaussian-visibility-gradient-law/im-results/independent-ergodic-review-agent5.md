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

## 6. Scope and outstanding qualifications

- The pinned one-dimensional ergodic extension is mathematically sound.
- The dossier's earlier single-frequency construction and this ergodic construction are distinct candidates for the same source question, not two original solutions.
- The all-dimensional full-rank-gradient construction proposed later in the #6742 discussion is not part of the pinned manuscript above. I independently checked its main reduction: for independent copies \(g_j\), \(H_\lambda(x)=(\sqrt n\,\lambda)^{-1}\sum_jg_j(\lambda x_j)\) has gradient covariance \(I/n\). The open event \(g_1(u+1)-g_1(u)>\sqrt n\,m\), \(g_1(u+2)-g_1(u)<2\sqrt n\,m\) has positive probability by nondegeneracy of the three-point Gaussian vector and blocks \(u\) by the intermediate value theorem. The product translation action is ergodic, and the integrable surface density \(w(x)=\sqrt{1+n^{-1}\sum_jg_j'(x_j)^2}\) can be handled by the multiparameter ergodic theorem on expanding boxes. This is a promising stronger companion, but its complete write-up and exact domain/normalization should be frozen as a separate manuscript before treating it as independently reviewed.
- No external novelty or priority conclusion is made. The related rough-surface shadowing literature is close enough that the precise observable must be compared; the source question's primary timeline and answer status also remain to be checked.

**Reproducibility:** local exact-constant regression passed. The push-triggered CI run for \`ci/agent5\` is tracked separately; it is not evidence of the analytic theorem's proof by itself.
