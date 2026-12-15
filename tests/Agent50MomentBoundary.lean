import Lean

namespace Agent50MomentBoundary

def moments (xs : List Nat) : Nat × Nat :=
  let p := xs.foldl (fun a x => a + x^6) 0
  let n := xs.foldl (fun a x => a + x^29) 0
  (p, n)

def momentBound (xs : List Nat) : Prop :=
  let (p, n) := moments xs
  p^29 ≤ xs.length^23 * n^6

theorem six_equal_tiers : momentBound [37, 37, 37, 37, 37, 37] := by
  unfold momentBound moments
  decide

theorem six_skew_tiers : momentBound [1, 2, 3, 4, 5, 6] := by
  unfold momentBound moments
  decide

theorem eight_skew_tiers : momentBound [1, 1, 1, 1, 1, 1, 1, 100] := by
  unfold momentBound moments
  decide

theorem sixteen_skew_tiers : momentBound ([1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 100] : List Nat) := by
  unfold momentBound moments
  decide

theorem sixtyfour_skew_tiers : momentBound (List.replicate 63 1 ++ [10000]) := by
  unfold momentBound moments
  decide

end Agent50MomentBoundary
