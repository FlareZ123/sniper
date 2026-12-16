import Lean

/- Arithmetic obligations from the two-minority obstruction.
The combinatorial descent and counting proof are in the accompanying manuscript.
These are exact integer lemmas, not a formalization of finite groups. -/

theorem root_identity (k u : Int)
    (h : (u - 1) * (k + u + 1) = (u + 1) * (k + 1)) :
    u*u = 2*k + u + 2 := by
  grind

theorem period_ratio (m k l : Int)
    (hm : m > 2*k+1) (hl : l > 0) :
    (m-k-l)*(k+1) > (m-k)*(k+1-l) := by
  have hp : l*(m-2*k-1) > 0 := Int.mul_pos hl (by omega)
  grind

theorem square_parameters (k u : Int) (hk : k >= 1)
    (h : u*u = 2*k+u+2) (hu : u >= 0) :
    u >= 3 ∧ k >= u-1 := by
  have h3 : u >= 3 := by
    by_cases hn : u >= 3
    · exact hn
    · have hcases : u=0 ∨ u=1 ∨ u=2 := by omega
      rcases hcases with h0 | h1 | h2
      · simp [h0] at h; omega
      · simp [h1] at h; omega
      · simp [h2] at h; omega
  refine ⟨h3, ?_⟩
  have hp : (u-3)*u >= 0 := Int.mul_nonneg (by omega) (by omega)
  grind

theorem double_count_contradiction (u q c d : Int)
    (hu : u > 0) (hd : d > 0) (hq : u*q = 2*c)
    (hc : c >= u*d) (hqd : q <= d) : False := by
  have hp : u*q <= u*d := Int.mul_le_mul_of_nonneg_left hqd (by omega)
  have hp' : u*d > 0 := Int.mul_pos hu hd
  omega

#print axioms root_identity
#print axioms period_ratio
#print axioms square_parameters
#print axioms double_count_contradiction
