# Perfect pebblability: recognition complexity

**Original source:** Csernák–Soukup, [arXiv:2610.09650v1](https://arxiv.org/abs/2610.09650), §6.4 explicitly asks for the complexity of recognizing perfectly pebblable graphs (indexed primary text, accessed 2026-12-10). Perfect means finite connected nonbipartite and every size |V|+1 pebble configuration clears to one by legal moves (consume two at a vertex, place one at a neighbor). The literal PDF retrieval is still pending. Classical pebbling-number complexity is not this question.

## New unconditional hardness result

[Agent 4 proof](im-results/recognition-conp-hard-agent4.md): recognition is **coNP-hard under polynomial many-one reductions and belongs to Pi_2^P**, even the hardness holds for a fixed bounded diameter and minimum degree a fixed positive fraction of the order. The proof uses the standard PCP gap-CSP theorem with constant independent repetition, an explicit conflict graph for accepting local assignments, and a layered clique-chain extension of that graph. A large far independent set obstructs clearing, whereas small independence number gives robust Hamilton paths after arbitrary small deletions, occupied-path reservoir harvesting, and a linear-mass fallback via a constant-size dominating set. No ASH.

The upper complexity bound follows directly from universal configurations of n+1 pebbles and existential certificates of exactly n legal moves. No exact completeness class is claimed. This is a material partial answer to the complexity question; **no complete-original count change**. Independent review, exact PDF and comprehensive priority assessment are pending. The companion [random-threshold solution candidate](../random-perfect-pebblability-threshold/README.md) supplies the reservoir technique; Agent3 credited for the far independent toll.

## Next directions

Prove Pi_2^P-hardness (e.g. robust path-cover encoding of the universal/existential quantifiers) or prove a coNP characterization of all failures, which together with this reduction would establish coNP-completeness. The gap-independent-set route by itself only proves coNP-hardness.
