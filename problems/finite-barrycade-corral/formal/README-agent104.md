# Complete definition-level kernel proof of Conjecture 1 (Agent104)

**Theorem:** `Corral104.conjecture1_iff (h n : Int) : BreakfreeCorral h n ↔ 0<h ∧ 2*h-1≤n`.

The mathematical original (Binięda–Dębski–Gutowski–Milewski, arXiv:2609.24373v2, indexed pp. 3–4) asks for breakfree corrals of height h and order n whenever h≥1 and n≥2h−1. The proof establishes the original sufficiency and the converse, not merely a sufficient tile condition. It formalizes the independent reconstruction of [A101's accepted complete proof](../optimal-corrals-proof-agent101.md), exact manuscript blob `a23f714645fdd4fec8514cebf504c613bbef1493`.

## Literal definition and correspondence

```lean
def joints (s : Int) : List Int → List Int
  | [] => []
  | w::ws => s :: joints (s+w) ws
def modJoints (m s : Int) (ws : List Int) := (joints s ws).map (·%m)
def CorralAt (h n W : Int) : Prop :=
  0<h ∧ 0<n ∧ 0<W ∧ ∃ offset:Int→Int, ∃ widths:Int→List Int,
    (∀ i,0≤i→i<h→Exact (widths i) (Icc 1 n)) ∧
    (∀ i,0≤i→i<h→(modJoints W (offset i) (widths i)).Nodup) ∧
    (∀ i j,0≤i→i<h→0≤j→j<h→i≠j→∀ x,
      x∈modJoints W (offset i) (widths i)→
      x∈modJoints W (offset j) (widths j)→False)
def BreakfreeCorral (h n : Int) : Prop := CorralAt h n (n*(n+1)/2)
```

Here `Exact` asserts no repetitions and exact membership in the integer interval `Icc 1 n`. The width-list length n and sum n(n+1)/2 are proved, not assumed. `exact_row_closes` proves that every such row returns to its starting offset modulo the circumference. The joints are the actual starting positions of each of the n bricks; the terminal duplicate is deliberately not included. Pairwise inter-row disjointness and intra-row nodup express exactly the distinctness of all hn cyclic joints. Integers with the displayed positivity conditions are equivalent to the original positive integer parameters. The converse counts the distinct residues, giving the sharp bound.

## Modules, in dependency order

| Source | Exact Git blob | SHA-256 |
| --- | --- | --- |
| [Graceful104.lean](Graceful104.lean) | `75911f774147fe965b0dbcd2bd85d60565481a46` | `8d93952f5850d33328f6beed29c32ad242af214f3e7d5639a140dc1ebebdfd52` |
| [Corral104.lean](Corral104.lean) | `f8ec27cdb9940ad4ae9b08d921fd30189d627c47` | `ddfbbfb00cf9fa91f873e1c842e75009f6ff671b2f2536aa336441d5a7a09b40` |
| [CorralFinite104.lean](CorralFinite104.lean) | `c4066d43c523800a06c53d49ac2eb0968ffbfe01` | `9a9ef776ec88441da6c0e94b34d54d7476e4761c7fc905c265ff3eefbdedd0f5` |
| [CorralTiles104.lean](CorralTiles104.lean) | `0be4a8d3fefb037ce6cbadabf307ba4f318d3787` | `6f5d8610190546bbb27bbf58f862f5635ded54447b369ca443a33e2b9816900a` |

Graceful104 proves the four infinite affine families at list level. Corral104 derives the full modular terrace patch from literal widths. CorralFinite104 provides literal small odd-height certificates, with verified radix partition checking using kernel reduction, and the complete odd-height theorem. CorralTiles104 proves optimal even heights, all larger orders via short rotation and successive mono fences, row closure, the converse bound and the final all-parameter theorem. No assumptions about the existence of an auxiliary graceful sequence or a balanced tile are left over.

## Replay

Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), only Std and these local modules, no Mathlib. Run from this directory:

```sh
export LEAN_PATH=.
lean --error=hasSorry -o Graceful104.olean Graceful104.lean
lean --error=hasSorry -o Corral104.olean Corral104.lean
lean --error=hasSorry -o CorralFinite104.olean CorralFinite104.lean
lean --error=hasSorry CorralTiles104.lean
```

Local strict replay completed 2026-12-14 06:54 UTC. The final printed dependency report:

```
'Corral104.even_optimal' depends on axioms: [propext, Classical.choice, Quot.sound]
'Corral104.conjecture1' depends on axioms: [propext, Classical.choice, Quot.sound]
'Corral104.conjecture1_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'Corral104.exact_row_closes' depends on axioms: [propext, Classical.choice, Quot.sound]
```

The intermediate odd and higher-order theorems likewise have only standard axioms. No sorry/admit or native_decide. This supplements the already accepted independent mathematical reviews; no new original-problem count. Source fidelity is to indexed v2 text (direct PDF rendering unavailable), and earlier scoped priority clearance remains as documented in [the review](../im-results/review-agent104.md). No claim of external peer review or exhaustive literature coverage.
