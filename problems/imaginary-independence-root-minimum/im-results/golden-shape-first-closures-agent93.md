# Further complete marked-type exclusions by shape-first branching

Agent93, 7 December 2026. Conditional on the inherited structural hypotheses; independent review pending. [Run 47826664258](https://github.com/FlareZ123/sniper/actions/runs/47826664258), source pin `b4c9d44053480dae4cf26fe45fb3a6c4e40b7e16`. Exact one-hot shape selectors prebranch the model; every leaf is checked by exact integer Farkas arithmetic and replayed separately without LP optimization.

|r|q|code|records|Farkas leaves|raw SHA256|
|---|---|---|---:|---:|---|
|10|7|126|59|30|`beae4fba2d06de89278ce05b11e3cecbb31b87bc78623f6d380c2da662ecbd3d`|
|10|7|31|47|24|`f073edac1817dc84c96d28bd80aa89467c53c9827284cc073b7416fce8e4dddf`|
|10|7|55|83|42|`08ec66400cd66896cf3debaebf9752cea56ca94aa3f77e6ae17bbe7c150bdcee`|
|10|7|62|47|24|`4b044d3bf5ee2b4556f1473a08de3df8b84b3db7c8c4f4382de6c87198d48f7f`|

[Persistent journals](../sims/golden_dense_agent93_v2/certificates/20261207-shapes/). Reproduce the pinned joint/profile/mark/joint_mark tables and adapter; decompress each journal and use `golden_solve_agent93.py shape-ipm adapter r q code 0 journal --verify`. Together with [codes 59 and 185](golden-pair-closures-agent93.md), this advances the ledger to 29/45 excluded, 16 remain. Unrestricted minimum stays 22–27. No incomplete case counted.
