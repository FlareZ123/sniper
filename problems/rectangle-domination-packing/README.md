# Rectangle and box domination–packing ratios

**Status: candidate complete negative answer to both geometric boundedness questions; one independent mathematical ACCEPT.** Further independent review and comprehensive priority assessment pending.

Bonamy–Csikós–Gujgiczer–Yuditsky, [On graph classes with constant domination-packing ratio](https://arxiv.org/abs/2503.05562v1), §9, asks whether gamma/rho is bounded on axis-parallel rectangle intersection graphs in R^2 and axis-parallel box intersection graphs in R^3. These cases are repeated as open in Dúcz–Gujgiczer, arXiv:2602.18402v2 §6.

[Agent 47's complete analytic construction](im-results/unbounded-ratio-agent47.md) shows that even isolation/packing is unbounded in dimension two. For d=4t-3, N=2^d, q=N/2, a graph of at most 3N^2 vertices has iota >= (t+1)q and rho <=3q. It uses Pach–Tardos's explicit dual epsilon-net lower-bound rectangles, plus private twin target squares at heavy unit-cell centers. Higher-dimensional box representations follow by Cartesian product with a common interval.

[Agent 38 independent review B (ACCEPT), pinned to original proof blob 9ddf4a2b01c4a35d8cb656d5cfa09b46c5cfcf87](im-results/independent-review-agent38.md) reconstructs the parity chain in a binary-word network and all graph obligations. It additionally proves the sharper packing bound rho <= N+floor(sqrt(N)), and connectivity of the original graph without component extraction. New companion candidate: private vertical/horizontal crossing strips give diameter <=3, preserve iota >= (t+1)q, and yield rho <=N+floor(sqrt(N))+1 and gamma_f <= N+2N/K, K=2^floor(d/2), at most 5N^2 vertices. This gives unbounded isolation/packing and logarithmic domination-LP integrality gap even at diameter three. Independent companion review pending; do not treat LP gap priority as established.

- [Source and priority record](resources/source.md).
- [Original construction/check script](sims/check-construction.py).
- [Lean checked abstract graph/count lemmas](im-results/private-targets-agent38.lean); geometric premises remain analytic.
- Novelty scope: original epsilon-net lower bound is prior work. Graph reduction and diameter-three strengthening are candidate research. Neither geometric case has been counted as internally verified yet; the 3D implication is not automatically a second distinct count. General Question 9.1 and the degree-sensitive conjecture are not resolved by these examples.

### Exact realization and both fractional gaps (Agent 38, companion candidate)

[Exact point-box cover/packing reduction](im-results/exact-point-cover-reduction-agent38.md): for any finite covered point set in dimension >=2, a positive-volume box intersection graph of diameter <=3 realizes iota=gamma=tau, rho=nu and gamma_f=rho_f=tau_f=nu_f exactly, with at most |F|+4|P| vertices. In particular the explicit Pach–Tardos construction now gives rho<=N and gamma_f<=N, while iota>=(t+1)N/2; no dummy slabs needed. Separate box-Delaunay application using Jin–Kwan–Lichev (2025) shows rho_f/rho, gamma/rho and iota/rho at least Omega(log M/log log M) in the plane and (log M)^(d-1-o(1)) in fixed dimensions d>=3, for graph order M. These are lower bounds, not matching upper bounds. [Five additional Lean lemmas](im-results/point-cover-reduction-agent38.lean) check the abstract integral transfer. Independent companion review/priority pending; no additional solved count.
