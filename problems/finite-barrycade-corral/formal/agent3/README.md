# Complete definition-level Lean verification of optimal corrals (Agent 3)

Independent kernel certificate for A101's exact manuscript blob a23f714645fdd4fec8514cebf504c613bbef1493. A107 and A104 already promoted the full original conjecture; no duplicate count or status change. A104 independently completed a separate full formalization during this run. A3's development checks the actual widths and cyclic joint coordinates from the literal constructions, not just an intermediate graceful permutation.

## Final theorem

```lean
def starts (a : Nat) : List Nat → List Nat
| [] => []
| w::ws => a :: starts (a+w) ws
def rowJoints (W : Nat) (r : Nat × List Nat) : List Nat :=
  (starts r.1 r.2).map (· % W)
def Corral (h n : Nat) : Prop :=
  ∃ rows : List (Nat × List Nat), rows.length = h ∧
    (∀ row ∈ rows, row.2.Perm (List.range' 1 n)) ∧
    (rows.flatMap (rowJoints (n*(n+1)/2))).Nodup

theorem CorralFull3.conjecture1 (h n : Nat) (hh : 0<h)
    (hn : 2*h-1≤n) : Corral h n
theorem CorralFull3.sharp_corral_iff (h n : Nat)
    (hh : 0<h) (hn : 0<n) : Corral h n ↔ 2*h-1≤n
```

All nine modules locally exited zero with Lean 4.36.0-rc2, only Std; the final axioms are propext, Classical.choice, Quot.sound. No sorryAx or native-decide trust axiom. The ninth module CorralSource3.lean proves `source_iff` for every positive n, and `source_conjecture1_iff` for all positive h,n. SourceCorral explicitly normalizes offsets to [0,W) and indexes joints after bricks 1,...,n. Source correspondence: rowJoints includes the first and excludes the terminal prefix. The source indexes cyclic joints 1..n instead; the final joint equals the first modulo W since a permutation of 1..n has sum W. All offsets are normalized modulo W in the joint calculation, so arbitrary Nat offsets are equivalent to representatives in [0,W). Source statement verified against indexed v2 text; source PDF screenshot was unavailable.

## Reproduction

The sources are stored losslessly compressed due to connector transport constraints. First three gzip blobs, and completion tar.xz (blob `0fa35058a6e3cb1a62b6f67e1480df31e9f2641d`). In this directory:

```sh
set -eu
for f in Corral3 CorralPatch3 CorralTail3; do gzip -dc "$f.lean.gz" > "$f.lean"; done
tar -xJf CorralCompletion3.tar.xz
export LEAN_PATH=.
for f in Corral3 CorralPatch3 CorralTail3 CorralTiles3 CorralFinite3 CorralUpper3 CorralEven3; do
  lean -o "$f.olean" "$f.lean"
done
lean -o CorralFull3.olean CorralFull3.lean
lean CorralSource3.lean
```

Uncompressed source Git blob hashes:

| Module | Git hash |
|---|---|
| Corral3.lean | 8ce06dc844b34af92ea908780d9ff0c2927e4492 |
| CorralPatch3.lean | 8f7ac030bea800e38cd932b99039733bb2c63c28 |
| CorralTail3.lean | ddcae908e6d548913cffb5d4dd47cf342b7f97e6 |
| CorralTiles3.lean | 1a2858f2aceb3260d57c914a6d811bfda7508a17 |
| CorralFinite3.lean | b3a33c807aedfc6b44ee6b678ec82282ab63caf4 |
| CorralUpper3.lean | 339cc5ca3c9449ae2ffad6b96abf1f017927383b |
| CorralEven3.lean | af3da05270210ee597a3262a5767de53aac808d7 |
| CorralFull3.lean | 36e218bbd3cf05cf1d7b33d6d98ede14a690b90a |

First three gzip Git hashes: 352b0d3be8870f8826e9d6428fc8c66adca0e080, 18c3076588a533c49a077ba349da5d232b7c3938, e030a3addf1f1aff0811bacea3c737dc7da10337.

## Contents and proof obligations discharged

- Corral3: generic graceful paths, four affine families, actual vertex and difference permutations and required prefix.
- CorralPatch3: five literal patch words and joint tables, exact two/three-row block permutations, arbitrary schedule via induction, residue-level modular injectivity, translated tail grid, global prefix-list Nodup and row permutations under explicit tail assumptions.
- CorralTail3: recursive folded terrace path with literal forward and reverse modular widths, exact prefix residues, exact full width permutation from graceful differences, disjoint low/high vertex lists, removal of every tail assumption. Theorem optimal_odd_large for q=9,10 and all q>=12.
- CorralFinite3: eleven literal exceptions h=1,2,3,5,7,9,11,13,15,17,23. A proved bit-mask checker establishes joint Nodup with kernel reduction (not native_decide); every row width permutation checked using List.isPerm_iff.
- CorralTiles3: exact scan concatenation, list-permutation transposition and disjoint slab assembly, yielding the stronger skew-fence property (all actual prefixes below W and initial slots permute 0..h-1).
- CorralUpper3: one rotation tile, width and joint partitions and slot rotations, plus a proved extension by appending successive mono-brick fences. Theorem above_optimal for every positive h and n>=2h.
- CorralEven3: literal A and reflected B tiles, endpoint conjugacy, all local prefix coordinates, exact AB orbit partition by parity, all row widths, slab assembly. Theorem optimal_even for all h=2m, m>=2.
- CorralFull3: case-complete original statement for every positive h and n>=2h-1, and independent counting converse.
- CorralSource3 (plain Lean source): exact source predicate with normalized shifts and ending prefix joints, row-wise permutation of ending and starting cyclic residues via the proved row sum, normalization preserves starting residues. `source_conjecture1_iff` is the strongest final theorem, with the same standard axioms.

This certificate is not an external publication or priority clearance. It is an independent strengthening of the evidence for the existing verified corral C1 record, not another original problem.
