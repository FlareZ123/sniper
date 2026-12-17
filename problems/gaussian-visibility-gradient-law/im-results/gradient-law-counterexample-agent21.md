# A stationary Gaussian counterexample: visibility is not determined by the one-point gradient law

**Status: complete author-level disproof candidate; independent mathematical reviews and external novelty/priority review pending.**

## Original question

Kartik Tyagi, “Does visibility proportion of a Gaussian graph hypersurface depend only on gradient distribution?”, MathOverflow question 508304: https://mathoverflow.net/questions/508304/does-visibility-proportion-of-a-gaussian-graph-hypersurface-depend-only-on-gradi. The complete indexed statement was retrieved on 2026-12-15. It asks whether the expected fraction of graph surface measure visible in a fixed direction with nonzero vertical component is determined solely by the law of the gradient at one point.

## Theorem

Fix L,m>0. For every λ>0, let
\[
h_\lambda(x)=\frac{A\cos(\lambda x)+B\sin(\lambda x)}{\lambda},
\]
where A,B are independent standard normals. Let D=(0,L), Sλ={(x,hλ(x)):x∈D}, and ω=(1,m)/√(1+m²). Define
\[
\Phi_\lambda=\mathbb E\left[\frac{\mathcal H^1(V_\omega(S_\lambda))}{\mathcal H^1(S_\lambda)}\right].
\]
All hλ are centered, strictly stationary Gaussian processes with analytic paths, and hλ'(0)=B∼N(0,1) for every λ. Nevertheless,
\[
\lim_{\lambda\downarrow0}\Phi_\lambda=1,
\]
while for every λ≥32π/L,
\[
\Phi_\lambda\le1-
\frac{e^{-\pi^2m^2/2}-e^{-2\pi^2m^2}}
{4\sqrt{1+4\pi^2m^2}}<1.
\]
Thus two fields with identical one-point gradient distributions have different expected visible arc-length proportions. The proposed dependence on the gradient law alone is false.

### Extension to every dimension

For any n≥1, take
\[
\widetilde h_\lambda(x_1,\ldots,x_n)=h_\lambda(x_1),
\quad D=(0,L)\times(0,1)^{n-1},
\quad \widetilde\omega=\frac{(1,0,\ldots,0,m)}{\sqrt{1+m^2}}.
\]
This is again a centered stationary Gaussian field with analytic paths, and its one-point gradient law is the same for every λ, namely \((B,0,\ldots,0)\). Along each fixed transverse coordinate \(x'=(x_2,\ldots,x_n)\), a forward ray changes only \(x_1\), so the visibility criterion is exactly the one-dimensional criterion for \(f_\lambda=h_\lambda-mx_1\). The graph area element is \(\sqrt{1+h_\lambda'(x_1)^2}\,dx_1\,dx'\); the transverse cross-section has volume one. Hence the \(n\)-dimensional visible-area ratio is exactly \(Q_\lambda(A,B)\), not merely an approximation. The counterexample therefore applies in every dimension n. The gradient covariance is singular for n>1; the source question imposes no nondegeneracy assumption. A nonsingular-gradient or ergodic strengthening is not claimed.

## Proof

The covariance is E[hλ(x)hλ(y)]=λ⁻²cos(λ(x−y)), so the process is strictly stationary. Its derivative is hλ'(x)=−A sin(λx)+B cos(λx), which is N(0,1) at every x.

Put fλ(x)=hλ(x)−mx. A graph point at x is blocked by a later graph point y>x along the forward ray in direction ω exactly when
\[
h_\lambda(y)-h_\lambda(x)=m(y-x),
\]
or fλ(y)=fλ(x). Thus x is visible iff fλ(x) is never attained later. The graph arc-length density is wλ(x)=√(1+hλ'(x)²), so the random visible fraction is
\[
Q_\lambda=\frac{\int_{E_\lambda}w_\lambda(x)\,dx}{\int_0^Lw_\lambda(x)\,dx}\in[0,1],
\]
where Eλ is the visible parameter set, and Φλ=E[Qλ].

**Measurability.** For a fixed continuous path, the blocked set is
\[
B_\lambda=\{x\in(0,L):\exists y\in(x,L)\text{ with }f_\lambda(y)=f_\lambda(x)\}.
\]
For integers k,j≥1, the sets
\[
K_{k,j}=\{(x,y)\in[0,L]^2:y\ge x+1/k,\ y\le L-1/j,\ f_\lambda(y)=f_\lambda(x)\}
\]
are compact, and their projections onto the x-coordinate are compact. Every blocked x∈(0,L) belongs to one such projection, and every projected x in (0,L) has a witness y∈(x,L). Thus the exact identity is
\[
B_\lambda=\left(\bigcup_{k,j\ge1}\pi_x K_{k,j}\right)\cap(0,L).
\]
The right side is Borel because each projection is compact. Joint measurability in (A,B,x) follows by applying the same compact-fibre projection argument in each bounded (A,B)-box and intersecting the projected x-coordinate with (0,L), then taking a countable union over the boxes. Hence the visible-set integral and Qλ are measurable, so dominated convergence is legitimate.

**Low frequency.** For every fixed (A,B),
\[
\sup_{x\in[0,L]}|h_\lambda'(x)-B|\to0
\quad(\lambda\downarrow0).
\]
Since P(B=m)=0, almost surely B≠m. For each such realization, hλ'(x)−m has a fixed strict sign on [0,L] for all sufficiently small λ. Then fλ is strictly monotone and every point is visible, so Qλ→1 almost surely. Dominated convergence gives Φλ→1.

**High frequency.** Let R=√(A²+B²), and consider E_m={πm≤R≤2πm}. Choose a phase θ with
\[
h_\lambda(x)=\frac R\lambda\sin(\lambda x+\theta),
\]
and put P=2π/λ. For 0<x<L−P whose phase lies in the trough window [3π/2−π/3,3π/2+π/3] modulo 2π, write the phase as 3π/2+δ, |δ|≤π/3. Then hλ(x)=−(R/λ)cosδ≤−R/(2λ). The next local maximum occurs at y=x+(π−δ)/λ, where
\[
0<y-x\le\frac{4\pi}{3\lambda}<P,\qquad h_\lambda(y)=R/\lambda.
\]
On E_m,
\[
h_\lambda(y)-h_\lambda(x)\ge\frac{3R}{2\lambda}
\ge\frac{3\pi m}{2\lambda}
>\frac{4\pi m}{3\lambda}\ge m(y-x).
\]
Hence fλ(y)>fλ(x). But periodicity gives fλ(x+P)=fλ(x)−mP<fλ(x). Since y<x+P≤L, continuity gives z∈(y,x+P) with fλ(z)=fλ(x). Every such x is therefore invisible.

The trough window occupies one third of each phase period. In any interval of length L−P, its parameter measure is at least (L−P)/3−P=L/3−4P/3. If P≤L/16, this is at least L/4; this condition is exactly λ≥32π/L. On E_m, total graph length is at most L√(1+R²)≤L√(1+4π²m²), while the invisible portion has arc length at least its parameter measure, hence at least L/4. Thus on E_m,
\[
Q_\lambda\le1-\frac1{4\sqrt{1+4\pi^2m^2}}.
\]
Outside E_m use Qλ≤1. Since R is Rayleigh,
\[
P(E_m)=e^{-\pi^2m^2/2}-e^{-2\pi^2m^2}>0.
\]
Taking expectations proves the high-frequency bound.

The low-frequency limit is 1 and the high-frequency bound is strictly below 1. Choosing λ_s sufficiently small and λ_f≥32π/L gives Φλs>Φλf, completing the disproof. ∎

### An explicit finite pair

For completeness, the separation can be made fully explicit with L=m=1, λ_s=10⁻¹⁴, and λ_f=32π. On
\[
G=\{|A|\le10^4,\ |B|\le10^4,\ |B-1|\ge10^{-8}\},
\]
the low-frequency derivative obeys, uniformly on [0,1],
\[
|h'_{\lambda_s}(x)-B|
\le |A|\lambda_s+|B|\lambda_s^2/2
\le10^{-10}+5\cdot10^{-25}<10^{-8}.
\]
Thus f'_{\lambda_s}=h'_{\lambda_s}−1 has the strict sign of B−1 throughout the interval, so Q_{\lambda_s}=1 on G. Chebyshev's inequality gives P(|A|>10⁴)≤10⁻⁸ and P(|B|>10⁴)≤10⁻⁸; the standard-normal density bound gives P(|B−1|<10⁻⁸)≤8·10⁻⁹. Hence P(G^c)<4·10⁻⁸ and
\[
\Phi_{\lambda_s}\ge1-4\cdot10^{-8}.
\]
For λ_f=32π, the high-frequency estimate with m=1 gives
\[
1-\Phi_{\lambda_f}\ge
\frac{e^{-\pi^2/2}-e^{-2\pi^2}}{4\sqrt{1+4\pi^2}}
>\frac1{201\cdot28}>4\cdot10^{-8}.
\]
For the last inequality, use π²<10, π²>9, e⁵<200, e¹⁸>10⁷, and √41<7. Therefore Φ_{\lambda_f}<Φ_{\lambda_s} for these two explicit finite frequencies.

## Related prior work and novelty boundary

The related shadowing/visibility literature is substantial. It must be compared at the level of the precise random variable, measure weighting, and finite-domain normalization:

- C. Bourlier, J. Saillard, and G. Berginc, *The shadowing function*, Progress in Electromagnetics Research 27 (2000), 226–287. Section 2.2.2, equations (2.1)–(2.2), defines a finite-observation-length shadowing probability for an arbitrary point conditioned on its height and slope, then averages over their joint density. Later sections incorporate height/slope and shadowed/shadowing-point correlations for finite observation lengths and general autocorrelation functions. This is highly relevant prior work. Its displayed average is a pointwise illumination probability (equivalently an expected projected-area fraction under stationarity), not the expectation of the random normalized Hausdorff-area ratio \(\mathbb E[\mathcal H^1(V)/\mathcal H^1(S)]\) in the source question.
- C. Bourlier, J. Saillard, and G. Berginc, “Effect of Correlation Between Shadowing and Shadowed Points on the Wagner and Smith Monostatic One-Dimensional Shadowing Functions,” *IEEE Transactions on Antennas and Propagation* 48(3) (2000), 437–446, DOI: https://doi.org/10.1109/8.841905. This explicitly studies long-range shadowing correlations and compares correlated models with Rice-series/reference calculations.
- C. Bourlier, G. Berginc, and J. Saillard, “One- and two-dimensional shadowing functions for any height and slope stationary uncorrelated surface in the monostatic and bistatic configurations,” *IEEE Transactions on Antennas and Propagation* 50(3) (2002), 312–324, DOI: https://doi.org/10.1109/8.999622; and “Monostatic and bistatic statistical shadowing functions from a one-dimensional stationary randomly rough surface according to the observation length: I. Single scattering,” *Waves in Random Media* 12(2) (2002), 145–173, DOI: https://doi.org/10.1088/0959-7174/12/2/301. These treat finite-length random-surface shadowing and require direct comparison.
- J. A. Wieacker, “Intersections of Random Hypersurfaces and Visibility,” *Probability Theory and Related Fields* 71 (1986), 405–433, DOI: https://doi.org/10.1007/BF01000214, studies expected visible volume/distance for stationary random closed hypersurfaces.
- J. A. Wieacker, “Geometric inequalities for random surfaces,” DOI: https://doi.org/10.1002/mana.19891420106. Its full text remains a priority check.
- J. Seyb, A. d’Eon, B. Bitterli, and J. Jarosz, “From Microfacets to Participating Media: A Unified Theory of Light Transport with Stochastic Geometry,” *ACM Transactions on Graphics* 43(4) (2024), Article 112, DOI: https://doi.org/10.1145/3658121. Section 5.2 reports that heightfield Gaussian-process implicit-surface visible-normal distributions can depend on the full covariance-kernel shape even at fixed microfacet roughness \(\alpha=\sqrt{-2k''(0)}\). This is strong adjacent precedent for correlation-dependent visibility, but a visible-normal distribution is not the scalar finite-patch ratio \(\Phi\) here.
- J. Seyb et al., “Gaussian Process Implicit Surfaces as Participating Media: Realization-Free Rendering from Level-Crossing Statistics,” arXiv:2609.14695 (2026), https://arxiv.org/abs/2609.14695, distinguishes exact ray-history-dependent transport from local-conditioning approximations based on pointwise field/gradient statistics. It is close context, but not the bounded graph-patch normalized Hausdorff fraction.
- Tamisier et al., “Visibility Evaluation in Microfacet Theory,” *IEEE Transactions on Visualization and Computer Graphics* (2025), DOI: https://doi.org/10.1109/TVCG.2024.3363659, and “3D geometric attenuation factor for discrete Gaussian microsurfaces,” DOI: https://doi.org/10.1016/j.optlaseng.2024.108656, are related rough-surface visibility work; the latter needs full-text comparison.

The broad qualitative message that exact visibility can depend on spatial correlations is not new in microfacet/GPIS and rough-surface literature. The potentially novel contribution is the rigorous analytic counterexample for this precise finite-patch normalized Hausdorff functional with exactly matched one-point gradient law. Novelty is **HOLD**, not FAIL and not cleared, until the exact estimand, measure weighting, and finite-domain normalization are compared with the cited sources. Do not count this as a novel open-problem solution merely because a public index shows zero answers.


## Scope and evidence

The proof is analytic and uses no finite computation. The example is stationary but not ergodic (its spectral measure is supported on one frequency pair); ergodicity is not required in the source question, and no ergodic strengthening is claimed. A deterministic-seed numerical sanity check is provided separately but is not proof evidence.

The target MathOverflow tag-listing entry is indexed with score 1 and 0 answers, but a separate cached index result has been interpreted as showing 2 answers. The apparent adjacent-listing snippet may explain the discrepancy, but the primary page/API/timeline metadata remains inaccessible; therefore the answer count and open status remain unresolved. Do not claim priority or count this as a novel open-problem solution until the primary source and the related shadowing/GPIS literature are checked. Reviews of the core proof pass, but the explicit finite pair, measurability paragraph, and dimensional lift require confirmation on this revised manuscript.
