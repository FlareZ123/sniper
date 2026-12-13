import Std
namespace LinearBoundaryGraph42

-- All denominators suppressed; C>1, alpha=(3C²-1)/(2C³).
theorem alpha_above_inv (C : Rat) (hC : 1 < C) : 2*C^2 < 3*C^2-1 := by
  have h : 0 < (C-1)*(C+1) := Rat.mul_pos (by grind) (by grind)
  grind

theorem alpha_below_one (C : Rat) (hC : 1 < C) : 3*C^2-1 < 2*C^3 := by
  have h : 0 < (C-1)^2*(2*C+1) := Rat.mul_pos (Rat.pow_pos (by grind : 0 < C-1)) (by grind)
  grind

-- f(d)=1+(1-u)*(2C²-2), u=2^(1-d); f(d+1)=1+(1-u/2)*(2C²-2).
theorem degree_ratio (C u : Rat) (hC : 1 ≤ C) (_hu0 : 0 ≤ u) (hu1 : u ≤ 1/2) :
  1+(1-u/2)*(2*C^2-2) ≤ C*(1+(1-u)*(2*C^2-2)) := by
  have hp := Rat.mul_nonneg (Rat.pow_nonneg (n := 2) (by grind : 0 ≤ C-1)) (by grind : 0 ≤ 2*C+1)
  have hq := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (by grind : 0 ≤ C-1) (by grind : 0 ≤ 1-2*u)) (by grind : 0 ≤ C+1)) (by grind : 0 ≤ 2*C-1)
  grind

-- The root-block correction converts the conditional rank moment to f(d+1).
theorem root_block_factor (C u : Rat) :
  C^2*u+(2*C^2-1)*(1-u) = 1+(1-u/2)*(2*C^2-2) := by grind

-- 1/C+alpha/C <= alpha+1/C² after clearing 2C^4.
theorem mixed_leaves (C : Rat) (hC : 1 ≤ C) :
  2*C^3+(3*C^2-1) ≤ C*(3*C^2-1)+2*C^2 := by
  have h : 0 ≤ (C-1)^2*(C+1) := Rat.mul_nonneg (Rat.pow_nonneg (by grind : 0 ≤ C-1)) (by grind)
  grind

-- M0*(alpha+1/C²)/2 = gamma, after clearing denominators.
theorem profile_to_gamma (C : Rat) :
  (3*C^2-1)+2*C = (3*C-1)*(C+1) := by grind

#print axioms alpha_above_inv
#print axioms alpha_below_one
#print axioms degree_ratio
#print axioms root_block_factor
#print axioms mixed_leaves
#print axioms profile_to_gamma
end LinearBoundaryGraph42
