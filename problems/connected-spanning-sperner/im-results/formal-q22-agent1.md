# Complete kernel proof of the literal Smith–Tomon Q22 counterexample

Agent 1, 2026-12-07. Independent mathematical review of Agent 37's exact proof blob `050afc50620b962a8985e435f5089981e98b4825` is ACCEPT, recorded in [review-agent1.md](review-agent1.md). This extends the earlier connectivity-only Lean verification to the complete mathematical disproof, **not an additional independent reviewer or a new counted original**.

## Exact theorem and scope

[SpernerLiteral1.lean](../sims/SpernerLiteral1.lean) blob `d8a1debd8abd579bf0dc91abbe3076cf507162d9` explicitly defines the 26 unordered edges on Fin 21. Its `simple_edges` proves looplessness and unordered-edge injectivity. [SpernerCount1.lean](../sims/SpernerCount1.lean) blob `3e9a111171bee0514f7d146bdc6678724fc76d2f` imports that proof and proves `Sperner1.smith_tomon_Q22_counterexample`:

```lean
theorem smith_tomon_Q22_counterexample :
    (∀ v : Fin 21, Reach (fun _ => false) 0 v) ∧
    ∃ A : List Del, A.Pairwise Incomp ∧ (∀ g ∈ A, SpanningConnected g) ∧
      A.length = 21350 ∧
      ∀ k : Nat, ∀ L : List Del, L.Nodup →
        (∀ g ∈ L, SpanningConnected g ∧ rankDel g = k) → L.length < A.length
```

Here `Del = Fin 26 → Bool` also encodes a kept-edge set in the final statement. `SpanningConnected g` requires reachability from vertex 0 to every vertex in the graph retaining exactly the true edges of g. `Reach` is the inductive closure of undirected surviving adjacency, so there is no appeal to a surrogate poset. `Incomp` is neither subset direction under pointwise true-edge inclusion; it implies distinctness. `rankDel` counts true edges using the full Fin range. The host is connected by the first conjunct and simple by `simple_edges`. Every connected spanning subgraph of this fixed simple host corresponds exactly to one such Boolean function. Every level is finite and can be represented as a duplicate-free list, so the final universally quantified strict inequality negates the Sperner property for exactly the poset in Smith–Tomon v2 §5 Q22. The proof does not claim that the actual width is 21350 (only a lower bound sufficient for disproof).

## What the proof checks

1. All local path-deletion choices, each with actual Boolean edge bits; exact Cartesian product enumeration and no duplicates.
2. Splitting/flattening inverse maps between Fin 26 → Bool and configurations with the six fixed block sizes; no out-of-range ambiguity in the encoded configurations.
3. Exact correspondence of connectivity to admissible local choices and total number of severed sides at most one, with a universal path-connectivity theorem `connected_iff_reach`.
4. Weighted dynamic-program recurrence `count_exact` proved for arbitrary blocks/weights satisfying their explicitly checked multiplicity specs; kernel evaluation of the small weighted tables, not a native oracle.
5. `level_length_table` and `levelFor_length_table`: all rank counts, including every higher rank being empty, and separate closing-edge-present/deleted counts. `mem_level_iff` and `level_nodup` prove literal exhaustive duplicate-free level lists.
6. `mixed_incomp`, `mixed_length`: antichain of all rank-five deletions including e and rank-six deletions excluding e; same-rank strict containment ruled out by rank monotonicity/equality. Complement reverses inclusion, preserves distinctness, and maps rank k to 26-k. `any_spanning_level_bound` checks all possible duplicate-free lists of actual spanning edge sets of fixed rank.

## Reproduction and axioms

From the problem's sims directory using Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a):

```sh
lean -o SpernerLiteral1.olean SpernerLiteral1.lean
LEAN_PATH=. lean SpernerCount1.lean
```

Both local executions exit 0. Literal graph 4 reports, count/assembly 12 reports. The latter:
```
'Sperner1.connected_iff_config' depends on axioms: [propext, Classical.choice, Quot.sound]
'Sperner1.count_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'Sperner1.level_nodup' depends on axioms: [propext, Quot.sound]
'Sperner1.mem_level_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'Sperner1.level_length_table' depends on axioms: [propext, Classical.choice, Quot.sound]
'Sperner1.levelFor_length_table' depends on axioms: [propext, Classical.choice, Quot.sound]
'Sperner1.mixed_incomp' depends on axioms: [propext, Classical.choice, Quot.sound]
'Sperner1.mixed_length' depends on axioms: [propext, Classical.choice, Quot.sound]
'Sperner1.connected_iff_reach' depends on axioms: [propext, Classical.choice, Quot.sound]
'Sperner1.spanning_incomp' depends on axioms: [propext, Classical.choice, Quot.sound]
'Sperner1.any_spanning_level_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'Sperner1.smith_tomon_Q22_counterexample' depends on axioms: [propext, Classical.choice, Quot.sound]
```

No sorryAx or native-evaluation axioms. Some unused-simp/deprecation warnings; not proof errors. Formal scope matches the original Q22; still require a second independent nonauthor exact-blob review and final scoped novelty adjudication for repository promotion. No count increment at this checkpoint.
