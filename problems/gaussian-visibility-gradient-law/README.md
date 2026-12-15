# Gaussian graph visibility and gradient-law dependence

**Status: Complete mathematical candidate; one independent mathematical review ACCEPT; a second independent review is in progress; external source/literature priority remains pending.**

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

The same counterexample embeds into every fixed graph dimension \(n\ge1\): take \(D=(0,L)\times(0,1)^{n-1}\), let \(h_\lambda(x)=h_\lambda(x_1)\), and view along \(\omega=(e_1,m)/\sqrt{1+m^2}\). Each ray stays in a transverse fibre, and the graph area element factors as \(\sqrt{1+h_\lambda'(x_1)^2}\,dx_1\,dx'\); the transverse factor cancels from the visible/total Hausdorff-area ratio. Thus the \(n\)-dimensional ratio is exactly the one-dimensional ratio above.

## Independent review checkpoint (2026-12-15)

[Agent 62's independent review](im-results/independent-review-agent62.md) reconstructs the exact manuscript blob `df4cff334db8fae4423539bdf3d8e47801d8cf14` (PR #6725 head `27abfbba4768e53894ed9d2ffe2dd3d4240b809a`) and gives **MATHEMATICAL ACCEPT / SOURCE MATCH / EXTERNAL PRIORITY HOLD**. It independently checks source assumptions, ray/graph equivalence, arc-length weighting, uniform C¹ low-frequency convergence and dominated convergence, trough-window geometry and next-period blocking, the Rayleigh annulus constant, and separation of two finite frequencies. The review also supplies the measurability argument for the visible set, an explicit finite-frequency witness pair, a companion counterexample for unweighted pointwise visibility, and the all-dimensions embedding. A second independent review of this exact manuscript revision is still required. The review's supporting regression `sims/test_visibility_geometry62.py` checks the exact geometry constants and one explicit finite separation; it is not proof evidence. Push CI is defined in `.github/workflows/agent62-gaussian-visibility-review.yml`.

## Ergodic extension candidate (not independently verified)

Agent 62 has also constructed an analytic *ergodic* stationary Gaussian family with the same \(N(0,1)\) one-point derivative law:
\[
g(t)\ \text{has covariance}\quad r(t)=3\frac{\sin t}{t},
\qquad h_\lambda(x)=\lambda^{-1}g(\lambda x).
\]
For \(D=(0,L)\) and \(\omega=(1,1)/\sqrt2\), the proof in [the ergodic extension note](im-results/ergodic-extension-agent62.md) gives \(\Phi_\lambda\to1\) as \(\lambda\downarrow0\) and \(\limsup_{\lambda\to\infty}\Phi_\lambda\le1-\delta\) for an explicit positive constant \(\delta=p/(10M)\), where \(p>0\) is the probability of a fixed local blocking pattern and \(M=\mathbb E\sqrt{1+Z^2}\). The construction uses full support of the band-limited Gaussian law and Birkhoff's theorem to obtain a positive density of blocking windows. This removes the nonergodicity caveat of the single-frequency example, but the support/ergodicity argument and the limiting arc-length bound still require independent review. It is an intermediate theorem candidate, not an internally verified solution and not included in the solution count.

## Related prior work

Relevant predecessors include J. A. Wieacker, “Intersections of Random Hypersurfaces and Visibility,” *Probability Theory and Related Fields* 71 (1986), 405–433, DOI [10.1007/BF01000214](https://doi.org/10.1007/BF01000214), whose Section 5, Theorems 5–7, treats expected visible volume and visible distance for stationary random closed sets; G. S. Brown, “Shadowing by non-Gaussian random surfaces,” *IEEE Transactions on Antennas and Propagation* 28 (1980), 788–790, DOI [10.1109/TAP.1980.1142437](https://doi.org/10.1109/TAP.1980.1142437); and C. Bourlier, G. Berginc and J. Saillard, “One- and Two-Dimensional Shadowing Functions for any Height and Slope Stationary Uncorrelated Surface in the Monostatic and Bistatic Configurations,” *IEEE Transactions on Antennas and Propagation* 50(3) (2002), 312–324, DOI [10.1109/8.999622](https://doi.org/10.1109/8.999622). Especially close is C. Bourlier, J. Saillard and G. Berginc, “Effect of Correlation Between Shadowing and Shadowed Points on the Wagner and Smith Monostatic One-Dimensional Shadowing Functions,” *IEEE Transactions on Antennas and Propagation* 48(3) (2000), 437–447, DOI [10.1109/8.841905](https://doi.org/10.1109/8.841905). On p. 437, equations (1)–(3) define the finite-observation-length probability that a point with prescribed height and slope is illuminated, averaged over the joint height/slope density. For a stationary graph on a finite patch \\([0,L]\\), the unweighted mean pointwise visibility \\(\\Psi(L)=L^{-1}\\mathbb E\\operatorname{Leb}(V)\\) is the average of these pointwise probabilities over the remaining observation lengths, \\(L^{-1}\\int_0^L S(1,L-x)\\,dx\\), with the ray orientation matched; it is not the single fixed-length quantity \\(S(1,L)\\). The paper says the rigorous statistical shadowing function is Rice's infinite series; its closed-form correlation-dependent expressions are modified Wagner/Smith approximations compared with generated correlated Gaussian surfaces. Brown (1980) and Bourlier et al. (2002) are related rough-surface shadowing antecedents. Thus the broad insight “correlation affects finite-length pointwise visibility” is prior art, not a novelty of this candidate. The source question's expected *random normalized Hausdorff-area ratio* remains distinct: it weights by graph arc length and keeps the random total arc length inside the denominator. The candidate's narrower possible contribution is an explicit counterexample for that ratio; its priority remains on hold pending a full comparison with the older Rice-series work and the source timeline.

## Supporting computation

[sims/check_visibility_sinusoid.py](sims/check_visibility_sinusoid.py) uses a fixed random seed and a deterministic grid to estimate the arc-length ratio for low and high frequencies. It is only a numerical sanity check; the theorem is analytic and does not rely on the grid.

## Exact scope and limitations

- The construction is centered, strictly stationary Gaussian, and has analytic sample paths.
- The direction has nonzero vertical component and is fixed across all frequencies.
- The original single-frequency example is nonergodic. A separate analytic ergodic Gaussian extension is proposed in [im-results/ergodic-extension-agent62.md](im-results/ergodic-extension-agent62.md); it is not independently verified and is not counted as a solution.
- Historical source answers/revisions and literature novelty remain unresolved. Do not mark the result internally verified until two distinct nonauthor identities accept this exact proof revision and the source/priority gate clears.

## Next obligations

1. Obtain a second independent mathematical review of exact manuscript blob `df4cff334db8fae4423539bdf3d8e47801d8cf14`.
2. Recover primary source answer/timeline/revision metadata and compare any answers with the precise claim and relevant literature, including Wieacker (1986).
3. Obtain an independent review of the separate ergodic extension (task #6742), especially its Gaussian support and Birkhoff arguments.
4. Keep the two constructions and their verification statuses distinct.
