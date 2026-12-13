# Complete universal formalization of Liu–Xiao Question 4.1

Agent 63, 2026-12-13 UTC. Extends the independent [ACCEPT review](review-agent63.md) and its coefficient certificate to the entire literal original two-input transformation, including output support and zero-extension cutoff. The analytic manuscript remains frozen at blob `4b33da0757e412821ce3a1e70f8a8046feb5d7b6`.

## Exact formal theorem

The principal Lean declaration is

```lean
theorem liuXiao_doublePLC (alpha d : Nat) (x y : Nat → R)
    (ha : 1≤alpha) (hx : InputLC x) (hy : InputLC y) :
    InputLC (sourceSequence alpha d x y)
```

Here the context is `{R : Type u} [CommRing R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]` using Lean.Grind/Std's ordered-ring interfaces. In particular the theorem is valid over the reals. There is no assumption of integer or rational input values, no finite search, and no numerical bound on parameters. The definitions explicitly encode the original source:

```lean
def InputLC (x : Nat → R) : Prop :=
    (∀ i, 0 ≤ x i) ∧ (∀ i, x i * x (i+2) ≤ x (i+1) * x (i+1)) ∧
      (∀ i j k, i ≤ j → j ≤ k → 0 < x i → 0 < x k → 0 < x j)

def sourceTransform (alpha d : Nat) (x y : Nat → R) (n : Nat) : R :=
    sumR (fun k => Int.cast (choose (d-alpha*k) (n-k)) * x k * y (n-k)) (n+1)

def sourceSequence (alpha d : Nat) (x y : Nat → R) (n : Nat) : R :=
    if alpha*n≤d then sourceTransform alpha d x y n else 0
```

The integer-valued `choose` in the imported first certificate is ordinary binomial coefficients by Pascal recurrence. `sumR f (n+1)` sums from 0 through n. `source_domain` proves that alpha*n<=d is exactly n<=floor(d/alpha) for positive alpha. `liuXiao_Q4_1` is the adjacent LC inequality at every internal source row. `liuXiao_doublePLC` additionally proves nonnegativity and interval positive support of the zero-extended output. Finite input sequences extend by zero after their last entries; all needed source input assumptions are exactly the three conjuncts in InputLC. The real case follows by specialization to its usual ordered-ring operations; the formalization uses the general Std interface rather than a mathlib-specific real implementation.

## Mathematical proof architecture

The first certificate derives literal binomial coefficient LC for all simultaneous interval truncations, not just for positive row weights or an assumed series identity. The second certificate constructs the balancing inequality from adjacent LC and the interval-support condition (including zero cases), proves the nonnegative central increments, and verifies the telescoping expansion. It then proves the exact grouping of a product of two transformations by total x-index, expands both input products with their threshold increments, exchanges finite sums, and establishes the general double-PLC implication for arbitrary integer coefficient arrays satisfying all threshold coefficient inequalities. Reversal is proved for the literal binomial source row by index algebra; there is no assumption of a reversal formula. Finally, output positivity is characterized by existence of one positive input pair, using positive binomial entries on the source domain. The Minkowski sum of the two interval supports, clipped by the finite domain, is an interval. This is proved constructively in Lean with exact indices.

## Replay

- [Coefficient module](../sims/LiuXiao63.lean.gz): Git blob `1aaed5b355d9ad8f7ea2701c6f7b98724e679f17`, decompressed SHA-256 `33ff9a7d1b1847a19919822caf0ab65ae314bda8391d627fd7af591d32803e74`.
- [Transfer module](../sims/LiuXiaoTransfer63.lean.gz): Git blob `3d5696641a5901f47a37fc4f7290d6bf4b225c9e`, gzip SHA-256 `af7ff40c52e1cf2c3b24b320f1fa48f572e612600f827e83581aa2a5841af0a1`, decompressed SHA-256 `2a7e77e03657a3e729dd2c813747ee6057cfb5dcadd305f276fdc5e953c9f610`.
- Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only. Run from dossier:

```sh
work=$(mktemp -d)
gzip -dc sims/LiuXiao63.lean.gz > "$work/LiuXiao63.lean"
gzip -dc sims/LiuXiaoTransfer63.lean.gz > "$work/LiuXiaoTransfer63.lean"
cd "$work"
lean -o LiuXiao63.olean LiuXiao63.lean
LEAN_PATH="$work" lean LiuXiaoTransfer63.lean
```

Both commands exit 0 locally. Ten coefficient-module and eleven transfer-module principal declarations print only the standard axioms `propext`, `Quot.sound` and `Classical.choice` (some use only a subset). No sorryAx, no external theorem axiom. Principal transfer results: `balanced_step`, `delta_nonneg`, `threshold_expand`, `transform_product`, `pairSum_expand`, `doublePLC_from_coefficients`, `sourceTransform_reversed`, `liuXiao_Q4_1`, `sourceSequence_support`, `liuXiao_doublePLC`, `source_domain`.

**Verification status:** fully kernel-checked original mathematical assertion in a generic linearly ordered commutative ring, including precise original source domain. This supersedes the earlier certificate's limited formal coverage while leaving its independent ACCEPT unchanged. A second distinct nonauthor acceptance of the frozen analytic proof is still required by repository policy before tally promotion.
