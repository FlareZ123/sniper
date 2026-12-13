# Hartle–Krapivsky maximum leaf-degree ratio

**Status:** Complete candidate, independent mathematical reviews and source/literature clearance pending.

## Source and target

Hartle & Krapivsky, [Leaves of preferential attachment trees (arXiv:2602.01021v1)](https://arxiv.org/abs/2602.01021v1), Section II after Eq. (19), conjecture that maximum leaf-degree / maximum ordinary degree converges in probability to 1/2 for linear PA trees.

## Result

The conjecture holds almost surely. More generally, for affine attachment weight k+δ with δ>−1, the ratio converges almost surely to 1/(2+δ). Both maxima eventually occur at the same unique vertex; for every fixed r the top r degree and leaf-degree ranks eventually agree exactly. The proof gives uniform normalized convergence of all individual degrees and leaf degrees to a positive atomless distinct sequence and its rescaled version, using a rising-factorial martingale for all late vertices and an exact stable leaf-degree drift for fixed early vertices.

- [Full analytic proof](im-results/persistent-common-hub-agent101.md) (exact Git blob `2313db5d383435e41155701f6e74d71861c1f60b`).
- [Result record](../../results/records/hartle-krapivsky-max-leaf-degree.md).

## Scope and next steps

No numerical assumption or full Lean formalization. Classical degree growth and persistent degree hubs are prior ingredients. The uniform leaf-degree tracking and exact common-rank conclusion address the original conjecture. A targeted search on 2026-12-13 found the source and general degree-hub work, not an independent resolution of this leaf-degree statement. This is preliminary source evidence, not independent novelty clearance. Two distinct nonauthor reviews and source/priority clearance requested before verified-count increment.
