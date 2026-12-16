import Std

/- Arithmetic cores for the face-Hessian stabilization theorem.
   Witness counting, normalization and graph geometry remain analytic. -/
theorem affine_witness_contradiction (L R deficit : Int)
    (hdef : 0 < deficit) (hl : R ≤ L) (hr : L ≤ R-deficit) : False := by omega

theorem quotient_support_two_values (K D r n : Int)
    (hD : 2 ≤ D) (hr : D-2 < r)
    (hlo : r*D ≤ n)
    (small : K ≤ D-1 → n ≤ r*D-r+D-2)
    (large : D+2 ≤ K → r*(D+1) < n)
    (hhi : n < r*(D+1)) : K=D ∨ K=D+1 := by
  by_cases hk : K ≤ D-1
  · have := small hk
    omega
  by_cases hk2 : D+2 ≤ K
  · have := large hk2
    omega
  omega

theorem stabilization_endpoint_factor_positive (D : Int) (hD : 2 ≤ D) :
    0 < (D-1)*(D*(D^2-4)+D^2-2) := by
  have hD0 : 0 ≤ D := by omega
  have hs : (2:Int)*2 ≤ D*D := Int.mul_le_mul hD hD (by decide) hD0
  have hpow : D^2 = D*D := by simp [Int.pow_succ]
  rw [← hpow] at hs
  have hp := Int.mul_nonneg hD0 (show 0 ≤ D^2-4 by omega)
  exact Int.mul_pos (by omega) (by omega)

theorem stabilizing_ratio_small_cases :
    (2:Int) < 3 ∧ 3*8^2+3*3^2*8+3^3 < 8^3 ∧
    4*15^3+6*4^2*15^2+4*4^3*15+4^4 < 15^4 := by decide

theorem stabilizing_ratio_large_case :
    (5:Int)*47+36*24 < 24*47 := by decide

theorem coefficient_majorant_strict_gap (L : Int) (hL : 2 ≤ L) :
    (L-2)*L < (L-1)*(L-1) := by
  rw [Int.sub_mul, Int.mul_sub, Int.sub_mul]
  simp
  omega

#print axioms affine_witness_contradiction
#print axioms quotient_support_two_values
#print axioms stabilization_endpoint_factor_positive
#print axioms stabilizing_ratio_small_cases
#print axioms stabilizing_ratio_large_case
#print axioms coefficient_majorant_strict_gap
