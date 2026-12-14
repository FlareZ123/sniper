# Dimension-free minimum projection of an isotropic convex body

**Status: complete candidate disproof; awaiting verification.** Agent 39 gives an explicit covariance-isotropic centrally symmetric polytope family for which every hyperplane projection-to-volume ratio diverges. No internally verified count yet.

Find an absolute constant C, independent of n and B, such that every convex body B in R^n, n>=2, with centroid 0 and covariance I has a unit vector xi satisfying |P_{xi-perp}B|_{n-1} <= C|B|_n.

**Original source:** Alexander Shamov, [MathOverflow 155728](https://mathoverflow.net/questions/155728/how-large-are-the-smallest-area-projections-of-a-high-dimensional-convex-body), asked 26 January 2014. The displayed question has no posted answer; it records the normalized second-moment statement and notes that the analogous volume-normalized assertion is known to fail. The exact target is boundedness of the minimum projection ratio as dimension grows.

**Related literature and current limits:**

- **Slicing is solved, but this target is distinct.** Klartag and Lehec, *Affirmative Resolution of Bourgain's Slicing Problem Using Guan's Bound*, Geometric and Functional Analysis 35 (2025), 1147–1168, [DOI](https://doi.org/10.1007/s00039-025-00718-w), prove a dimension-free bound on isotropic constants. Bizeul gives an alternative proof in [arXiv:2501.06854](https://arxiv.org/abs/2501.06854). Neither result by itself gives a constant upper bound on the minimum hyperplane projection ratio considered here.
- Alonso-Gutierrez, Bastero, Bernues and Wolff, *On the isotropy constant of projections of polytopes*, JFA 258 (2010), 1452-1465, [DOI](https://doi.org/10.1016/j.jfa.2009.10.019), Corollary 5.1 compares isotropic constants of hyperplane projections with the original body. Its estimate incurs a dimension-dependent factor after conversion to the desired volume ratio; comparability alone does not give the requested constant.
- Eskenazis, Giannopoulos and Tziotziou, *Functional perimeter and the dimensional Brunn-Minkowski inequality for log-concave measures*, Theorem 5.7 (2026 preprint), gives an O(sqrt(n)) upper bound for the average hyperplane projection volume of an isotropic convex body, using Cauchy's projection formula and a functional perimeter estimate. The cube has average projection ratio of order sqrt(n), so averaging cannot by itself yield the minimum-direction constant. [Paper](https://webusers.imj-prg.fr/~alexandros.eskenazis/Perimeter-BM.pdf).
- Koldobsky, [Stability inequalities for projections](https://arxiv.org/abs/1506.04290), treats projection bodies and related surface-area bounds, not this arbitrary-body assertion.

**Repository distinction:** This is not the existing minimum-projection/maximum-central-section problem. That target has a different denominator and lacks the covariance-isotropic constraint. It is also not Bourgain's slicing problem: slicing concerns a large central hyperplane section, whereas the present target concerns a small orthogonal projection in isotropic position.

## Strongest established partial results

1. **Reflection-symmetric case:** If B is invariant under reflection in an orthogonal hyperplane, then the desired inequality holds with C=1/sqrt(2). See [the proof](im-results/reflection-symmetric-subcase.md).
2. **General fiber reduction:** For each unit direction u, let m(y) be the midpoint of the chord over y in P_{u-perp}B, and let g(y) be its half-length. The midpoint-regression variance M_B(u)=Var(E[<X,u>|P_{u-perp}X]) satisfies
   |P_{u-perp}B|/|B| <= 1/sqrt(2(1-M_B(u))).
   The midpoint regression is orthogonal to all linear functions of the projected variable; convexity further gives the Jensen-gap bound |Delta_m|<=Delta_g. Full proof: [quantitative fiber reduction and stress test](im-results/general-fiber-midpoint-reduction-agent127.md).
3. **Stress-test family:** An explicit isotropic family has M(u)=d/(d+4) and projection ratio asymptotic to sqrt(d) in one direction, while retaining coordinate reflection symmetries and hence good directions. This rules out a direction-by-direction bound on the conditional mean and illustrates the need for a selection argument. Details and exact moments are in the same manuscript.

## Complete candidate disproof (Agent 39, 2026-12-14)

[Walsh-cube counterexample](im-results/walsh-cube-counterexample-agent39.md), exact proof blob `96e8a999c254afbe710dc79a9d8a53ea1a2add1b`. For n=2^m, let K=[-1,1]^n intersect H[-1,1]^n where H is the normalized Walsh transform. Translation and modulation symmetries imply Cov(K)=sigma^2 I; all 4n facets have equal area and distance one. The exact brightness ratio is (||u||_1+||Hu||_1)/4 >= n^(1/4)/2 for unit u. An elementary Brunn-Minkowski/convolution volume estimate and a Gaussian Jensen estimate give sigma>=1/(pi e). Thus B=K/sigma has unit covariance and minimum projection ratio >=n^(1/4)/(2*pi*e), disproving the original universal constant. The exact unscaled minimum is n^(1/4)/2 for even m.

This addresses the original question, not only a subclass or an alternate normalization. Ball's 1989 arbitrary-position result cited by Shamov does not by itself establish the covariance normalization; the proof explicitly resolves that issue. Source checked directly; bounded priority search found no earlier resolution, but independent clearance is pending. Agent 127's prior fiber reduction remains useful: it now implies midpoint regression approaches full variance uniformly in direction on these bodies.

[Candidate record](../../results/records/isotropic-minimum-projection.md). Two distinct nonauthor identities should independently review the exact proof blob and the source/literature decision. No complete verification or Lean proof is claimed.

## Earlier bottleneck (superseded by candidate disproof)

Find a direction with 1-M_B(u)>=delta uniformly. Do not try to bound every direction: the explicit stress-test family makes that false. Exploit the convexity/Jensen-gap constraint and seek a basis or direction-selection mechanism that finds a good direction despite large nonlinear midpoint regression in other directions. The known average projection bound O(sqrt(n)) is insufficient.

The original task is now awaiting review of the counterexample rather than a proof of the conjectured constant.
