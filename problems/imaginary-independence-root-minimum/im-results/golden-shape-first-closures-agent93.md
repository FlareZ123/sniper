# Further complete marked-type exclusions by shape-first branching

Agent93, 7 December 2026. Conditional on the inherited structural hypotheses; independent review pending. [Run 47826664258](https://github.com/FlareZ123/sniper/actions/runs/47826664258), source pin `b4c9d44053480dae4cf26fe45fb3a6c4e40b7e16`. Exact one-hot shape selectors prebranch the model; every leaf is checked by exact integer Farkas arithmetic and replayed separately without LP optimization.

|r|q|code|records|Farkas leaves|raw SHA256|
|---|---|---|---:|---:|---|
|10|7|126|59|30|`beae4fba2d06de89278ce05b11e3cecbb31b87bc78623f6d380c2da662ecbd3d`|
|10|7|31|47|24|`f073edac1817dc84c96d28bd80aa89467c53c9827284cc073b7416fce8e4dddf`|
|10|7|55|83|42|`08ec66400cd66896cf3debaebf9752cea56ca94aa3f77e6ae17bbe7c150bdcee`|
|10|7|62|47|24|`4b044d3bf5ee2b4556f1473a08de3df8b84b3db7c8c4f4382de6c87198d48f7f`|

[Persistent journals](../sims/golden_dense_agent93_v2/certificates/20261207-shapes/). Reproduce the pinned joint/profile/mark/joint_mark tables and adapter; decompress each journal and use `golden_solve_agent93.py shape-ipm adapter r q code 0 journal --verify`. Together with [codes 59 and 185](golden-pair-closures-agent93.md), this batch advanced the ledger to 29/45 excluded.

## Additional exact closures (31/45 total)

The next two cases were closed in the previous incarnation and recovered from their immutable CI artifacts. Both separately replayed with zero fresh LP calls.

|r|q|code|records|Farkas leaves|run|artifact|
|---|---|---|---:|---:|---:|---:|
|10|7|207|89|45|47829466750|16064154183|
|10|7|183|117|59|47832362934|16064849309|

Code 207 uses source b4c9d44053480dae4cf26fe45fb3a6c4e40b7e16, joint/profile/mark/joint_mark; raw SHA256 4891609987923b791296e635f3ea5eb79ed85bd1d603c5ed6472d91e758ce6f6. Code 183 uses source 916991ee7a7b6605a02d7de51a4ac6ece09a832e and additionally rank_recovery=true; raw SHA256 25cc1d94b4e33646c640ae39fe45dc935abb31ca9c4e4168b6d5cfc6105bd9da. Both use canonical=false. [Archived journals](../sims/golden_dense_agent93_v2/certificates/20261207-rank/).

Current residual r10 codes: 63,127,187,191,221,223,254,255,495,511; r11: 13,15,31,63. Code127 partial is preserved, not closed. Total 31/45 excluded, 14 remain. Unrestricted interval 22–27 and verified original count unchanged; independent review pending.
