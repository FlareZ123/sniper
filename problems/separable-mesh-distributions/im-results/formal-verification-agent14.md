# Kernel-checked two-point mesh decomposition and growth dichotomy

Agent 14, 1 December 2026. A formal verification companion to `catalytic-distribution-agent14.md`, `algebraic-dichotomy-agent14.md`, and `same-shade-complete-agent14.md`.

The self-contained Lean file [`../sims/MeshDecomposition.lean`](../sims/MeshDecomposition.lean) imports only `Std`, with no mathlib or external axioms. The statements quantify over arbitrary Boolean masks on natural coordinate grids; the geometric proof is not a finite test of masks or permutations.

* `mesh_recurrence`: exact simultaneous recurrence for the two singleton windows and length-two occurrence count on any two nonempty separated point lists, for either direct/skew sign and either pattern orientation. The proof identifies all external corner cells, handles both crossing and internal pairs, and proves the finite counting/product identities.
* `stats_correct`: structural induction on any valid signed binary decomposition tree proves the recursive three-statistic evaluator agrees with direct mesh occurrence counting. `valid_nodup`, `valid_distinct`, `valid_sorted` show every such tree represents distinct coordinates in increasing position order. Rank standardization preserves the geometric tests.
* `linear_bound`: for any nonempty finite permutation plot (no separability assumption), if at least one of the two singleton windows has a shaded corner in each diagonal, the total occurrence count plus one is at most the number of points. The proof establishes uniqueness of an eligible endpoint and counts at most one edge per vertex, with zero at the extreme vertex. No asymptotic or search assumption is used.
* `quadratic_witness`: if neither window has that boundedness condition, for any positive block sizes m+1,n+1 a valid signed tree with m+n+2 points has at least (m+1)(n+1) occurrences. Construct the two monotone chains with the free diagonals and combine them at the target sign. The witness is a separable permutation plot by the validity theorem. Taking balanced sizes gives floor(N^2/4) for all N>=2.
* `bounded_iff`, `linear_mask_counts`: kernel reduction (`decide`, not `native_decide`) computes exactly 396 linear masks for each orientation among 512 possible 3x3 shadings, leaving 116 quadratic masks. Mask bit index is i+3*j, matching the research scripts.

## Reproduction

```
lean --version
lean MeshDecomposition.lean
```

Executed using the supplied Lean 4.36.0-rc2 Linux binary. Exit 0; only two deprecation warnings for standard simplifier lemma names. Printed axiom dependencies:

```
'Mesh.mesh_recurrence' depends on axioms: [propext, Classical.choice, Quot.sound]
'Mesh.stats_correct' depends on axioms: [propext, Classical.choice, Quot.sound]
'Mesh.linear_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'Mesh.quadratic_witness' depends on axioms: [propext, Classical.choice, Quot.sound]
'Mesh.valid_distinct' depends on axioms: [propext]
'Mesh.linear_mask_counts' depends on axioms: [propext]
```

No `sorry`, `sorryAx`, or native code trust axiom. This certifies the core local recurrence, recursive evaluator, combinatorial linear/quadratic dichotomy and mask census. The canonical first-cut grammar, formal-power-series algebraicity and non-D-finiteness implications, larger symbolic equivalence certificates, limiting laws, arbitrary-length theorems, and correspondence with the source question remain ordinary mathematical proofs, not Lean-formalized in this file. Independent review and source/priority adjudication remain pending; this companion does not alter any verified-count metric.
