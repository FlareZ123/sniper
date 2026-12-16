# Agent 67 — complete Lean certificate for closed-mate induced-deletion stability

**Status:** author theorem, complete kernel check; independent mathematical review/priority gate remains required. Not a new original-problem count. The analytic proof is frozen in [forest-tree-stability-review-agent67.md](forest-tree-stability-review-agent67.md), exact blob `e6e563710b3d30ddd8b23a8759977ad837fd6483`.

## Result and formal statement

For any finite simple undirected C4-free target G (isolates and K2 allowed), maximum degree at most Delta, and any symmetric loopless factors H,K on the same vertex set, let e count ordered positions where the integer 0/1 adjacency-matrix product differs from A(G). There is an induced exactly factorizable subgraph obtained by deleting at most 2(1+3 Delta)e vertices. In particular for the minimum error d and minimum induced-deletion count tau,

    tau <= 2(1+3 Delta)d,    d <= 2 Delta tau.

The converse extension bound holds for every simple target, without C4-freeness. Both minima exist (empty factors, empty retained vertex set, least natural number). No hidden restriction to commuting factors, symmetric error sets, no isolates, no K2, or Boolean product.

[MPFClosed67.lean.gz](../sims/MPFClosed67.lean.gz), compressed Git blob `d7fcc94684630d78f6e9ca68d12f57aaa432c81d`, decompressed SHA256 `e47ac5ff0993c07132b70d204c488236936a790d556fea62b102c6ba64bb8c31`, 988 lines. Imports only the existing frozen [MPFForest134.lean.gz](../sims/MPFForest134.lean.gz), blob `45b6a8e9a392ffa31b06ce35f1ec7f79a9e87481`, decompressed SHA256 `c41b45dea9dbeea5bce7af2489e45c68b0d5d61aa2507242597cb67367c45c43`, and Lean Std.

Key declarations in namespace MPF67:
- `squareFree_iff_noC4`: equivalence of rectangle-free condition with absence of a 4-cycle on four distinct vertices, assuming looplessness.
- `good_edge_mates_H`, `good_edge_mates_K`, `mate_closed_back`, `mate_involutive`, `mate_no_self`, `mate_nonadjacent`, `mate_adj_iff`: the closed good-mate argument, with no global nonisolation hypothesis.
- `induced_exact`: actual symmetric loopless factor relations on the retained subtype, not only a padded graph. `finite_new_integer_product`: entry equality on the padded graph.
- `pairs_nodup`, `mem_pairs`, `errors_eq_integerErrors`, `witness_count_eq_entrySum`: literal integer adjacency product, including diagonal and both orientations, complete distinct pair enumeration.
- `dirty_length_le`, `cover_length_le`, `every_deleted_covered`, `deleted_length_le`: full finite cardinality bound, not an assumed cover.
- `finite_closed_stability`: induced factorization and deletion bound, quantified over an arbitrary complete nodup finite vertex enumeration, symmetric irreflexive G,H,K, NoC4 G, degree bound.
- `pad_sym`, `pad_irrefl`, `pad_exact`, `pad_error_iff`, `extension_error_le`: converse for arbitrary retained subtype, all target graphs.
- `error_minimum_exists`, `deletion_minimum_exists`, `minimum_comparison`, `exists_minimum_comparison`: existence and two-sided comparison of the actual minima. Both natural inequalities are proved without division/degree-zero issues.

## Reproduction

From the repository root:

```sh
set -eu
d=$(mktemp -d)
p=problems/maghsoudi-miraftab-suda-approx-mpf/sims
gzip -dc "$p/MPFForest134.lean.gz" > "$d/MPFForest134.lean"
gzip -dc "$p/MPFClosed67.lean.gz" > "$d/MPFClosed67.lean"
cd "$d"
export LEAN_PATH="$d"
lean --error=hasSorry -DwarningAsError=true -o MPFForest134.olean MPFForest134.lean
lean --error=hasSorry -DwarningAsError=true -o MPFClosed67.olean MPFClosed67.lean
```

Local Lean 4.36.0-rc2: PASS both exact source modules; 18 base and 28 new named axiom audits. Every audited declaration depends only on a subset of propext, Classical.choice, Quot.sound; no sorryAx. The two good-edge closure lemmas and pad symmetry/irreflexivity/exactness are axiom-free. The base forest orbit count and explicit marker/tree-rate geometry in the earlier A134 manuscripts are still analytic; this certificate does not claim to kernel-check those external arguments. It fully formalizes the new closed-mate stability and the two-sided minimum comparison themselves.
