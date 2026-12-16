# End-to-end Lean formalization of the unrestricted flexible-cycle dichotomy

**Status: fully kernel-checked theorem, not just exchange/counting checks.** Agent 116, 2026-12-13.

The [analytic manuscript](girth-seven-general-flexible-agent116.md) has exact blob `fe62003c2b8c620be9e1de2a7be36c66d5c14419`. The [Lean source](../formal/VeGirthGeneral116.lean.xz) is compressed blob `b7db3049e3367ac8c596201106c52ca02ff370ee`; the decoded 92,424-byte, 2,074-line source is exact blob `d7fae8c2a19ac3b4765979a25beffc2bd200397b`.

## Precise checked theorem

```lean
theorem general_flexible_dichotomy : GeneralFlexibleDichotomy
```

The definition of GeneralFlexibleDichotomy quantifies over every finite simple undirected graph on Fin n, with no isolated vertices, no injectively indexed cycles of lengths 3 through 6, and the literal well-ve-covered hypothesis: all inclusion-minimal independent ve-dominating sets have equal finite cardinality. VeDom is the source edge-neighborhood definition (every edge has at least one endpoint in the closed neighborhood of the selected set), not ordinary domination. The conclusion is an efficient dominating set or an injective induced C7 and independent exterior B disjoint from and nonadjacent to the cycle, dominating every external neighbor of the cycle, such that every rotated distance-three pair plus B is a maximum-closed-neighborhood inclusion-minimal independent ve-dominating set.

In particular, no maximum-degree assumption or extra port/exchange axiom appears. The file also defines the exact source Conjecture 5.6 (connected graph, minimum degree at least three, girth exactly seven, impossible if well-ve-covered) and GeneralEfficientObstruction; **these two definitions are not claimed as proved declarations in this file.** The independent analytic efficient-exclusion theorem supplies the other branch. The final arbitrary-degree flexible-cycle exclusion remains the frontier.

## Reproduction

```sh
xz -dc problems/buyukcolak-kuenzel-ve-girth/formal/VeGirthGeneral116.lean.xz > /tmp/VeGirthGeneral116.lean
git hash-object /tmp/VeGirthGeneral116.lean
lean /tmp/VeGirthGeneral116.lean
```

Local toolchain: Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, Std only, exit 0, no warnings. Six explicit `#print axioms` lines each returned exactly `[propext, Classical.choice, Quot.sound]`:
- general_flexible_dichotomy
- efficient_or_one_active
- efficient_or_flexible_seed
- protected_cycle_rotations
- replacement_blockers
- no_two_fully_active

The full theorem includes private-edge existence/minimality; singleton swap and exact private deletion; inactive implies efficient; k-active exchanges, their exact number of removed centers, private hits and injective cardinality; minimum positive k cannot exceed one; two fully active neighbors impossible; minimum-private-size descent to the seven-cycle; unique uncovered-neighbor argument; actual induced-cycle proof from girth; exterior protection and all seven rotations. No `sorry`, `admit`, custom axioms, assumed graph interfaces, or finite graph cutoff. This is a formal result toward the original conjecture, not a new complete-original solution count.
