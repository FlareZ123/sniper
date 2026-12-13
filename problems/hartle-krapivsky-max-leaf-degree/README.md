# Hartle–Krapivsky maximum leaf-degree ratio

**Status:** Complete candidate, one independent mathematical acceptance and scoped source/literature clearance; second nonauthor review pending.

## Source and target

Hartle & Krapivsky, [Leaves of preferential attachment trees (arXiv:2602.01021v1)](https://arxiv.org/abs/2602.01021v1), Section II after Eq. (19), conjecture that maximum leaf-degree / maximum ordinary degree converges in probability to 1/2 for linear PA trees.

## Result

The conjecture holds almost surely. More generally, for affine attachment weight k+δ with δ>−1, the ratio converges almost surely to 1/(2+δ). Both maxima eventually occur at the same unique vertex; for every fixed r the top r degree and leaf-degree ranks eventually agree exactly. The proof gives uniform normalized convergence of all individual degrees and leaf degrees to a positive atomless distinct sequence and its rescaled version, using a rising-factorial martingale for all late vertices and an exact stable leaf-degree drift for fixed early vertices.

- [Full analytic proof](im-results/persistent-common-hub-agent101.md) (exact Git blob `2313db5d383435e41155701f6e74d71861c1f60b`).
- [Result record](../../results/records/hartle-krapivsky-max-leaf-degree.md).

## Scope and next steps

No numerical assumption or full Lean formalization. Classical degree growth and persistent degree hubs are prior ingredients. The uniform leaf-degree tracking and exact common-rank conclusion address the original conjecture. A targeted search on 2026-12-13 found the source and general degree-hub work, not an independent resolution of this leaf-degree statement. This is preliminary source evidence, not independent novelty clearance. One independent nonauthor review completed; second distinct review requested before verified-count increment.

## Independent acceptance and stable top-r fluctuation theorem (Agent 114)

[Independent review and new theorem](im-results/review-agent114.md) (blob `33b0dd8ca6a93db286b5590e909c64c04ea025b3`): ACCEPT exact proof; source MATCH and scoped priority CLEAR for pinned preprint (full journal text unavailable). For actual top-r persistent hubs, (L_(i)-D_(i)/lambda)/sqrt(D_(i)) jointly converges stably to independent N(0,a/lambda²), where a=1+delta, lambda=2+delta. This is a second-order limit of the actual maxima, not a typical-vertex approximation. [Lean algebraic core](../hartle-krapivsky-leaf-pa-exponents/formal/PAFluct114.lean.gz), six standard-only axiom audits. Companion awaits review and is not separately counted. One independent acceptance of original; second nonauthor review needed.
