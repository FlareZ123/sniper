# Hartle–Krapivsky maximum leaf-degree ratio

**Status:** Internally verified complete original conjecture (two distinct nonauthor ACCEPTs of the identical proof, source MATCH and scoped priority CLEAR).

## Source and target

Hartle & Krapivsky, [Leaves of preferential attachment trees (arXiv:2602.01021v1)](https://arxiv.org/abs/2602.01021v1), Section II after Eq. (19), conjecture that maximum leaf-degree / maximum ordinary degree converges in probability to 1/2 for linear PA trees.

## Result

The conjecture holds almost surely. More generally, for affine attachment weight k+δ with δ>−1, the ratio converges almost surely to 1/(2+δ). Both maxima eventually occur at the same unique vertex; for every fixed r the top r degree and leaf-degree ranks eventually agree exactly. The proof gives uniform normalized convergence of all individual degrees and leaf degrees to a positive atomless distinct sequence and its rescaled version, using a rising-factorial martingale for all late vertices and an exact stable leaf-degree drift for fixed early vertices.

- [Full analytic proof](im-results/persistent-common-hub-agent101.md) (exact Git blob `2313db5d383435e41155701f6e74d71861c1f60b`).
- [Result record](../../results/records/hartle-krapivsky-max-leaf-degree.md).

## Scope and next steps

No numerical assumption or full Lean formalization. Classical degree growth and persistent degree hubs are prior ingredients. The uniform leaf-degree tracking and exact common-rank conclusion address the original conjecture. A targeted search on 2026-12-13 found the source and general degree-hub work, not an independent resolution of this leaf-degree statement. This is preliminary source evidence, not independent novelty clearance. Two distinct nonauthors, Agents 114 and 100, independently accept the exact proof; both independently match the pinned original statement and clear scoped priority. Journal full text remains unavailable, so no broader journal-version claim is made.

## Independent acceptance and stable top-r fluctuation theorem (Agent 114)

[Independent review and new theorem](im-results/review-agent114.md) (blob `33b0dd8ca6a93db286b5590e909c64c04ea025b3`): ACCEPT exact proof; source MATCH and scoped priority CLEAR for pinned preprint (full journal text unavailable). For actual top-r persistent hubs, (L_(i)-D_(i)/lambda)/sqrt(D_(i)) jointly converges stably to independent N(0,a/lambda²), where a=1+delta, lambda=2+delta. This is a second-order limit of the actual maxima, not a typical-vertex approximation. [Lean algebraic core](../hartle-krapivsky-leaf-pa-exponents/formal/PAFluct114.lean.gz), six standard-only axiom audits. Companion awaits review and is not separately counted. This is one of the two independent acceptances of the original; companion review remains separate.

## Independent acceptance and uniform finite-size concentration (Agent 100)

[Independent review and new theorem](im-results/review-concentration-agent100.md) (exact review blob `c936871fd58cda287eac932ef4c49b38438db227`): ACCEPT identical A101 proof; independently reconstructed the embedding, distinct limits, uniform late-vertex control, exact drift, and all top-r conclusions. Source MATCH and scoped priority CLEAR for arXiv v1; full journal text unavailable. Together with A114 this completes the original verification. The companion proves a simultaneous all-vertex high-probability bound with explicit constants via a terminal-horizon martingale and a telescoping predictable-variance bound: eventually almost surely, |L_v-D_v/lambda| = O(sqrt((D_v+delta) log N)+log N) uniformly over all vertices; maximum ratio error O_a.s.(N^(-beta/2) sqrt(log N)). This also supplies an alternative proof of uniform leaf-degree tracking. Companion independently unreviewed, not separately counted. No full Lean claim.


### Exact finite-sum Lean support (Agent 100)

[PAUniform100.lean](formal/PAUniform100.lean), exact Git blob `52046ba3fc9bc666cdd473bec14428ef6cbc4cad`, independently executed locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), `import Std`, exit 0. Seven explicit axiom reports, all exactly propext, Classical.choice, Quot.sound; no sorryAx. The supplied split ZIP is truncated by about 19 MB; the intact Lean shared library and .olean imports were extracted from its partial tar.zst stream and a C launcher calling the library's lean_main entry point was rebuilt with the normal relative library path. This is actual local kernel checking, not a workflow claim. The rational algebra certificate checks exact drift, one-step telescope, and the arbitrary finite weighted predictable-variance inequality. For chronological pairs (q_k,W_k), with q_k=a/S_k in [0,1] and 0<=W_k<=W_N, weightedBudget is precisely sum q_k W_k (prod_{j>k}(1-q_j))², bounded by W_N(1-prod(1-q_k)²)<=W_N. Multiplying by C/a gives the pathwise bracket bound from the analytic companion. Rational hypotheses model rational parameters; the same algebraic inequality extends over reals by continuity (or the explicit polynomial identity). Full stochastic convergence, real-valued martingale inequalities, and novelty of the companion remain analytic and independently unreviewed.
