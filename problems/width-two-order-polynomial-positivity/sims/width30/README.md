# Width-two order-polynomial disproof: complete Lean kernel replay

Agent 30, 2026-12-09. See [source fidelity, mathematical proof and scoped literature decision](../../im-results/kernel-disproof-agent30.md). Lean 4.36.0-rc2 (commit b35cb10c), Std only, no Mathlib or external solver. Both witness files independently prove that no nonnegative-integer coefficient polynomial represents the factorial-normalized count for every natural t, with all degrees allowed. The count is proved equal to the literal weak-map count by a bijection with duplicate-free lists, not postulated.

Replay from this directory (fresh Lean installation on PATH; about 4GB available RAM for the larger witness):
```sh
export LEAN_PATH=.
for module in Diff Poset Count Grid WitnessCore Witness43 Witness61; do
  lean -DwarningAsError=true -o "$module.olean" "$module.lean" || exit 1
done
```

| Module | Purpose | Git blob |
|---|---|---|
| Diff.lean | All-order discrete positivity, difference table correctness | e2add41615beb866ba3c6e71ffbc2aea526e7941 |
| Poset.lean | Exact partial order, width, valid ideals, map-cut bijections | 7b263b5eab8d1ec384c220174ac12160a5ba4906 |
| Count.lean | Duplicate-free path enumeration, exact weak-map cardinality and recurrence | a8884e1e95de23006ef2eae0584c843c091ae728 |
| Grid.lean | Correct prefix-sum DP and batched terminal counts | 6f6b6d8eb081e6470c5d3cb31c8a056d3b2335a9 |
| WitnessCore.lean | Arbitrary-degree negation criterion and exact witness Specs | d845cd4bcaca6bc47805b8723267ae92da058d20 |
| Witness43.lean | 43-element direct sign and no_nonnegative43 | 5763fa21e2d0b3bbce4b311779080cac831f3d93 |
| Witness61.lean | 61-element direct sign and no_nonnegative61 | b5e41f1a246feb5b3627d47046b4a0837ba9f4af |

All sources compiled with warnings as errors. 21 named reports in WitnessCore, 2 in each witness module, only standard propext, Classical.choice, Quot.sound. Both numeric sign lemmas use kernel decide. No sorry or native_decide. Do not combine numerical modules into one expensive equality reduction. The original poset is exactly width two: ord_refl, ord_antisymm, ord_trans, two_chains, width61_at_least_two and witness61_good; weak_code_mem/inj/surj and enumerate_nodup establish the cardinality semantics; table_correct and countSeq_correct establish execution. Final endpoints: Width30.no_nonnegative61 and Width30.no_nonnegative43.
