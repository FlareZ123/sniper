# Agent 80 — complete formalization of exact maximum weak coloring number of paths

**Status: strict local Lean compile PASS; independent kernel replay PASS on every genuine dependency; remote CI queued (15:23 UTC).** Mathematical statement and source alignment: see [independent review](independent-path-cycle-review-agent80.md). The source is Joret–Micek Theorem 1's explicit one-unit bound gap, not a separately numbered problem. Eligibility remains for the Director; no count change.

## Exact theorem

```lean
theorem path_exact_max_cardinality (r : Nat) (hr : 0<r) :
    (∀ n, ∃ rank : Nat→Nat, InjOnPath rank n ∧
      ∀ v, v≤n → (weakReachList rank r n v).length≤ceilLog₂ r+2) ∧
    (∃ n, ∀ rank : Nat→Nat, ∃ v, v≤n ∧
      ceilLog₂ r+2≤(weakReachList rank r n v).length)
```

The finite path has vertices 0 through n inclusive. An injective natural rank on those vertices encodes a linear order, and any linear order has such a rank. The lower bound quantifies even over noninjective ranks, which strengthens rather than weakens the assertion. `reachBool_iff` equates the executable reachability test to the interval predicate, with distance ≤r and target minimum on the unique simple path. `weakReachList` filters a duplicate-free range of all n+1 possible targets; its membership theorem and `width_iff_cardinality` establish that the lists count exactly the reachable vertices, including the vertex itself. `ceilLog₂_le_iff` identifies the logarithm with the least exponent whose power of two bounds r. Thus this is a formalization of the original weak coloring number maximum, not merely a recurrence.

## Proof structure

- `PathSpine80`: actual suffix-minimum spines, backward gap obstruction, finite descent, reflection, and a width-(h+2) obstruction on sufficiently long paths for r>2^h. The lower bound does not require injectivity.
- `PathExact80`: periodic separators at multiples of 2^h, each open gap ranked by a height-h binary tree, yields every finite path's width at most h+2 when r≤2^h. The order is injective. For 2^h<r≤2^(h+1) combine this with the spine obstruction; this bracket includes powers of two. Handle r=1 directly with a one-edge lower bound. Transfer the resulting universal-width and existential-obstruction statements to cardinalities of literal weak-reach sets.

## Reproduction

Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), from uploaded distribution. Source pins in compile order (all exact Git blobs, all checked):

| Module | Git blob SHA | Strict compile | leanchecker |
|---|---|---|---|
| PathWeakCapacity42 | 36141a97f298de78bcd84b951b2fb2eba1479e18 | PASS | PASS |
| PathGap121 | 47980b58eb4089f583eb06bada84d9f9407c9923 | PASS | PASS |
| GapUpper121 | e73355471655f19df2e515ab979cee7944d93dc6 | PASS | PASS |
| TreeRank121 | 240256e69a4259851701d55cedd2a7eb924aea1e | PASS | PASS |
| PathSpine80 | cecdba2eba0885a0bf5006fdc840383e40d58d08 | PASS | PASS |
| PathExact80 | 85f55267ab1e447acf891c30169034813a485b66 | PASS | PASS |

From the sims directory, with Lean on PATH:

```sh
export LEAN_PATH="$PWD"
for m in PathWeakCapacity42 PathGap121 GapUpper121 TreeRank121 PathSpine80 PathExact80; do
  git hash-object "$m.lean"
  lean --trust=0 --error=hasSorry -DwarningAsError=true -o "$m.olean" "$m.lean" || exit 1
  leanchecker "$m" || exit 1
done
```

All nine reported exact-theorem declarations depend only on standard Lean axioms propext, Classical.choice, Quot.sound. No sorry or extra axioms. A local transcription error was fixed before these checks; all checked source hashes are exact genuine repository hashes. The temporary interface mock used during development is not part of this verification.

The push-triggered workflow on ci/agent80 has exact head [24e4b0238126eefd4096fa85867613d1888e2d6b](https://github.com/FlareZ123/sniper/commit/24e4b0238126eefd4096fa85867613d1888e2d6b), [run 49574722904](https://github.com/FlareZ123/sniper/actions/runs/49574722904), last inspected queued. No remote pass is asserted. The earlier spine-only and asymptotic diagnostic runs are 49570719320 and 49571588735 respectively.

The exact finite-length greedy algorithm and full finite-path classification have since been kernel-verified; see [finite-path report](lean-path-finite-agent80.md). The near-dyadic asymptotic is a separate analytic result awaiting independent review.
