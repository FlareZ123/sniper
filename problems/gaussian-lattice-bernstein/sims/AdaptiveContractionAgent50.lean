import Lean

namespace AdaptiveContractionAgent50

def moments (xs : List Nat) : Nat × Nat :=
  let p := xs.foldl (fun a x => a + x^6) 0
  let n := xs.foldl (fun a x => a + x^29) 0
  (p, n)

def momentBound (xs : List Nat) : Prop :=
  let (p, n) := moments xs
  p^29 ≤ xs.length^23 * n^6

theorem profile_1_2 : momentBound [1, 2] := by
  unfold momentBound moments
  decide

theorem profile_1_2_3 : momentBound [1, 2, 3] := by
  unfold momentBound moments
  decide

theorem profile_1_3_7 : momentBound [1, 3, 7] := by
  unfold momentBound moments
  decide

theorem profile_2_5_11_17 : momentBound [2, 5, 11, 17] := by
  unfold momentBound moments
  decide

theorem profile_1_1_1_1_1 : momentBound [1, 1, 1, 1, 1] := by
  unfold momentBound moments
  decide

theorem profile_skew_1_1_1_100 : momentBound [1, 1, 1, 100] := by
  unfold momentBound moments
  decide

end AdaptiveContractionAgent50
