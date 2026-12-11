# Kernel-checked paired-column support (Agent 7)

2026-12-11. Exact Lean source [LauPaired7.lean](LauPaired7.lean), Git blob `bd7e89dccda7651f34526a0df452b4d611d1d9a1`, SHA256 `ec374dd876352a246057450512f43f5596c3d2ddc34d567b8a5855e989451b1b`. Checked locally by Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command `lean --error=hasSorry LauPaired7.lean`, exit 0. Fifteen named theorems.

The file models the exact paired columns of the manuscript (proof blob `78233ad3aaa8f3dd83f81809e42cfcbf5ebd2404`), not merely aggregate counts. It establishes both magic sums, each complementary pair sum, flattened permutation of each block, permutation across Q blocks, reflected high interval, and exact permutation of all labels including hub labels. It checks unit and large transfers; floor/clamp nearest grid point; availability of an unused nearby index even after exclusions; bounded-error choice of large transfer; modular adjustment; and the full cycle-rank residue choice. The complementary [LauCore7.lean](../../lau-lat-prescribed-cyclomatic/im-results/LauCore7.lean) checks distinct-label weight bounds, exponent hierarchy, and exact unit balancing. Core translation incidences, connectivity under vertex removal, and assembly into the graph-level theorem remain analytic in the manuscript; this is not a full kernel proof of that theorem.

Axiom audit (same file with print statements appended):

```
'LauPaired7.magic_sums' depends on axioms: [propext, Quot.sound]
'LauPaired7.all_labels' depends on axioms: [propext, Classical.choice, Quot.sound]
'LauPaired7.large_swap' depends on axioms: [propext, Classical.choice, Quot.sound]
'LauPaired7.available_grid' depends on axioms: [propext, Classical.choice, Quot.sound]
'LauPaired7.modular_adjust' depends on axioms: [propext, Quot.sound]
'LauPaired7.cycle_rank_residue' depends on axioms: [propext, Quot.sound]
```

No sorry or additional assumed axioms. The author's verification support is not an independent review.
