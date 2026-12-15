import Lean

namespace RowCoreFlux77

/-- The final linear endpoint reserve is exactly sufficient to write an integer
    constant as a sum of `a` endpoint shifts in `{0,K}`. -/
theorem endpoint_linear_lift (a c K : Nat) (hK : 0 < K) (hc : c ≤ K * a) :
    ∃ q r : Nat, c = K*q + r ∧ r < K ∧ q + (if r = 0 then 0 else 1) ≤ a := by
  refine ⟨c / K, c % K, ?_⟩
  have hdiv : c = K * (c / K) + c % K := by
    have h := Nat.mod_add_div c K
    omega
  have hmod := Nat.mod_lt c hK
  have hqle : K * (c / K) ≤ c := Nat.mul_div_le c K
  have hq : c / K ≤ a := Nat.le_of_mul_le_mul_left (Nat.le_trans hqle hc) hK
  constructor
  · omega
  constructor
  · exact hmod
  · by_cases hz : c % K = 0
    · simp [hz]
      exact hq
    · have hp : 0 < c % K := Nat.pos_of_ne_zero hz
      simp [hz]
      have hlt : K * (c / K) < c := by
        calc
          K * (c / K) < K * (c / K) + c % K := Nat.lt_add_of_pos_right hp
          _ = c := by omega
      have hlt' : K * (c / K) < K * a := Nat.lt_of_lt_of_le hlt hc
      exact Nat.succ_le_of_lt (Nat.lt_of_mul_lt_mul_left hlt')

/-- The signed unit-residue repair by the adjacent pair `(k-1,k+1)`. -/
theorem adjacent_pair_repairs_negative_residue (k : Int) :
    ((k - 1) - k) * ((k + 1) - k) = -1 ∧
    (k - 1) + (k + 1) - k = k := by
  omega

/-- Two copies of the upper adjacent shift repair a positive unit residue. -/
theorem double_upper_repairs_positive_residue (k : Int) :
    ((k + 1) - k) * ((k + 1) - k) = 1 ∧
    (k + 1) + (k + 1) - k = k + 2 := by
  omega

/-- At the upper boundary, two copies of the lower adjacent shift are valid. -/
theorem double_lower_repairs_positive_residue (k : Int) :
    ((k - 1) - k) * ((k - 1) - k) = 1 ∧
    (k - 1) + (k - 1) - k = k - 2 := by
  omega

end RowCoreFlux77
