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

/-- Integer-scale half of the normalized cutoff barrier: for x >= 1,
the growing cap term x^p is already at least one. -/
theorem integer_power_lower_bound (x p : Nat) (hx : 1 ≤ x) : 1 ≤ x^p := by
  induction p with
  | zero => simp
  | succ p ih =>
    calc
      1 = 1 * 1 := by rfl
      _ ≤ x * x^p := Nat.mul_le_mul hx ih
      _ = x^(p+1) := by simp [Nat.pow_succ, Nat.mul_comm]

end AdaptiveContractionAgent50
