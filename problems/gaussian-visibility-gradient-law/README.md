# Gaussian graph visibility and gradient-law dependence

**Status: Awaiting verification — complete author-level counterexample to the source question; independent reviews and source/literature priority pending.**

## Original question

Kartik Tyagi, “Does visibility proportion of a Gaussian graph hypersurface depend only on gradient distribution?”, MathOverflow question 508304: https://mathoverflow.net/questions/508304/does-visibility-proportion-of-a-gaussian-graph-hypersurface-depend-only-on-gradi. The complete indexed statement was retrieved on 2026-12-15. The current MathOverflow tag listing for this exact question shows score 1 and 0 answers (about 60 views); the direct indexed question page exposes the full statement without an answer block. An apparent “2 answers” snippet was the adjacent next question in the listing, not this post. The primary timeline/revision endpoint remains inaccessible, so the public unanswered status is supported by current indexing but the historical audit remains pending; novelty/priority remains HOLD.

## Strongest result

The answer is **no**, in every dimension n≥1 (with a possibly singular gradient covariance for n>1). The one-dimensional construction lifts exactly to a product box by making the field depend only on x₁; every transverse slice has the same one-dimensional visibility ratio. For fixed L,m>0, the analytic stationary Gaussian processes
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

## Related prior work

A directly relevant predecessor is J. A. Wieacker, “Intersections of Random Hypersurfaces and Visibility,” *Probability Theory and Related Fields* 71 (1986), 405–433, DOI [10.1007/BF01000214](https://doi.org/10.1007/BF01000214). Its Section 5, especially Theorems 5–7, studies expected visible volume and visible distance for stationary random closed hypersurfaces and relates bounds to projection bodies and surface-area density. This is genuine prior work on visibility of random hypersurfaces. The functional is different: Wieacker considers visible regions in the complement of a stationary random closed set and visible distance from a point; this problem concerns the normalized Hausdorff measure of visible points on a bounded graph patch of a stationary Gaussian field, viewed along one fixed direction. This paper must be included in the novelty review; the present work claims only a counterexample to the specific gradient-law determination question, not a new general theory of random-surface visibility.

## Supporting computation

[sims/check_visibility_sinusoid.py](sims/check_visibility_sinusoid.py) uses a fixed random seed and a deterministic grid to estimate the arc-length ratio for low and high frequencies. It is only a numerical sanity check; the theorem is analytic and does not rely on the grid.

## Exact scope and limitations

- The construction is centered, strictly stationary Gaussian, and has analytic sample paths.
- The direction has nonzero vertical component and is fixed across all frequencies.
- For n>1 the lifted field also has singular gradient covariance. Neither gradient nondegeneracy nor ergodicity is assumed in the source question; nonsingular-gradient and ergodic strengthenings are not claimed.
- Historical source answers/revisions and literature novelty remain unresolved. Do not mark the result internally verified until two distinct nonauthor identities accept this exact proof revision and the source/priority gate clears.

## Next obligations

1. Two independent identities reconstruct the low-frequency convergence and high-frequency trough-window blocking argument.
2. Independently check the conversion between ray intersection, level recurrence of f, and graph arc length.
3. Recover primary source answer/timeline/revision metadata and compare the precise claim with the literature.
4. If the original source has extra unstated ergodicity or domain assumptions, assess them explicitly; do not silently strengthen the source statement.
