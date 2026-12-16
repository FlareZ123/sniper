# Agent 128: full degree-defect support bridge in Lean

## Frozen standalone artifact and verification

- Source: `sims/CliqueDegreeSupport128.lean.gz.b64`.
- Encoded Git blob: `8f48d8aa6ddcd11220e6abc74c4c2bce93ae761e` (15,693 bytes).
- Decoded SHA256: `adadabf990491eef8f6950404ba2035f1fd11a30e1b90bf4162ba81f05d9eba4` (55,987 bytes).
- Decoded Git blob: `db9a5c5dea23645ae07477ae314f67639a5c2bc5`.
- Lean 4.36.0-rc2; `lean --trust=0 -DwarningAsError=true CliqueDegreeSupport128.lean`; exit code 0.
- Imports only `Std`; includes the previous cover/core source verbatim, so no additional module files are needed.
- All 34 named axiom audits use only `propext`, `Classical.choice`, and/or `Quot.sound`.

## Exact theorem and scope

The new full matrix theorem is `CliqueSupport128.clean_internal_degree_product_bound`. For arbitrary symmetric loopless zero-one factors B,C on a nodup finite vertex list, at an order n not equal to one modulo four, let U be any subset of vertices whose rows and columns in BC agree exactly with J-I. For every v,w in U it proves

    degree_B(v,U) * degree_C(w,U) <= e,

where e is the literal number of nonzero ordered entries of BC-(J-I), encoded as the sum of integer zero-one indicators. Consequently, choosing v and w that realize the internal degree maxima gives b*c<=e. The theorem does not assume the degree-defect identity, a domination property, a support cardinality lower bound, or a scalar error budget: each is derived from the exact factors and target.

`defect_support_charge` proves the more general row bound |D|*degree_C(v,U)<=e for every selected set D of nonzero B-degree defects relative to a clean vertex v. `high_B_core_support_charge` specializes this to all vertices with total B-degree greater than the common clean B-degree. Swapping the factors yields the C-core analogue, with the original error matrix transposed and the same Hamming count.

The proof uses all nonzero B-degree defects instead of only the sign-selected subclass in the analytic manuscript. The weighted defect sum is nonzero by the even clean-degree/parity obstruction, so this full defect set still C-dominates U. Every defect row has an error support that B-dominates U. The literal two-step product count turns these dominations into support-size bounds; finite double sums then charge disjoint ordered error rows. Using the full defect set avoids a sign-selection construction while preserving the theorem.

This completes a substantive graph-to-scalar bridge in the two-thirds exponent proof. The full n^2<=10000e^3 graph theorem still has analytic rank/trace and block-cancellation obligations; the existing scalar endpoint certificate does not hide those premises. This artifact does not claim full kernel verification of those remaining analytic steps.

## Definitions and exact named signatures

The earlier definitions `prod`, `target`, `err`, and `hammingError` remain unchanged. `CleanAt` means both the row and column of the literal product match J-I at that vertex. `CleanOn` requires that property for all selected vertices. `innerDegree xs B U v` is the finite sum of B(v,u) over u selected by U. `rowSupport` and `degreeDefectSet` are executable Boolean predicates on exact integer comparisons. Vertex-dependent declarations have implicit `{V : Type} [DecidableEq V]` parameters.

### CliqueSupport128.row_degree_defect

```lean
theorem row_degree_defect (xs : List V) (B C : V → V → Int) (u a : V)
    (nd : xs.Nodup) (hu : u ∈ xs) (ha : a ∈ xs)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (cleanR : ∀ j ∈ xs, prod xs B C u j = target u j) :
    isum xs (fun j => err xs B C a j * B u j) = deg xs B a - deg xs B u
```

### CliqueSupport128.clean_B_degrees_equal

```lean
theorem clean_B_degrees_equal (xs : List V) (B C : V → V → Int) (u v : V)
    (nd : xs.Nodup) (hu : u ∈ xs) (hv : v ∈ xs)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (cleanU : ∀ j ∈ xs, prod xs B C u j = target u j)
    (cleanV : ∀ j ∈ xs, prod xs B C v j = target v j) : deg xs B u = deg xs B v
```

### CliqueSupport128.row_support_dominates

```lean
theorem row_support_dominates (xs : List V) (B C : V → V → Int) (u a : V)
    (nd : xs.Nodup) (hu : u ∈ xs) (ha : a ∈ xs)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (cleanR : ∀ j ∈ xs, prod xs B C u j = target u j)
    (hdefect : deg xs B a ≠ deg xs B u) :
    ∃ j ∈ xs, rowSupport xs B C a j = true ∧ B u j = 1
```

### CliqueSupport128.domination_product_charge

```lean
theorem domination_product_charge (xs : List V) (B C : V → V → Int)
    (U F : V → Bool) (v : V)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (nonnegB : ∀ i j, 0 ≤ B i j) (nonnegC : ∀ i j, 0 ≤ C i j)
    (dominates : ∀ u ∈ xs, U u = true → ∃ j ∈ xs, F j = true ∧ B u j = 1)
    (cleanC : ∀ j ∈ xs, prod xs B C j v = target j v)
    (disjoint : ∀ j ∈ xs, F j = true → j ≠ v) :
    innerDegree xs C U v ≤ size xs F
```

### CliqueSupport128.defect_row_support_bound

```lean
theorem defect_row_support_bound (xs : List V) (B C : V → V → Int)
    (U : V → Bool) (v a : V) (nd : xs.Nodup) (hv : v ∈ xs) (ha : a ∈ xs)
    (hUv : U v = true) (hclean : CleanOn xs B C U)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (hdefect : deg xs B a ≠ deg xs B v) :
    innerDegree xs C U v ≤ isum xs (errorIndicator xs B C a)
```

### CliqueSupport128.defect_support_charge

```lean
theorem defect_support_charge (xs : List V) (B C : V → V → Int)
    (U D : V → Bool) (v : V) (nd : xs.Nodup) (hv : v ∈ xs)
    (hUv : U v = true) (hclean : CleanOn xs B C U)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (hD : ∀ a ∈ xs, D a = true → deg xs B a ≠ deg xs B v) :
    size xs D * innerDegree xs C U v ≤ hammingError xs B C
```

### CliqueSupport128.high_B_core_support_charge

```lean
theorem high_B_core_support_charge (xs : List V) (B C : V → V → Int)
    (U : V → Bool) (v : V) (nd : xs.Nodup) (hv : v ∈ xs)
    (hUv : U v = true) (hclean : CleanOn xs B C U)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1) :
    size xs (fun a => decide (deg xs B v < deg xs B a)) * innerDegree xs C U v ≤
      hammingError xs B C
```

### CliqueSupport128.degree_defect_sum

```lean
theorem degree_defect_sum (xs : List V) (B C : V → V → Int) (u : V)
    (nd : xs.Nodup) (hu : u ∈ xs)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (cleanC : ∀ j ∈ xs, prod xs B C j u = target j u) :
    isum xs (fun a => C u a * (deg xs B a - deg xs B u)) =
      (xs.length : Int) - 1 - deg xs B u * deg xs C u
```

### CliqueSupport128.defect_set_neighbor

```lean
theorem defect_set_neighbor (xs : List V) (B C : V → V → Int) (u : V)
    (nd : xs.Nodup) (hu : u ∈ xs) (hn : xs.length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1) (cleanU : CleanAt xs B C u) :
    ∃ a ∈ xs, C u a = 1 ∧ deg xs B a ≠ deg xs B u
```

### CliqueSupport128.defect_set_dominates

```lean
theorem defect_set_dominates (xs : List V) (B C : V → V → Int) (U : V → Bool) (v : V)
    (nd : xs.Nodup) (hv : v ∈ xs) (hUv : U v = true) (hn : xs.length % 4 ≠ 1)
    (hclean : CleanOn xs B C U)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1) :
    ∀ u ∈ xs, U u = true → ∃ a ∈ xs, degreeDefectSet xs B v a = true ∧ C u a = 1
```

### CliqueSupport128.clean_internal_degree_product_bound

```lean
theorem clean_internal_degree_product_bound (xs : List V) (B C : V → V → Int)
    (U : V → Bool) (v w : V) (nd : xs.Nodup) (hv : v ∈ xs) (hw : w ∈ xs)
    (hUv : U v = true) (hUw : U w = true) (hn : xs.length % 4 ≠ 1)
    (hclean : CleanOn xs B C U)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1) :
    innerDegree xs B U v * innerDegree xs C U w ≤ hammingError xs B C
```

## New declaration axiom audit

```text
'CliqueSupport128.row_degree_defect' depends on axioms: [propext, Quot.sound]
'CliqueSupport128.clean_B_degrees_equal' depends on axioms: [propext, Quot.sound]
'CliqueSupport128.row_support_dominates' depends on axioms: [propext, Quot.sound]
'CliqueSupport128.domination_product_charge' depends on axioms: [propext, Classical.choice, Quot.sound]
'CliqueSupport128.defect_row_support_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'CliqueSupport128.defect_support_charge' depends on axioms: [propext, Classical.choice, Quot.sound]
'CliqueSupport128.high_B_core_support_charge' depends on axioms: [propext, Classical.choice, Quot.sound]
'CliqueSupport128.degree_defect_sum' depends on axioms: [propext, Quot.sound]
'CliqueSupport128.defect_set_neighbor' depends on axioms: [propext, Quot.sound]
'CliqueSupport128.defect_set_dominates' depends on axioms: [propext, Quot.sound]
'CliqueSupport128.clean_internal_degree_product_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
```
