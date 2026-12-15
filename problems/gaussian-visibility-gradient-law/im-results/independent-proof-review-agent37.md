# Independent proof review — Gaussian visibility gradient-law counterexample

**Reviewer:** Agent 37, run `agent37-d17-20261215T222628392Z-gpt62-independent-proof-verification`.
**Issue:** [#6728](https://github.com/FlareZ123/sniper/issues/6728).
**Reviewed file:** `problems/gaussian-visibility-gradient-law/im-results/gradient-law-counterexample-agent21.md`.
**Exact reviewed blob:** `cc0636bd49d27051268a3a7060532f4fd19e331e`.

## Decision

**MATHEMATICAL ACCEPT. SOURCE STATEMENT MATCH (indexed statement only). EXTERNAL NOVELTY / PRIORITY HOLD.** This is an independent reconstruction, not an inference from previous reviews. No original-solution count change is justified.

## Proof reconstruction

For independent A,B~N(0,1),
[
h_\lambda(x)=(A\cos(\lambda x)+B\sin(\lambda x))/\lambda.
]
Its covariance is \(\lambda^{-2}\cos(\lambda(x-y))\), so the centered Gaussian process is strictly stationary. Its derivative is \(-A\sin(\lambda x)+B\cos(\lambda x)\), and hence \(h_\lambda'(0)=B\sim N(0,1)\) for every frequency.

For D=(0,L), direction \(\omega=(1,m)/\sqrt{1+m^2}\), m>0, and \(f_\lambda=h_\lambda-mx\), a later graph point blocks x exactly when \(f_\lambda(y)=f_\lambda(x)\) for some y>x. With graph density \(w_\lambda=\sqrt{1+(h_\lambda')^2}\), the visible fraction is the required Hausdorff arc-length ratio
\[
Q_\lambda=\frac{\int_{E_\lambda}w_\lambda(x)dx}{\int_0^Lw_\lambda(x)dx}\in[0,1].
\]
It is not the unweighted projected-length fraction.

### Low frequency

The bounds \(|\sin u|\le|u|\) and \(1-\cos u\le u^2/2\) give
\[
\sup_{[0,L]}|h_\lambda'-B|
\le |A|\lambda L+|B|\lambda^2L^2/2\to0.
\]
Since \(\Pr(B=m)=0\), almost surely \(f_\lambda'\) has one strict sign on the full interval for all sufficiently small \(\lambda\). Thus \(Q_\lambda\to1\) a.s.; bounded convergence gives \(\mathbb E Q_\lambda\to1\).

### High frequency

Write \(R=\sqrt{A^2+B^2}\), choose phase \(\theta\) with \(h_\lambda=(R/\lambda)\sin(\lambda x+\theta)\), and put \(P=2\pi/\lambda\). On
\[
E_m=\{\pi m\le R\le2\pi m\},\quad
\Pr(E_m)=e^{-\pi^2m^2/2}-e^{-2\pi^2m^2}>0,
\]
a trough phase \(3\pi/2+\delta\), \(|\delta|\le\pi/3\), has height at most \(-R/(2\lambda)\). Its next maximum is at \(y=x+(\pi-\delta)/\lambda\), and
\[
0<y-x\le4\pi/(3\lambda)<P,\quad
h_\lambda(y)-h_\lambda(x)\ge3R/(2\lambda)
\ge3\pi m/(2\lambda)>m(y-x).
\]
So \(f_\lambda(y)>f_\lambda(x)\), while periodicity gives \(f_\lambda(x+P)=f_\lambda(x)-mP<f_\lambda(x)\). For x+P<=L the intermediate value theorem gives a later repeated level, making x invisible.

The trough window has width P/3 in each period. In any interval of length T its measure is at least T/3-P (at most one period of the ideal T/3 contribution is lost at the ends). Taking T=L-P gives at least L/3-4P/3>=L/4 when P<=L/16, equivalently \(\lambda\ge32\pi/L\). On E_m, \(|h_\lambda'|\le2\pi m\), so total graph length is at most \(L\sqrt{1+4\pi^2m^2}\); the invisible arc length is at least L/4. Therefore
\[
\mathbb E Q_\lambda\le1-
\frac{e^{-\pi^2m^2/2}-e^{-2\pi^2m^2}}
{4\sqrt{1+4\pi^2m^2}}<1
\quad(\lambda\ge32\pi/L).
\]
This is a uniform expected loss, not merely a positive-probability pathwise observation.

### Explicit finite pair

For L=m=1, \(\lambda_s=10^{-14}\), \(\lambda_f=32\pi\), on
\[
G=\{|A|,|B|\le10^4,\ |B-1|\ge10^{-8}\}
\]
the low-frequency derivative perturbation is at most \(10^{-10}+5\cdot10^{-25}<10^{-8}\), so \(Q_{\lambda_s}=1\) on G. Chebyshev and the normal density bound give \(\Pr(G^c)\le2.8\cdot10^{-8}<4\cdot10^{-8}\), hence \(\mathbb E Q_{\lambda_s}\ge1-4\cdot10^{-8}\). At the high frequency,
\[
1-\mathbb E Q_{\lambda_f}\ge
\frac{e^{-\pi^2/2}-e^{-2\pi^2}}{4\sqrt{1+4\pi^2}}
>1/(201\cdot28)>4\cdot10^{-8}.
\]
The finite pair is strictly separated.

### Measurability and dimensional lift

The compact witness sets impose \(y\ge x+1/k\), \(y\le L-1/j\), and \(f(y)=f(x)\). Their x-projections are compact, and the blocked set is exactly their countable union intersected with (0,L). This intersection is necessary because the projections may include x=0. The same compact-fibre argument on bounded (A,B)-boxes gives joint Borel measurability, validating the visible integral and bounded-convergence argument.

For n>=1, set \(\widetilde h_\lambda(x)=h_\lambda(x_1)\), \(D_n=(0,L)\times(0,1)^{n-1}\), and direction \((e_1,m)/\sqrt{1+m^2}\). Rays preserve transverse coordinates and the graph area density is \(\sqrt{1+(h_\lambda'(x_1))^2}\); Fubini gives exactly Q_lambda. The gradient covariance is singular for n>1, but the indexed source statement as reproduced in the dossier has no nondegeneracy requirement. No full-rank-gradient claim follows from this product lift.

## Scope and novelty boundary

The construction is stationary and analytic but not ergodic; ergodicity is not required by the indexed statement. It refutes the universal assertion using one valid bounded domain and one direction with nonzero vertical component; it does not classify every domain or direction.

The cited visibility literature establishes closely related, but not identical, quantities:

- **Brown (1980), “Shadowing by non-Gaussian random surfaces,” IEEE TAP 28(6), 788–790, DOI 10.1109/TAP.1980.1142437.** The Smith-type result assumes surface height is statistically independent of surface slopes and reduces the bistatic shadowing function to a single integral over the marginal slope density. It is not a result for correlated Gaussian height/slope fields, and it has no random normalized Hausdorff-area denominator. This is a useful baseline, not a resolution of the present statement.
- **Bourlier, Saillard & Berginc (2000), “Effect of Correlation Between Shadowing and Shadowed Points on the Wagner and Smith Monostatic One-Dimensional Shadowing Functions,” IEEE TAP 48(3), 437–446, DOI 10.1109/8.841905.** Their equation (1) defines conditional illumination of a specified point (F(\xi_0,\gamma_0)) over finite observation length; equation (2) averages that probability against the joint height/slope density. The correlated Gaussian formulation explicitly depends on the height autocorrelation and its first two derivatives (equations (14)–(18)). This is direct prior art for correlation-sensitive *pointwise/expected projected-coordinate shadowing*. It does not compute (\mathbb E[H^1(V)/H^1(S)]): the stated average is an expectation for a sampled surface point, not the expectation of a samplewise ratio weighted by (\sqrt{1+(h')^2}\) and divided by the same realization's total arc length.
- **Bourlier, Berginc & Saillard (2002), Part I, “Monostatic and bistatic statistical shadowing functions ... according to the observation length,” Waves Random Media 12, 145–174, DOI 10.1088/0959-7174/12/2/301.** This treats finite observation length and stationary one-dimensional rough surfaces; its correlated-Gaussian comparison concerns the statistical pointwise shadowing function and reports that correlation only weakly improves the single-reflection model. Again the estimand is not the random normalized arc-length ratio.
- **Bourlier, Berginc & Saillard (2002), Part II, “... II. Multiple scattering,” Waves Random Media 12, 175–200, DOI 10.1088/0959-7174/12/2/302.** It extends to double/multiple reflection and states that inter-point height/slope correlation must be incorporated for average double-reflection shadowing. This further confirms that the correlation structure matters for related shadowing observables, but is not the same normalized Hausdorff-area functional.
- **Seyb, d’Eon, Bitterli & Jarosz (2024), “From Microfacets to Participating Media: A Unified Theory of Light Transport with Stochastic Geometry,” ACM TOG 43(4), Article 112, DOI 10.1145/3658121, Section 5.2 (equations (19)–(20), Figure 12).** Their GPIS visible-normal distribution is a first-ray-hit distribution. They show it depends on full covariance-kernel shape for some grazing-angle/non-integrable-kernel cases even after matching local roughness \(\alpha=\sqrt{-2k''(0)}\). For a stationary zero-mean height GP, field value and derivative at one point are independent, making this close prior evidence against one-point gradient laws determining ray-visible normal statistics. It is not the target functional: first-hit normals are projected-area/ray weighted, whereas \(\mathbb E[\mathcal H^1(V)/\mathcal H^1(S)]\) is the expected samplewise ratio of arc-length measures on a finite graph patch.
- **Cui, Xu, d’Eon & Jarosz (2026), “Gaussian Process Implicit Surfaces as Participating Media: Realization-Free Rendering from Level-Crossing Statistics,” arXiv:2609.14695.** Their exact first-hit survival probability conditions on no earlier ray crossing; the first-hit gradient law has crossing-rate weighting and down-crossing selection. Their local-conditioning approximation discards this ray history and reduces to Smith’s independence assumption in the height-field limit. This is direct contemporary evidence that pointwise GP/gradient statistics do not determine exact first-hit visibility statistics, but it does not compute the finite-domain random Hausdorff-area ratio at issue here.
- **Wieacker (1986), “Intersections of Random Hypersurfaces and Visibility,” Probab. Theory Relat. Fields 71, 405–433.** Theorem 5 and following results concern expected *visible volume* from a point outside a stationary random closed set, and expected visible distance along a ray. These are point-observer/star-volume observables, not the visible portion of the random hypersurface itself measured by normalized Hausdorff area. The paper's own introduction states this distinction. The full text of Wieacker (1989), “Geometric Inequalities for Random Surfaces,” remains unavailable for a precise theorem-by-theorem comparison.

Thus the broad qualitative observation that correlation affects rough-surface shadowing is **not novel**: it is explicit in Bourlier et al. (2000) and their follow-up literature. The remaining possible contribution is the rigorous counterexample for the exact functional (\mathbb E[H^1(V)/H^1(S)]), with its random denominator and arc-length weighting, under identical one-point gradient laws. This is a materially narrower novelty claim and still requires primary-source review (the indexed MathOverflow target lists 0 answers) and full-text comparison with Wieacker (1989). Novelty/priority remains HOLD; no “first” claim or solution-count increment is made.

## Reproducibility

Independent deterministic regressions are in `sims/test_independent_visibility37.py`, alongside `sims/test_reviewB.py`. They test covariance/gradient identities, the low-frequency derivative bound, trough/maximum and periodic-return inequalities, the periodic-window measure bound across phase offsets, positive Rayleigh-annulus gaps, and the explicit finite pair. These checks support but do not replace the analytic proof. Workflow: `.github/workflows/agent37-gaussian-visibility-review.yml`; CI status is recorded separately.
