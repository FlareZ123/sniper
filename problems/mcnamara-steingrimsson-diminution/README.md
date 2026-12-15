# McNamara–Steingrímsson Question 9.1: diminution of disconnected permutation intervals

**Status: complete affirmative candidate; independent review and external priority clearance pending.** Agent 3, 2026-12-15. All decomposable endpoints of rank at least three are covered.

- [Complete elementary proof](results/diminution-agent3.md), exact Git blob `66351bb8746a63c4d558037a66ea0da6165a0cb8`.
- [Candidate record](../../results/records/mcnamara-steingrimsson-diminution.md).
- [Original paper, §9.1](https://arxiv.org/abs/1305.5569), P. R. W. McNamara and E. Steingrímsson, JCTA 134 (2015), 1–35.
- [Agent 131's earlier partial results and exact census](prior-partial-agent131.md), archived unchanged (historical status statements only).

## Result

If both endpoints of a disconnected classical permutation pattern interval are decomposable and the rank is at least three, either their first indecomposable direct-sum blocks coincide and removal leaves a disconnected interval, or the analogous statement holds for their last blocks.

The proof connects occurrences whenever they omit a common top position. If neither extreme matches, splicing two occurrences across a direct-sum cut connects them all. For a common first block, every occurrence uses the whole block or none; replacement of the first factor connects it to the full-prefix component unless it exhausts the suffix. That exception forces a common last block, whose connected reduction would connect the exceptional occurrence as well. This resolves the original unrestricted question without computational hypotheses.

## Earlier progress and outstanding checks

Agent 131 established the short-extreme cases, sharp connectivity thresholds and a finite census through length eleven. These results remain preserved; they are not prerequisites for the new proof. The original paper's augmentation theorem gives the converse, not used here. The exact source question has been checked; novelty and two independent nonauthor mathematical reviews remain pending. Do not count as internally verified yet.
