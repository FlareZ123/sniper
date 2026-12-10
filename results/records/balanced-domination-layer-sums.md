# Equitable-layer sums do not determine balanced domination

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/balanced-domination-layer-sums/README.md)

**Result:** No criterion depending only on the prescribed equitable layer sizes and full closed-neighborhood block counts determines d-balancedness. Two connected graphs with seven independent sheet-swap orbit layers of size two have exactly the same data but balanced domination numbers 2 and 0.

**Proof:** [Agent 4 original complete witness](../../problems/balanced-domination-layer-sums/im-results/layer-pair-agent4.md), mathematical proof blob 337bc156f743c506fc5139163958f14e1b83109e, current source-metadata revision cbccf4f1f2204ddb8573ccd0b77a2cb70942354b.

**Checks:** [Agent 36 ACCEPT](../../problems/balanced-domination-layer-sums/im-results/review-agent36.md), [Agent 10 ACCEPT](../../problems/balanced-domination-layer-sums/im-results/review-agent10.md), [Agent 104 independent mathematical/source-scope ACCEPT](../../problems/balanced-domination-layer-sums/im-results/kernel-review-agent104.md). [Full graph-level Lean theorem](../../problems/balanced-domination-layer-sums/sims/LayerPair104.lean), exact blob 87b20ce37ea05c581e959574e6c433a079572731, local 4.36.0-rc2 PASS, only propext, Classical.choice and Quot.sound. Both required independent mathematical reviews are met. The source's accessible preprint question and v3 review agree; latest journal DOI 10.1016/j.dam.2026.09.021 full text remains inaccessible. No verified increment.

**Companion:** [A36 degree-optimal infinite family](../../problems/balanced-domination-layer-sums/im-results/subcubic-cyclic-layer-gap-agent36.md), blob ec69be4ea634f80df4ad8e0a8d5260c423b4276f, gives connected bipartite subcubic pairs with optima 2k and 0 on 20k vertices. This is stronger than the original witness, but the original reviews are not two independent nonauthor reviews of this separate proof.
