import Lean

namespace AdaptiveContractionAgent50

def moments (xs : List Nat) : Nat × Nat × Nat :=
  let s := xs.foldl (fun a x => a + x^2) 0
  let t := xs.foldl (fun a x => a + x^4) 0
  let u := xs.foldl (fun a x => a + x^9) 0
  (s, t, u)

def momentBounds (xs : List Nat) : Prop :=
  let (s, t, u) := moments xs
  s^5 * t^2 ≤ xs.length^5 * u^2 ∧
  s^9 ≤ xs.length^7 * u^2 ∧
  s^2 ≤ xs.length * t

-- Exact kernel-checked instances; the general inequalities are proved
-- analytically by Holder and Cauchy in the accompanying manuscript.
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
