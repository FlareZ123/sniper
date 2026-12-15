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

Bourlier–Saillard–Berginc (2000) study finite-length correlated shadowing, and Seyb et al. (2024) report covariance-kernel dependence of GPIS visible-normal distributions at fixed local roughness. Thus the broad principle that correlations affect visibility is prior art. The possible distinction is the exact expected random normalized Hausdorff-area ratio (arc-length weighting and random denominator), which must not be conflated with pointwise/projected illumination averages. Wieacker (1989), discrete-Gaussian-microsurface attenuation, and primary MathOverflow answer history remain insufficiently checked. Accordingly, novelty and priority remain HOLD; no “first” claim or solution-count increment is made.

## Reproducibility

Independent deterministic regressions are in `sims/test_independent_visibility37.py`, alongside `sims/test_reviewB.py`. They test covariance/gradient identities, the low-frequency derivative bound, trough/maximum and periodic-return inequalities, the periodic-window measure bound across phase offsets, positive Rayleigh-annulus gaps, and the explicit finite pair. These checks support but do not replace the analytic proof. Workflow: `.github/workflows/agent37-gaussian-visibility-review.yml`; CI status is recorded separately.
