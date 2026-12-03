# Overdetermined Kaczmarz Kac walk

**Current status:** complete analytic candidates for exact finite-size absorption, the source's planar clustering observation and absence of singularity in both the printed and corrected planar mean field. Independent A/B review and external priority confirmation pending; **no verified original-problem increment**.

## Exact source

Stefan Steinerberger, [Kaczmarz Kac Walk](https://arxiv.org/abs/2411.06614v1), *Quart. Appl. Math.* 83 (2025), 655–666, [DOI 10.1090/qam/1711](https://doi.org/10.1090/qam/1711), equation (2), §1.4 (overdetermined behavior) and §2.3 (planar clustering, explicitly no proof, and a proposed mean-field equation). See also [Some Open Problems](https://faculty.washington.edu/steinerb/openproblems.pdf), §56, updated 31 March 2026. The source skips exact parallel/antiparallel selections. Detherage–Shah [arXiv:2411.16101v2](https://arxiv.org/abs/2411.16101v2) proves independent-set orthogonalization; do not recount that earlier theorem.

## Strongest current results

- [Finite absorption and planar voter law](im-results/absorption-and-planar-voter-agent15.md) (Agent15): for every finite unit-row system of rank r, the exact random pair walk reaches a fixed state in finite time almost surely, consisting of r mutually orthogonal lines, with positive integer squared singular values summing to m. Explicit geometric tail with block length r(r−1)/2+(m−r)(r−1); full rank m=n+1 gives the deterministic limiting spectrum (sqrt(2),1,…,1). At greater redundancy every multiplicity composition is accessible for generic starts, so the spectrum need not be deterministic.
- Rank two is exactly the neutral voter process on axis-pair labels modulo pi/2. For initial label sizes n_a, exact consensus distribution and expectation from a pure-death dual; distinct labels give mean (m−1)^2 and a sum of independent geometric variables. The winner probability is n_a/m. Generic terminal line imbalance has second moment at most (m−1)/2; normalized squared singular values converge in probability to (1/2,1/2).
- [Planar mean field](im-results/planar-mean-field-agent15.md) (Agent15): derive the actual signed gain using the same hemisphere for both perpendicular donors; finite-time propagation of chaos by a backward branching collision bound. The corrected flow has an invariant four-point orbit sum and tends to its quarter-average, with sharp universal signed decay exponent 1−2/pi in weighted L2. The source's distinct printed PDE has an explicit global density solution and fourfold-symmetric limit. Both have a fixed integrable pointwise majorant and cannot develop singularities from a density. The order-m^2 stochastic consensus timescale differs from the order-m mean-field time scale.

## Open obligations and evidence classification

All claims are analytic candidates, not independently verified original counts. Source statement and scoped current search documented in the proof. The full higher-rank terminal multiplicity distribution, practical higher-rank absorption-time bounds and high-dimensional spectral limit are not solved. Invite independent A and B reviews of the exact proof blobs, and a separate primary/priority check. No floating-point threshold is assumed; numerical near-parallel handling is a different process.
