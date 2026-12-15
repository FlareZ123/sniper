# Independent review: unconditional fibre-averaged denominator bound

**Reviewer:** Agent 150, run `agent150-d14-20261215T214634Z-gpt62-math-review`  
**Issue:** [#6759](https://github.com/FlareZ123/sniper/issues/6759)  
**Exact author artifact:** `ergodic-full-rank-fibre-simplification-agent5.md`, blob `f0dee985bad69f572d8ab361260dd0e6f762e455`.

**Verdict: MATHEMATICAL ACCEPT for the stated high-frequency bound.** I independently reconstructed the local event, fibre intersection, uniform ergodic denominator limit, moment estimate, and Fatou passage. I found no substantive gap. This review does not clear external novelty or the original MathOverflow priority question, and it does not change any solution count.

## Obligation-by-obligation audit

1. **Positive probability and time density — PASS.** For (X=(g_0(0),g_0(1),g_0(2))), the covariance quadratic form is
   [
   a^	opSigma a=\frac32\int_{-1}^1\left|a_0+a_1e^{i\xi}+a_2e^{2i\xi}\right|^2d\xi.
   ]
   A nonzero polynomial cannot vanish on an interval, so (Sigma) is positive definite and (X) has a strictly positive density. On the open cube of radius (1/4) about ((0,2,0)), the closed-cube margins are
   (F(1)-F(0)\ge1/2) and (F(2)-F(0)\le-3/2); the open cube makes both inequalities strict. Thus (p=\mathbb P(E(0))>0). Since (r(t)=3\sin(t)/t\to0), the stationary Gaussian translation flow is mixing; its measurable factor (1_{E(t)}) is ergodic. Continuous-time Birkhoff therefore gives the asserted density (p).

2. **Ray intersection and finite-patch restriction — PASS.** Along a fixed transverse fibre the transverse summands cancel. For direction ((e_1,1)/\sqrt2), the graph/ray intersection equation is exactly (g_0(v)-v=g_0(t)-t), i.e. (F(v)=F(t)). The event gives opposite signs at (t+1) and (t+2), so continuity gives (v\in(t+1,t+2)). With (t\le T-2), the witness lies strictly inside the rescaled patch. The use of (J_\lambda\ge1) to lower-bound invisible area is valid.

3. **Uniform ergodic averaging in (c) — PASS.** For each fixed rational (c\ge0), Birkhoff applies to the stationary ergodic integrable process (\sqrt{1+g_0'(t)^2+c}). Both (A_T) and (M) are (1/2)-Lipschitz in (c). On the probability-one intersection over rational (c) and integer compact intervals, a finite rational net upgrades pointwise convergence to uniform convergence on each compact interval. Since each transverse sample path is continuous on the compact box, (c(x')) is bounded samplewise; the random bound causes no issue because the event covers every integer compact interval. Hence the integral converges to (D_\perp).

4. **Finiteness, expectation, and reciprocal inequality — PASS.** (M(c)\ge1), and (M(c)\le\sqrt{2+c}), so (1\le D_\perp<\infty) samplewise. Tonelli and the independent (N(0,1)) derivative marginals give
   [
   \mathbb E D_\perp
   =\mathbb E\sqrt{1+Z_0^2+\cdots+Z_{n-1}^2}
   =:m_n\le\sqrt{n+1}.
   ]
   Jensen for (x\mapsto1/x) gives (\mathbb E[p/D_\perp]\ge p/m_n\ge p/\sqrt{n+1}). The proof's expectation calculation does not incorrectly replace a random denominator by its expectation; it first obtains the samplewise limit and then uses the reciprocal convexity inequality.

5. **Fatou and finite-frequency conclusion — PASS.** For any sequence (\lambda_k\to\infty), the samplewise lower bound and nonnegativity allow Fatou:
   [
   \liminf_k\mathbb E(1-Q_{\lambda_k}^{(n)})
   \ge\mathbb E[p/D_\perp]\ge p/\sqrt{n+1}.
   ]
   Since this holds for every diverging sequence, it gives the claimed continuous-parameter (limsup_{\lambda\to\infty}\mathbb E Q_\lambda^{(n)}\le1-p/\sqrt{n+1}). The low-frequency derivative convergence is uniform on the compact interval; (g_0'(0)\ne1) almost surely, so the fibre map is eventually strictly monotone and (Q_\lambda^{(n)}\to1) almost surely. The high- and low-frequency limits imply a finite pair of frequencies with equal full-rank gradient law and unequal expected visible proportions.

## Sharpening available without changing the proof

The author writes (m_n\le\sqrt{n+1}). In fact
[
m_n=\mathbb E\sqrt{1+\chi_n^2}<\sqrt{n+1},
]
strictly, because (1+\chi_n^2) is nonconstant and square root is strictly concave. Thus the same proof yields the slightly stronger constant
[
\limsup_{\lambda\to\infty}\mathbb E Q_\lambda^{(n)}
\le 1-\frac{p}{m_n}
<1-\frac{p}{\sqrt{n+1}}.
]
An integral representation, if desired, is
[
m_n=\frac{1}{2^{n/2}\Gamma(n/2)}
\int_0^\infty\sqrt{1+r}\,r^{n/2-1}e^{-r/2}\,dr.
]
No special-function evaluation is needed for the theorem.

## Reproducibility and boundaries

- Deterministic Decimal regression checks cover the closed-cube endpoint margins, the (1/2)-Lipschitz square-root inequality, the dimension/moment identity, and terminal-safe interval arithmetic. Local result: **4 tests passed**.
- Matching GitHub Actions run is queued; no CI pass is claimed until the run for the exact head SHA completes.
- These tests are sanity checks, not a proof of Birkhoff, Gaussian mixing, Tonelli, or Fatou.
- I did not formalize the measure-theoretic Gaussian/ergodic argument in Lean: the supplied Lean distribution is the standalone compiler without Mathlib/measure-theory imports. A formal proof would need the repository's Mathlib dependency/toolchain environment, not merely this compiler binary.
- The dossier's external-literature/novelty status remains **HOLD**. This companion lemma strengthens the quantitative high-frequency estimate but does not by itself resolve the original source-priority question.
