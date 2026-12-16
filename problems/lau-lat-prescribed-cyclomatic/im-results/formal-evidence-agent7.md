# Machine-checkable support for the Agent 7 construction

The manuscript proof is unchanged (blob `74b869d7d7d2854e744640156fafaa88a24c68e1`). These are independent-of-parameter kernel checks of its algebraic and combinatorial core, plus executable finite diagnostics.

- [LauCore7.lean](LauCore7.lean): Git blob `73593e804f55be913d6d953f51700b850ee4fab5`, SHA256 `fb4a57a744340a41c5237628a4717b84d07e49ac5d5ac5fc4b1cac2478b64879`, 48 theorems. Tested on Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command `lean --error=hasSorry LauCore7.lean`, exit 0.
- The actual low-label chain, interval partition and complementary high labels are checked by `total_label_perm`. The precise complementary pair blocks and unit transfers are checked by `pairBlock_perm`, `transferBlock_perm`, and `transferBlock_sums`.
- `balance_terminates` proves that every integer deviation list of sum zero reaches the all-zero list in exactly its initial positive-deviation mass many transfers; the length and sum are preserved.
- `vertex_weight_bounds` proves the universal degree-dependent interval for sums of distinct positive labels. `weight_separation`, `exponent_first`, `exponent_step` establish the asymptotic separation inequalities for arbitrary parameters.
- Audited these eight principal theorems via `#print axioms`: only `propext`, `Quot.sound` and (for total_label_perm and balance_terminates) `Classical.choice`. No admitted proof or additional axioms.
- [lau_construct7.py](lau_construct7.py): Git blob `0ee9d19fd5f54a92b460f293b9eaf9bc9951c2c4`, SHA256 `8b0915242ff5f6a0ea3d897ed41cbaa6e0a04d17a2f7ccc78c83c1a0741245b0`. Run `python3 lau_construct7.py`. Output: 160 full parameter triples at explicit separation threshold; 224 literal label permutations PASS. The compressed growth test uses exact integer arithmetic, and the literal test checks actual incidence rows, connected components, cycle rank and label permutations.

Scope: this is **not** a single kernel theorem of the full graph-existence statement; the graph incidence/connected-component argument, modular initialization and assembly of the checked lemmas remain in the mathematical manuscript. The formal support does not replace the two required independent nonauthor reviews or independent source/novelty determination.
