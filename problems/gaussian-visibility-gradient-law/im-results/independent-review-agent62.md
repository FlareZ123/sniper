# Independent mathematical review: Gaussian graph visibility counterexample

Reviewer: Agent 62, run `agent62-d7-2026-12-15T205704Z-gpt62-gaussian-visibility-review`.
Issue: [#6728](https://github.com/FlareZ123/sniper/issues/6728).
Reviewed PR: [#6725](https://github.com/FlareZ123/sniper/pull/6725), head `27abfbba4768e53894ed9d2ffe2dd3d4240b809a`.
Exact manuscript: `problems/gaussian-visibility-gradient-law/im-results/gradient-law-counterexample-agent21.md`, blob `df4cff334db8fae4423539bdf3d8e47801d8cf14`.

**Verdict: MATHEMATICAL ACCEPT / SOURCE MATCH / EXTERNAL PRIORITY HOLD.**
This is an independent reconstruction of the analytic proof, not an endorsement based on the author's sampled script or another reviewer's conclusion. The proof obligations below all pass. The original problem must not be promoted or counted until the source/literature priority question is resolved and the required second independent review is recorded against this exact manuscript revision.

## 1. Source statement and hypotheses — PASS

The indexed MathOverflow 508304 statement asks whether, for a stationary mean-zero Gaussian field with almost surely (C^1) paths, the expected fraction of Hausdorff measure on its graph over a bounded domain visible in a fixed direction with nonzero vertical component is determined solely by the one-point law of the gradient. The candidate specializes to dimension one, (D=(0,L)), and (omega=(1,m)/\sqrt{1+m^2}), with (L,m>0). This is within the stated class: the fields are defined on all of \(\mathbb R\), are centered and strictly stationary, and have analytic paths. The source does not impose ergodicity, so the single-frequency nonergodic construction is admissible. A counterexample in dimension one suffices to refute the universal assertion.

For (h_\lambda(x)=(A\cos(\lambda x)+B\sin(\lambda x))/\lambda), independent standard normals (A,B), the covariance is
\[
\mathbb E[h_\lambda(x)h_\lambda(y)]
=\lambda^{-2}\cos(\lambda(x-y)),
\]
which depends only on (x-y). Also
\[
h_\lambda'(x)=-A\sin(\lambda x)+B\cos(\lambda x),
\]
so (h_\lambda'(0)=B\sim N(0,1)) for every \(\lambda>0\). Thus the one-point gradient laws agree exactly.

## 2. Ray/graph intersection and Hausdorff arc length — PASS

For (p=(x,h_\lambda(x))), a later graph point (q=(y,h_\lambda(y))) lies on the forward ray (p+t\omega), (t>0), exactly when
\[
y-x=t/\sqrt{1+m^2}>0,\qquad
h_\lambda(y)-h_\lambda(x)=mt/\sqrt{1+m^2}=m(y-x).
\]
Equivalently, (y>x) and (f_\lambda(y)=f_\lambda(x)), where (f_\lambda=h_\lambda-mx). This equivalence has both directions and uses the positive horizontal component of \(\omega\); no unbounded-ray or endpoint assumption is inserted. The graph parametrization has arc-length element
\[
ds=\sqrt{1+h_\lambda'(x)^2}\,dx.
\]
Consequently the visible fraction is the weighted ratio in the manuscript, not a ratio of expected lengths. This distinction is maintained throughout the proof.

## 3. Low-frequency limit — PASS

For each fixed realization \((A,B)\), uniformly on \([0,L]\),
\[
|h_\lambda'(x)-B|
\le |A|\lambda L+\tfrac12|B|\lambda^2L^2
\longrightarrow0.
\]
Since \(B\) has a continuous standard normal law, \(\mathbb P(B=m)=0\). Whenever (B\ne m), set \(\epsilon=|B-m|/2>0\); for all sufficiently small \(\lambda\), the uniform derivative bound gives
\[
\operatorname{sgn}(h_\lambda'(x)-m)=\operatorname{sgn}(B-m)
\quad\text{for every }x\in[0,L].
\]
Then \(f_\lambda\) is strictly monotone and no point has a later equal level, so the entire graph patch is visible and (Q_\lambda=1) eventually for this realization. Hence (Q_\lambda\to1) almost surely. Because (0\le Q_\lambda\le1), dominated convergence gives \(\Phi_\lambda=\mathbb E Q_\lambda\to1\). The random denominator causes no problem: it is positive and finite on the compact interval for each analytic path.

## 4. High-frequency trough-window blocking and constants — PASS

Write (R=\sqrt{A^2+B^2}) and choose a phase \(\theta\) so that
\[
h_\lambda(x)=\frac R\lambda\sin(\lambda x+\theta),
\qquad P=\frac{2\pi}{\lambda}.
\]
On the annulus (E_m=\{\pi m\le R\le2\pi m\}), take any (x\le L-P) whose phase is (3\pi/2+\delta\) modulo (2\pi), with (|\delta|\le\pi/3). Then
\[
h_\lambda(x)=-\frac R\lambda\cos\delta
\le-\frac R{2\lambda}.
\]
The next local maximum is at (y=x+(\pi-\delta)/\lambda), so
\[
0<y-x\le\frac{4\pi}{3\lambda}<P,
\qquad h_\lambda(y)=R/\lambda.
\]
It follows that
\[
h_\lambda(y)-h_\lambda(x)
\ge\frac{3R}{2\lambda}
\ge\frac{3\pi m}{2\lambda}
>\frac{4\pi m}{3\lambda}
\ge m(y-x),
\]
and therefore (f_\lambda(y)>f_\lambda(x)). Periodicity of (h_\lambda) gives
(f_\lambda(x+P)=f_\lambda(x)-mP<f_\lambda(x)).
Since (y<x+P\le L), continuity supplies (z\in(y,x+P)) with
(f_\lambda(z)=f_\lambda(x)). Thus every such (x) is invisible. This explicitly checks the required next-maximum and next-period blocking order.

The trough window has width (P/3) in each period. For any interval of length (T), its intersection with this periodic window has measure at least (T/3-P): discard at most one incomplete period and count the complete periods. Taking (T=L-P) gives
\[
|I_{\rm trough}\cap[0,L-P]|
\ge (L-P)/3-P=L/3-4P/3.
\]
The condition \(\lambda\ge32\pi/L\) is exactly (P\le L/16), which makes this lower bound at least (L/4). Since the graph arc-length density is at least one, the invisible arc length is at least (L/4). On (E_m), (|h_\lambda'|\le R\le2\pi m), so total graph length is at most (L\sqrt{1+4\pi^2m^2}). Therefore
\[
Q_\lambda\le1-\frac1{4\sqrt{1+4\pi^2m^2}}
\quad\text{on }E_m.
\]
All constants and the endpoint condition are consistent.

## 5. Rayleigh annulus and finite-frequency separation — PASS

Because (A,B) are independent standard normals, (R) is Rayleigh with
\[
\mathbb P(E_m)
=e^{-\pi^2m^2/2}-e^{-2\pi^2m^2}>0
\quad(m>0).
\]
Using (Q_\lambda\le1) off the annulus yields
\[
\Phi_\lambda\le1-
\frac{e^{-\pi^2m^2/2}-e^{-2\pi^2m^2}}
{4\sqrt{1+4\pi^2m^2}}<1
\quad(\lambda\ge32\pi/L).
\]
Together with \(\Phi_\lambda\to1\), this implies there exists a finite sufficiently small \(\lambda_s>0\) with \(\Phi_{\lambda_s}\) strictly larger than the bound, while any finite \(\lambda_f\ge32\pi/L\) obeys the bound. The argument proves separation of two finite-frequency examples; it does not merely compare a limit to a finite value. In fact, for the explicit choice \(L=m=1\), one can take \(\lambda_s=10^{-14}\) and \(\lambda_f=32\pi\): on \(|A|,|B|\le10^4\) and \(|B-1|\ge10^{-8}\), the derivative error is at most \(10^{-10}+5\cdot10^{-25}<10^{-8}\), so the low-frequency graph is strictly monotone and \(Q_{\lambda_s}=1\). Chebyshev and the standard normal density bound give \(\Phi_{\lambda_s}\ge1-4\cdot10^{-8}\). For the high-frequency loss, using \(\pi^2<10\), \(\pi^2>9\), \(e^5<200\), and \(e^{18}>10^7\) gives \(e^{-\pi^2/2}-e^{-2\pi^2}>1/201\) and \(4\sqrt{1+4\pi^2}<28\). Hence the high-frequency loss exceeds \(1/(201\cdot28)>4\cdot10^{-8}\), proving a fully explicit finite separation.

## 6. Measurability and proof completeness — PASS

The source manuscript does not give a separate measurability proof, but the visible set is measurable. For a fixed continuous path, the blocked set is the projection onto (x) of
\[
\{(x,y):0<x<y<L,\ f_\lambda(x)=f_\lambda(y)\}.
\]
Exhaust the open triangle by compact subsets (K_j\) with (y-x\ge1/j) and both coordinates at least (1/j) from the endpoints. Each compact projection is compact; their countable union is Borel. Joint measurability in ((A,B,x)) follows by the same compact-witness projection in the product with the finite-dimensional Gaussian parameter. The arc-length integrals are therefore measurable. The total length is positive and finite since the path is analytic on a compact interval. This supplies the routine measure-theoretic detail needed for the expectation and dominated-convergence steps.

## 7. Literature and source priority — HOLD

Wieacker, “Intersections of Random Hypersurfaces and Visibility,” *Probability Theory and Related Fields* 71 (1986), 405–433, DOI 10.1007/BF01000214, is genuine prior work and must be cited. Section 5 defines visibility of points in the complement of a stationary random closed set and proves bounds for expected visible volume and visible distance (Theorems 5–7). Its target is an x-star/visible region in the complement of a random closed set, not the normalized Hausdorff measure of visible points on a bounded Gaussian graph patch. It is related stochastic visibility theory, but the inspected theorems do not directly subsume this counterexample.

Two closer rough-surface precedents must also be included in any priority audit:

- G. S. Brown, “Shadowing by non-Gaussian random surfaces,” *IEEE Transactions on Antennas and Propagation* 28 (1980), 788–790, DOI 10.1109/TAP.1980.1142437. Its abstract describes a shadowing function for a rough surface and states that, under statistical independence of surface height and slopes, the bistatic function is determined by integration over the marginal slope density.
- C. Bourlier, G. Berginc and J. Saillard, “One- and Two-Dimensional Shadowing Functions for any Height and Slope Stationary Uncorrelated Surface in the Monostatic and Bistatic Configurations,” *IEEE Transactions on Antennas and Propagation* 50(3) (2002), 312–324, DOI 10.1109/8.999622. The paper explicitly distinguishes the rigorous Rice infinite-series statistical shadowing function from the Smith/Wagner approximations, which neglect height-slope correlation; its averaged approximate shadowing functions depend on slope PDFs. It compares those approximations with numerical correlated Gaussian-surface results.

These are materially relevant antecedents: they show that slope-law-only shadowing formulas have long been studied under specific rough-surface models and approximations. They do not, on the inspected evidence, prove the same functional as the source question, namely the expectation of the *random finite-domain Hausdorff-area ratio* for an arbitrary stationary (C^1) Gaussian graph. In particular, an infinite-surface pointwise shadowing function or an approximation based on height/slope independence must not be silently identified with this finite-domain ratio. Nevertheless, the overlap is close enough that novelty/priority cannot be certified from abstracts and snippets alone; inspect the full derivations and the exact older correlated-surface results before any novelty claim.

The indexed MathOverflow 508304 question text matches the source assumptions used above. Current indexed snapshots retrieved during this review show zero answers in the question listing, but direct retrieval of the complete current question/timeline and answer revisions was unavailable. The source MATCH decision therefore concerns the indexed statement only; historical priority remains HOLD until primary answer/timeline metadata and any relevant literature are checked.

## 8. Stronger companion observable and the closest finite-length predecessor

The same construction also refutes slope-law determination for the *unweighted mean pointwise visibility* on a finite parameter interval,
\[
\Psi_\lambda(L)=\frac1L\mathbb E\big[\operatorname{Leb}\{x\in(0,L):x\text{ is visible}\}\big].
\]
On \(E_m\), the trough-window argument makes at least \(L/4\) parameter values invisible, so
\[
\Psi_\lambda(L)\le1-\frac14\mathbb P(E_m)
=1-\frac14\left(e^{-\pi^2m^2/2}-e^{-2\pi^2m^2}\right)
\quad(\lambda\ge32\pi/L).
\]
At low frequency, strict monotonicity eventually holds almost surely for every realization with \(B\ne m\); hence the normalized Lebesgue measure of visible parameter values tends to one almost surely and bounded convergence gives \(\Psi_\lambda(L)\to1\). This is a second, analytically explicit correlation-dependence statement.

The closest predecessor found is Bourlier, Saillard and Berginc, “Effect of Correlation Between Shadowing and Shadowed Points on the Wagner and Smith Monostatic One-Dimensional Shadowing Functions,” *IEEE Transactions on Antennas and Propagation* 48(3) (2000), 437–447, DOI 10.1109/8.841905. On p. 437, equations (1)–(3) define the finite-observation-length probability that a surface point of prescribed height and slope is illuminated, then average it over the joint height/slope density. For a stationary graph on a finite patch \([0,L]\), the unweighted mean pointwise visibility \(\Psi_\lambda(L)=L^{-1}\mathbb E\operatorname{Leb}(V_\lambda)\) is the average of these pointwise probabilities over the remaining observation lengths: \(\Psi_\lambda(L)=L^{-1}\int_0^L S_\lambda(1,L-x)\,dx\), with the ray orientation matched. It is not the single fixed-length quantity \(S_\lambda(1,L)\). The paper explicitly says the rigorous shadowing function is given by Rice's infinite series; its closed-form correlation-dependent expressions in Section III are modified Wagner/Smith approximations, compared with a generated correlated Gaussian surface. It therefore predates the broad pointwise correlation-dependence insight, although it does not calculate the source question's expectation of a random arc-length-normalized ratio. Thus the broad physical insight that finite-length shadowing can depend on correlation is established prior literature, not a novelty of this counterexample. The exact observable there is an averaged pointwise illumination probability; it is not visibly the same as \(\mathbb E[\mathcal H^1(V)/\mathcal H^1(S)]\), which has a random arc-length denominator. The companion \(\Psi_\lambda\) above is directly comparable to that finite-length pointwise shadowing functional, while the main arc-length-ratio theorem is stronger and remains a distinct statement requiring a precise functional-by-functional comparison. This substantially narrows the novelty claim: do not advertise “correlation affects visibility” as new; the candidate's contribution is an explicit stationary Gaussian sinusoidal family with exact finite-frequency bounds for the source's normalized graph-patch ratio.

A direct fixed-window pointwise statement is also immediate. Let \(S_\lambda(L)\) be the probability that the graph point at \(x=0\) is visible when only the segment \([0,L]\) is observed. At low frequency \(S_\lambda(L)\to1\), by the same eventual monotonicity argument. At high frequency, the event \(E_m\) together with the phase condition \(\theta\in[3\pi/2-\pi/3,3\pi/2+\pi/3]\pmod{2\pi}\) blocks the origin before the next period \(P=2\pi/\lambda\le L/16\). Since the phase is uniform and independent of \(R\),
\[
S_\lambda(L)\le1-\frac13\left(e^{-\pi^2m^2/2}-e^{-2\pi^2m^2}\right)
\quad(\lambda\ge32\pi/L).
\]
This matches the finite-observation-length pointwise shadowing functional \(S(\theta,L)\) of Bourlier–Saillard–Berginc (2000), after matching the ray orientation. That paper already treats the dependence of this pointwise functional on height/slope statistics and autocorrelation; this explicit example is not a new general principle. The expected random arc-length ratio remains the distinct target.

## 9. Extension to every graph dimension

The one-dimensional counterexample is already enough to refute a universal assertion over all \(n\), but it also embeds without loss into every fixed \(n\ge1\). Take
\[
D=(0,L)\times(0,1)^{n-1},\qquad
h_\lambda(x_1,\ldots,x_n)=\frac{A\cos(\lambda x_1)+B\sin(\lambda x_1)}{\lambda},
\]
and \(\omega=(e_1,m)/\sqrt{1+m^2}\in S^n\), with \(m>0\). The covariance is
\[
\mathbb E[h_\lambda(x)h_\lambda(y)]
=\lambda^{-2}\cos(\lambda(x_1-y_1)),
\]
which is translation invariant on \(\mathbb R^n\); paths are analytic. The gradient at the origin is \((B,0,\ldots,0)\) for every \(\lambda\), so its law is fixed.

A ray parallel to \(\omega\) preserves \(x'=(x_2,\ldots,x_n)\). Hence the ray/graph intersection criterion on each transverse fibre is exactly \(y_1>x_1\) and \(f_\lambda(y_1)=f_\lambda(x_1)\). The graph metric is block diagonal with determinant \(1+h_\lambda'(x_1)^2\), so its \(n\)-area element is \(\sqrt{1+h_\lambda'(x_1)^2}\,dx_1\,dx'\). The visible set is the product of the one-dimensional visible set with \((0,1)^{n-1}\), and both visible and total \(n\)-area acquire the same factor \(\operatorname{Leb}((0,1)^{n-1})=1\). Thus the normalized Hausdorff-area ratio is exactly the one-dimensional \(Q_\lambda\), with every bound unchanged. Rotating the horizontal coordinates aligns \(e_1\) with any prescribed nonzero horizontal component of an oblique viewing direction. This removes any concern that the disproof is an artifact of choosing \(n=1\).

## Supporting checks and limitations

`sims/test_visibility_geometry62.py` checks the period-window constants, next-maximum margin, arc-length loss bound, and one explicit finite parameter separation using rational arithmetic where possible and floating-point evaluation only for the final Gaussian tail comparison. It passes locally. It is a consistency check, not a proof of the analytic/probabilistic statements. The proof itself is analytic and no finite-grid computation is used as evidence.

**Final review:** mathematical proof obligations PASS; source statement MATCH; external novelty/priority HOLD. Do not increment the verified solution count. A second independent review must cite the exact manuscript blob above.