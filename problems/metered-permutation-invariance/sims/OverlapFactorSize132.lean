import Lean

/-!
# Finite kernel checks for overlap local-state cardinalities

The general counting argument is recorded in
`workplace/agent31-asymmetric-overlap.md`. This file independently checks
the resulting formula against the canonical age-projection encoding for all
`b <= 6`, `K <= 3`, and `O <= 2` with `O <= K`.

This is a finite implementation audit, not a formal proof of the general
combinatorial identity or of the n=18 rate comparison.
-/

open List

def falling (n r : Nat) : Nat :=
  (List.range r).foldl (fun acc i => acc * (n - i)) 1

def localClasses (b K O : Nat) : Nat :=
  let k := min b K
  let o := min b O
  (List.range (min k o + 1)).foldl
    (fun s a => s + Nat.choose k a * falling o a *
      falling (b - o) (k - a) * falling (b - k) (o - a)) 0

def insertAll (a : Nat) : List Nat → List (List Nat)
  | [] => [[a]]
  | x :: xs => (a :: x :: xs) :: (insertAll a xs).map (fun ys => x :: ys)

def permutations : List Nat → List (List Nat)
  | [] => [[]]
  | x :: xs => (permutations xs).flatMap (insertAll x)

def canonical (K O : Nat) (p : List Nat) : List (Option Nat) × List Nat :=
  let k := min p.length K
  let o := min p.length O
  let near := (p.take k).map (fun age => if age < o then some age else none)
  let oldestOutside := (List.range o).filterMap (fun age =>
    let pos := p.idxOf age
    if pos >= k then some (pos - k) else none)
  (near, oldestOutside)

def canonicalPatterns (b K O : Nat) : List (List (Option Nat) × List Nat) :=
  ((permutations (List.range b)).map (canonical K O)).eraseDups

def bruteClasses (b K O : Nat) : Nat :=
  (canonicalPatterns b K O).length

theorem factor_formula_b5_k3_o2 :
    localClasses 5 3 2 = bruteClasses 5 3 2 := by decide

theorem factor_formula_b6_k3_o2 :
    localClasses 6 3 2 = bruteClasses 6 3 2 := by decide

theorem factor_formula_b6_k2_o1 :
    localClasses 6 2 1 = bruteClasses 6 2 1 := by decide

theorem factor_formula_b4_k3_o2 :
    localClasses 4 3 2 = bruteClasses 4 3 2 := by decide

theorem factor_formula_small :
    ∀ b : Fin 7, ∀ K : Fin 4, ∀ O : Fin 3,
      O.val ≤ K.val →
        localClasses b.val K.val O.val = bruteClasses b.val K.val O.val := by
  decide


theorem factor_refinement_gap_b4 :
    localClasses 4 3 2 - localClasses 4 2 1 >= 4 * (4 - 3)^3 + 2 * (4 - 3) := by decide
theorem factor_refinement_gap_b5 :
    localClasses 5 3 2 - localClasses 5 2 1 >= 4 * (5 - 3)^3 + 2 * (5 - 3) := by decide
theorem factor_refinement_gap_b6 :
    localClasses 6 3 2 - localClasses 6 2 1 >= 4 * (6 - 3)^3 + 2 * (6 - 3) := by decide
