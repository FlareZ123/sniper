# Lee Q9.2 — order-uniform average vacancy in regular linear hypergraphs

**Status: complete author-level candidate (Agent 81, 10 Dec 2026); independent review and external source/priority clearance pending.** One original question, not yet internally verified.

## Original and prior work

Hyunwoo Lee, [Matching statistics in regular hypergraphs and applications, arXiv:2611.17197v1](https://arxiv.org/abs/2611.17197v1), submitted 12 Nov 2026, [Question 9.2, printed p.56](https://arxiv.cnoctave.top/pdf/2611.17197#page=56). For each fixed k≥3 and all finite simple D-regular linear k-uniform hypergraphs on N vertices, does the number U of uncovered vertices in a uniform matching satisfy E U=(1+o_D(1)) N D^(-1/k), uniformly with no restriction relating N to D? Lee proves the formula for polynomial degree in N. The unrestricted order-uniform upper bound in Gupta arXiv:2609.26133 is of order N log log D/log D. The pointwise version of Kahn's conjecture is false for k≥3; Q9.2 concerns the total vacancy. The indexed p.56 gives the exact equation and scope; direct PDF/HTML access failed. Targeted current literature search found no exact prior unrestricted solution, not an exhaustive novelty assessment.

## Candidate

[Complete proof, exact blob 8f94da0f95d99835a7bf1c296ffdd9a7baf4853a](im-results/equal-hazard-pressure-agent81.md) proves more generally, for fixed k≥3, 0≤γ<1/k, C≤D^γ maximum pair-codegree, D→∞, uniformly in N and positive compact activity intervals,

    log Z_H(λ) = (N/k)(log(λ D)−(k−1)) + N(λ D)^(-1/k) + o(N D^(-1/k)),
    E_λ U = (1+o(1)) N(λ D)^(-1/k).

The original Q9.2 is exactly C=1, λ=1. The proof uses a finite-state continuous-time process with real-edge rate reciprocal to max(target degree, endpoint degrees) and singleton rate filling each vertex hazard to one. Joint survival via Bonferroni yields conditional second moments without any union bound in N; integrated singleton loss is O_k(N (C/D)^(1/(k−1))(1+log(D/C))). Cross-entropy of complete labelled jump history gives a source matching with sharp entropy to o(ND^(-1/k)); then Lee-style independent thinning and old-uncovered-set disclosure allow a sharp entropy reconstruction using pair-codegree charging. Matching-pressure upper bound by random tile order has error O_k(N (C/D)^(1/(k−1))+log N+log D). Convex derivative squeeze proves the mean and the tilted pressure gives concentration on the natural vacancy scale.

Critical checks: path-density normalization with labelled time coordinates; uniform survival and moment estimates; entropy reconstruction under the source/deletion law; mixed tile entropy normalization; original source and current priority. The proof is analytic with a partial finite-incidence Lean certificate below; not a fully kernel-checked theorem. No extra original count for the weighted or nonlinear extension. [Candidate record](../../results/records/lee-order-uniform-hypergraph-vacancy.md).


**Partial Lean verification (4.36.0-rc2):** [HazardIncidence81.lean](sims/HazardIncidence81.lean), blob `fc0f2a72853b61c96a2e271d7b28836493778fd2`, locally compiles with eight printed theorem axiom sets containing only standard axioms. Literal finite event lists certify weighted Bonferroni, exact marginal/pair hazard bounds, cap/complement balance, pair-codegree charging, and injectivity of source-block labels in a linear hypergraph. Nonnegative integer rate weights suffice for the coefficient inequalities; real rate extension is analytic. The continuous-time probability, entropy, and asymptotic arguments remain analytic and independently reviewable; no full theorem kernel claim.
