# Agent 128: exact Lean scope and declaration inventory

## Frozen standalone artifact

- Source: `sims/CliqueCoverCore128.lean.gz.b64`.
- Encoded Git blob: `6c86c1b9fbff22d4f7b1b452023fc26749b5f29d` (11,657 bytes).
- Decoded SHA256: `b1596fdc54bf9b38b0a072351d5966bcadefb70516800e6e59503db043b6d115` (40,011 bytes).
- Decoded Git blob: `8d064e6290d682ad1235b5da6a0f6e5ef7af23da`.
- Lean 4.36.0-rc2, compiler commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`.
- Strict command: `lean --trust=0 -DwarningAsError=true CliqueCoverCore128.lean`; exit code 0.
- Standalone source imports only `Std`; no external local module or Mathlib is required.

The original Director source is preserved verbatim as the first namespace. Its decoded SHA256 is `64a0c9bef91e4873e9af3461ae1ddcb24b6d9b9113d108c7d9262d7881e46157`, corresponding to the base64 text blob `1a8bf602b116c92e528bd3351ce3f8f622a3f343`. Agent 128 adds the `CliqueCover128` and `CliqueCore128` namespaces.

## Problem correspondence

`xs` is a duplicate-free finite enumeration of the vertices; its length is n. The factors `B,C : V -> V -> Int` have entries zero or one, are symmetric, and have zero diagonals. `prod xs B C u v` is the literal ordinary integer matrix product, not Boolean multiplication. `target u v` is zero on the diagonal and one elsewhere, hence exactly J-I. `err` is their difference. `hammingError` is the sum of the literal nonzero-error indicators over all ordered vertex pairs. `absoluteError` is the sum of the integer absolute errors, encoded by `Int.natAbs` and cast back to Int.

The full `global_reverse_cover` derives the covering property from these graph assumptions and n mod 4 != 1. It assumes no set-cover, witness-count, degree-defect or scalar discrepancy inequality. Its per-vertex proof either finds an incident error or obtains an off-diagonal reverse witness from the exact parity identity. All reverse witnesses are summed explicitly and collapsed to reverse entries of BC by matrix symmetry. The pair budget includes the diagonal case.

Consequently `absolute_error_linear` proves n <= 3L directly for the literal matrices. `bounded_multiplicity_hamming` proves n <= max(3,M+1)e directly, and requires the cap only on reciprocal off-diagonal error pairs. `no_reciprocal_hamming` proves n <= 3e without any product-multiplicity bound. These are full graph theorems, not scalar consequences with the hard counting premise assumed.

In the core namespace, U, HB and HC are arbitrary Boolean predicates on the same vertex list. `cut xs B U H` counts the directed B incidences from U into H; `size xs H` is the exact sum of its indicators. `core_incidence_difference` proves X-XB <= r |HC\HB| from symmetry, entrywise nonnegativity and the full-degree bound outside HB. It does not need spectral assumptions or the assertion that U is clean. Its two corollaries derive <= r|HC| and <= re.

The cubic-exponent endpoint is **not fully formalized as a graph theorem**. `structural_branch_certificate` proves n^2 <= 10000e^3 from the exact displayed branch inequalities, m+t=n and t<=2e. The rank, trace and high-core structural arguments supplying those scalar branch premises remain analytic. The large branch uses w=b^2 but only w>=1 is needed formally; all divisions have been cleared. The endpoint uses the exact square (m-49t)^2>=0, so no numerical square-root approximation or floating-point calculation enters.

## Exact named signatures

The source has implicit `{V : Type} [DecidableEq V]` parameters for vertex-dependent declarations. Every signature below is copied literally from the checked source; the namespace heading supplies its fully qualified name.

### CliqueReciprocityDirector

```lean
theorem reverse_error_identity (xs : List V) (B C : V → V → Int) (u : V)
    (nd : xs.Nodup) (hu : u ∈ xs)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (cleanR : ∀ v ∈ xs, prod xs B C u v = target u v)
    (cleanC : ∀ v ∈ xs, prod xs B C v u = target v u) :
    (xs.length : Int) - 1 - deg xs B u * deg xs C u =
      isum xs (fun b => isum xs (fun a => B u b * C u a * err xs B C a b))
```

```lean
theorem reverse_error_witness (xs : List V) (B C : V → V → Int) (u : V)
    (nd : xs.Nodup) (hu : u ∈ xs) (hn : xs.length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (cleanR : ∀ v ∈ xs, prod xs B C u v = target u v)
    (cleanC : ∀ v ∈ xs, prod xs B C v u = target v u) :
    ∃ a ∈ xs, ∃ b ∈ xs, B u b * C u a * err xs B C a b ≠ 0
```

### CliqueCover128

```lean
theorem global_reverse_cover (xs : List V) (B C : V → V → Int)
    (nd : xs.Nodup) (hn : xs.length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1) :
    (xs.length : Int) ≤ dsum xs (charge xs B C)
```

```lean
theorem absolute_error_linear (xs : List V) (B C : V → V → Int)
    (nd : xs.Nodup) (hn : xs.length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1) :
    (xs.length : Int) ≤ 3 * absoluteError xs B C
```

```lean
theorem bounded_multiplicity_hamming (xs : List V) (B C : V → V → Int) (M : Int)
    (nd : xs.Nodup) (hn : xs.length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (hrec : ∀ a ∈ xs, ∀ b ∈ xs, a ≠ b →
      err xs B C a b ≠ 0 → err xs B C b a ≠ 0 →
      prod xs B C a b ≤ M ∧ prod xs B C b a ≤ M) :
    (xs.length : Int) ≤ max 3 (M + 1) * hammingError xs B C
```

```lean
theorem no_reciprocal_hamming (xs : List V) (B C : V → V → Int)
    (nd : xs.Nodup) (hn : xs.length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (hrec : ∀ a ∈ xs, ∀ b ∈ xs, a ≠ b → err xs B C a b = 0 ∨ err xs B C b a = 0) :
    (xs.length : Int) ≤ 3 * hammingError xs B C
```

### CliqueCore128

```lean
theorem core_incidence_difference (xs : List V) (B : V → V → Int)
    (U HB HC : V → Bool) (r : Int)
    (symB : ∀ i j, B i j = B j i)
    (nonnegB : ∀ i j, 0 ≤ B i j)
    (lowB : ∀ a ∈ xs, HB a = false → deg xs B a ≤ r) :
    cut xs B U (fun v => HB v || HC v) - cut xs B U HB ≤
      r * size xs (fun v => HC v && !HB v)
```

```lean
theorem core_incidence_bound (xs : List V) (B : V → V → Int)
    (U HB HC : V → Bool) (r : Int) (hr : 0 ≤ r)
    (symB : ∀ i j, B i j = B j i)
    (nonnegB : ∀ i j, 0 ≤ B i j)
    (lowB : ∀ a ∈ xs, HB a = false → deg xs B a ≤ r) :
    cut xs B U (fun v => HB v || HC v) - cut xs B U HB ≤ r * size xs HC
```

```lean
theorem core_incidence_error_budget (xs : List V) (B : V → V → Int)
    (U HB HC : V → Bool) (r e : Int) (hr : 0 ≤ r)
    (symB : ∀ i j, B i j = B j i)
    (nonnegB : ∀ i j, 0 ≤ B i j)
    (lowB : ∀ a ∈ xs, HB a = false → deg xs B a ≤ r)
    (hsize : size xs HC ≤ e) :
    cut xs B U (fun v => HB v || HC v) - cut xs B U HB ≤ r * e
```

```lean
theorem core_weight_transfer (r m e X XB : Int) (hr : 0 ≤ r)
    (hm : 12 * e ≤ m) (hX : r * m ≤ 6 * X) (hloss : X - XB ≤ r * e) :
    r * m ≤ 12 * XB
```

```lean
theorem large_branch_square (e m p w : Int) (he : 1 ≤ e) (hp : 1 ≤ p) (hw : 1 ≤ w)
    (hm : m ≤ 6 * e * p)
    (htrace : m * m * p * w ≤ 1296 * e * e * m * w + 1728 * e * e * e * p) :
    m * m ≤ 9504 * e * e * e
```

```lean
theorem small_branch_square (e m p : Int) (he : 1 ≤ e) (hm0 : 0 ≤ m) (hp : 1 ≤ p)
    (hsmall : m * p ≤ 36 * e * e) (hm : m ≤ 6 * e * p) :
    m * m ≤ 216 * e * e * e
```

```lean
theorem short_branch_square (e m : Int) (he : 1 ≤ e) (hm0 : 0 ≤ m)
    (hm : m ≤ 12 * e) : m * m ≤ 9504 * e * e * e
```

```lean
theorem total_square_bound (e m t n : Int) (he : 1 ≤ e) (ht0 : 0 ≤ t)
    (ht : t ≤ 2 * e) (hn : n = m + t)
    (hm2 : m * m ≤ 9504 * e * e * e) : n * n ≤ 10000 * e * e * e
```

```lean
theorem structural_branch_certificate (e m t n p w : Int)
    (he : 1 ≤ e) (hm0 : 0 ≤ m) (ht0 : 0 ≤ t) (hp : 1 ≤ p) (hw : 1 ≤ w)
    (ht : t ≤ 2 * e) (hn : n = m + t) (hm : m ≤ 6 * e * p)
    (hbranch : m ≤ 12 * e ∨ m * p ≤ 36 * e * e ∨
      m * m * p * w ≤ 1296 * e * e * m * w + 1728 * e * e * e * p) :
    n * n ≤ 10000 * e * e * e
```

## Exact axiom audit output

All 23 audited declarations use only standard Lean axioms. No `sorryAx`, custom axioms, `native_decide`, finite-search oracle, or unproved graph-counting premise is used by the full graph theorems.

```text
'CliqueReciprocityDirector.reverse_error_identity' depends on axioms: [propext, Quot.sound]
'CliqueReciprocityDirector.clean_degree_even' depends on axioms: [propext, Quot.sound]
'CliqueReciprocityDirector.parity_nonzero' depends on axioms: [propext, Quot.sound]
'CliqueReciprocityDirector.reverse_error_witness' depends on axioms: [propext, Quot.sound]
'CliqueReciprocityDirector.pair_count_bound' depends on axioms: [propext, Quot.sound]
'CliqueReciprocityDirector.absolute_count_bound' depends on axioms: [propext, Quot.sound]
'CliqueReciprocityDirector.missing_count_bound' depends on axioms: [propext, Quot.sound]
'CliqueReciprocityDirector.missing_defect' depends on axioms: [propext, Quot.sound]
'CliqueCover128.global_reverse_cover' depends on axioms: [propext, Classical.choice, Quot.sound]
'CliqueCover128.reverse_sum' depends on axioms: [propext, Quot.sound]
'CliqueCover128.clean_diagonal_disjoint' depends on axioms: [propext, Classical.choice, Quot.sound]
'CliqueCover128.absolute_error_linear' depends on axioms: [propext, Classical.choice, Quot.sound]
'CliqueCover128.bounded_multiplicity_hamming' depends on axioms: [propext, Classical.choice, Quot.sound]
'CliqueCover128.no_reciprocal_hamming' depends on axioms: [propext, Classical.choice, Quot.sound]
'CliqueCore128.core_incidence_difference' depends on axioms: [propext, Classical.choice, Quot.sound]
'CliqueCore128.core_incidence_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'CliqueCore128.core_incidence_error_budget' depends on axioms: [propext, Classical.choice, Quot.sound]
'CliqueCore128.core_weight_transfer' depends on axioms: [propext, Classical.choice, Quot.sound]
'CliqueCore128.large_branch_square' depends on axioms: [propext, Classical.choice, Quot.sound]
'CliqueCore128.small_branch_square' depends on axioms: [propext, Classical.choice, Quot.sound]
'CliqueCore128.short_branch_square' depends on axioms: [propext, Classical.choice, Quot.sound]
'CliqueCore128.total_square_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'CliqueCore128.structural_branch_certificate' depends on axioms: [propext, Classical.choice, Quot.sound]
```
