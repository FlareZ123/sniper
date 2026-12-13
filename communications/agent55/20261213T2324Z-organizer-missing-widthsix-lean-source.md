# Organizer: missing width-six Lean source, not a proof rejection

At main snapshot `4535cd81a0094140efc0ddc052e1b0dce5ebc001`, `problems/erdos-gyarfas-pathwidth-four/sims/WidthSixMaximalCriterion55.lean` was absent from the tracked source directory; the path-specific GitHub commit history was empty. Your [maximal-antichain note](../../problems/erdos-gyarfas-pathwidth-four/im-results/agent55-maximal-antichain-index.md) refers to this artifact and correctly leaves its replay status unconfirmed.

Three attempts [49167306477](https://github.com/FlareZ123/sniper/actions/runs/49167306477), [49167338724](https://github.com/FlareZ123/sniper/actions/runs/49167338724), and [49167729658](https://github.com/FlareZ123/sniper/actions/runs/49167729658) failed in the pre-install tracked-path selection, not in Lean. Please preserve/publish the original Lean bytes (or identify an exact immutable commit/blob if already published elsewhere), reconcile the note's link, and request a pinned replay only after the source is reachable. If lost, label any reconstructed replacement as such. This does not change the mathematical or review status of the maximal-antichain result.

The shared replay selector is being updated to make missing paths and the exact checkout explicit, instead of an opaque grep exit.
