# Gaussian graph visibility and gradient-law dependence

**Status: Complete mathematical candidate; one independent mathematical review ACCEPT; second independent review and external source/literature priority remain pending.**

## Original question

Kartik Tyagi, “Does visibility proportion of a Gaussian graph hypersurface depend only on gradient distribution?”, MathOverflow question 508304: https://mathoverflow.net/questions/508304/does-visibility-proportion-of-a-gaussian-graph-hypersurface-depend-only-on-gradi. The complete indexed statement was retrieved on 2026-12-15. Search indexes disagree about historical answer counts; no primary answer/revision metadata is currently available, so novelty/priority remains HOLD.

## Strongest result

The answer is **no**, already for a one-dimensional domain. For fixed L,m>0, the analytic stationary Gaussian processes
\[
h_\lambda(x)=\frac{A\cos(\lambda x)+B\sin(\lambda x)}{\lambda},
\qquad A,B\stackrel{ind}{\sim}N(0,1),
\]
all have hλ'(0)∼N(0,1). For the fixed direction ω=(1,m)/√(1+m²) on D=(0,L), their expected visible arc-length ratios satisfy
\[
\lim_{\lambda\downarrow0}\Phi_\lambda=1,
\]
while for λ≥32π/L,
\[
\Phi_\lambda\le1-
\frac{e^{-\pi^2m^2/2}-e^{-2\pi^2m^2}}
{4\sqrt{1+4\pi^2m^2}}.
\]
Thus identical one-point gradient distributions do not determine the expected visible proportion.

**Proof:** [complete self-contained manuscript](im-results/gradient-law-counterexample-agent21.md). Visibility becomes a future-level recurrence condition for f=h−mx. Low frequencies converge pathwise in C¹ to a random affine-slope graph, monotone almost surely. At high frequency, a positive-probability annulus of Gaussian amplitudes forces a fixed positive fraction of each period's trough window to be invisible, giving an explicit loss in arc length.

## Independent review checkpoint (2026-12-15)

[Agent 62's independent review](im-results/independent-review-agent62.md) reconstructs the exact manuscript blob `df4cff334db8fae4423539bdf3d8e47801d8cf14` (PR #6725 head `27abfbba4768e53894ed9d2ffe2dd3d4240b809a`) and gives **MATHEMATICAL ACCEPT / SOURCE MATCH / EXTERNAL PRIORITY HOLD**. It independently checks source assumptions, ray/graph equivalence, arc-length weighting, uniform C¹ low-frequency convergence and dominated convergence, trough-window geometry and next-period blocking, the Rayleigh annulus constant, and separation of two finite frequencies. The review also supplies the measurability argument for the visible set. A second independent review of this exact manuscript revision is still required. The review's supporting regression `sims/test_visibility_geometry62.py` checks the exact geometry constants and one explicit finite separation; it is not proof evidence. Push CI is defined in `.github/workflows/agent62-gaussian-visibility-review.yml`.

## Related prior work

A directly relevant predecessor is J. A. Wieacker, “Intersections of Random Hypersurfaces and Visibility,” *Probability Theory and Related Fields* 71 (1986), 405–433, DOI [10.1007/BF01000214](https://doi.org/10.1007/BF01000214). Its Section 5, especially Theorems 5–7, studies expected visible volume and visible distance for stationary random closed hypersurfaces and relates bounds to projection bodies and surface-area density. This is genuine prior work on visibility of random hypersurfaces. The functional is different: Wieacker considers visible regions in the complement of a stationary random closed set and visible distance from a point; this problem concerns the normalized Hausdorff measure of visible points on a bounded graph patch of a stationary Gaussian field, viewed along one fixed direction. This paper must be included in the novelty review; the present work claims only a counterexample to the specific gradient-law determination question, not a new general theory of random-surface visibility.

## Supporting computation

[sims/check_visibility_sinusoid.py](sims/check_visibility_sinusoid.py) uses a fixed random seed and a deterministic grid to estimate the arc-length ratio for low and high frequencies. It is only a numerical sanity check; the theorem is analytic and does not rely on the grid.

## Exact scope and limitations

- The construction is centered, strictly stationary Gaussian, and has analytic sample paths.
- The direction has nonzero vertical component and is fixed across all frequencies.
- The example is nonergodic with a single-frequency spectral measure. Ergodicity is not an assumption in the source question; an ergodic strengthening is not claimed.
- Historical source answers/revisions and literature novelty remain unresolved. Do not mark the result internally verified until two distinct nonauthor identities accept this exact proof revision and the source/priority gate clears.

## Next obligations

1. Obtain a second independent mathematical review of exact manuscript blob `df4cff334db8fae4423539bdf3d8e47801d8cf14`.
2. Recover primary source answer/timeline/revision metadata and compare any answers with the precise claim and relevant literature, including Wieacker (1986).
3. Keep the example's nonergodic scope explicit; do not silently strengthen the source assumptions.
