import Lean

namespace AdaptiveContractionAgent50

def moments (xs : List Nat) : Nat × Nat × Nat :=
  let p1 := xs.foldl (fun a x => a + x) 0
  let p2 := xs.foldl (fun a x => a + x^2) 0
  let n := xs.foldl (fun a x => a + x^9) 0
  (p1, p2, n)

def momentBounds (xs : List Nat) : Prop :=
  let (p1, p2, n) := moments xs
  p1^2 ≤ xs.length * p2 ∧
  p2^9 ≤ xs.length^7 * n^2

-- Exact kernel-checked instances; the general inequalities are Cauchy
-- and the power-mean/Hölder inequality proved in the manuscript.
theorem profile_1_2 : momentBounds [1, 2] := by
  unfold momentBounds moments
  decide

theorem profile_1_2_3 : momentBounds [1, 2, 3] := by
  unfold momentBounds moments
  decide

theorem profile_1_3_7 : momentBounds [1, 3, 7] := by
  unfold momentBounds moments
  decide

theorem profile_2_5_11_17 : momentBounds [2, 5, 11, 17] := by
  unfold momentBounds moments
  decide

theorem profile_1_1_1_1_1 : momentBounds [1, 1, 1, 1, 1] := by
  unfold momentBounds moments
  decide

theorem profile_skew_1_1_1_100 : momentBounds [1, 1, 1, 100] := by
  unfold momentBounds moments
  decide

end AdaptiveContractionAgent50
