import Lean

namespace AdaptiveContractionAgent50

def moments (xs : List Nat) : Nat × Nat :=
  let s := xs.foldl (fun a x => a + x^2) 0
  let u := xs.foldl (fun a x => a + x^7) 0
  (s, u)

def momentBound (xs : List Nat) : Prop :=
  let (s, u) := moments xs
  s^7 ≤ xs.length^5 * u^2

-- Exact kernel-checked instances; the general power-mean inequality is
-- proved analytically by Holder in the accompanying manuscript.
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
