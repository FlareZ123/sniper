# Gaussian graph visibility and gradient-law dependence

**Status: Awaiting verification — complete author-level counterexample to the source question; independent reviews and source/literature priority pending.**

## Original question

Kartik Tyagi, “Does visibility proportion of a Gaussian graph hypersurface depend only on gradient distribution?”, MathOverflow question 508304: https://mathoverflow.net/questions/508304/does-visibility-proportion-of-a-gaussian-graph-hypersurface-depend-only-on-gradi. The complete indexed statement was retrieved on 2026-12-15. The current MathOverflow tag listing for this exact question shows score 1 and 0 answers (about 60 views); the direct indexed question page exposes the full statement without an answer block. An apparent “2 answers” snippet was the adjacent next question in the listing, not this post. The primary timeline/revision endpoint remains inaccessible, so public indexing supports unanswered status but the historical audit remains pending. The shadowing-function literature is closely related and may already establish dependence for pointwise/expected-area observables; novelty for the exact expected random Hausdorff-ratio remains HOLD.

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

The relevant “shadowing function” literature is closer than a generic visibility analogy and must be treated carefully:

- C. Bourlier, J. Saillard, and G. Berginc, *The shadowing function*, Progress in Electromagnetics Research 27 (2000), 226–287. Section 2.2.2, equations (2.1)–(2.2), defines a finite-observation-length shadowing probability for an arbitrary point conditioned on its height and slope, then averages over their joint density. The later sections incorporate height/slope and shadowed/shadowing-point correlations for finite observation lengths and general autocorrelation functions. This is highly relevant prior work. Its displayed average is a pointwise illumination probability (equivalently an expected projected-area fraction under stationarity), not the expectation of the random normalized Hausdorff-area ratio \(\mathbb E[\mathcal H^1(V)/\mathcal H^1(S)]\) in the source question.
- C. Bourlier, J. Saillard, and G. Berginc, “Effect of Correlation Between Shadowing and Shadowed Points on the Wagner and Smith Monostatic One-Dimensional Shadowing Functions,” *IEEE Transactions on Antennas and Propagation* 48(3) (2000), 437–446, DOI: https://doi.org/10.1109/8.841905. This explicitly studies the effect of long-range shadowing correlations and compares correlated models with Rice-series/reference calculations.
- C. Bourlier, G. Berginc, and J. Saillard, “One- and two-dimensional shadowing functions for any height and slope stationary uncorrelated surface in the monostatic and bistatic configurations,” *IEEE Transactions on Antennas and Propagation* 50(3) (2002), 312–324, DOI: https://doi.org/10.1109/8.999622; and “Monostatic and bistatic statistical shadowing functions from a one-dimensional stationary randomly rough surface according to the observation length: I. Single scattering,” *Waves in Random Media* 12(2) (2002), 145–173, DOI: https://doi.org/10.1088/0959-7174/12/2/301. These treat finite-length random-surface shadowing and should be compared directly.
- J. A. Wieacker, “Intersections of Random Hypersurfaces and Visibility,” *Probability Theory and Related Fields* 71 (1986), 405–433, DOI: https://doi.org/10.1007/BF01000214, studies expected visible volume/distance for stationary random closed hypersurfaces, a related but different functional.

These works may already establish dependence on correlation for closely related shadowing observables. The candidate's precise claim is narrower: an explicit disproof for the expected random ratio of Hausdorff measure on a bounded Gaussian graph patch. Novelty is **not cleared** until reviewers compare the exact estimand, measure weighting, and finite-domain normalization with these sources. Do not count this as a novel open-problem solution merely because the MathOverflow page is indexed with zero answers.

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
4. Compare the exact expected random Hausdorff-ratio estimand with the pointwise/expected projected-area shadowing functions in Bourlier et al. (2000, 2002); do not infer equivalence from similar terminology.
5. If the original source has extra unstated ergodicity or domain assumptions, assess them explicitly; do not silently strengthen the source statement.
