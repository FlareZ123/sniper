import Std

namespace SevaCover110

theorem pair_split (x y : Rat) :
  2 * (x^2 + y^2) = (x+y)^2 + (x-y)^2 := by grind

theorem pair_mass_penalty (p n : Rat) :
  (p+n)^2 = (p-n)^2 + 4*p*n := by grind

theorem diagonal_dominance_step (w x y : Int) (hw : 0 ≤ w) :
  2*w*x*y ≤ w*(x^2+y^2) := by
  have hsq : 0 ≤ (x-y)^2 := Int.sq_nonneg _
  have h : 0 ≤ w*(x-y)^2 := Int.mul_nonneg hw hsq
  grind

theorem row_margins :
  (11: Int)*1000000000 < 10*1161156313 ∧
  (11: Int)*1000000000 < 10*1135153701 ∧
  (11: Int)*250000000 < 10*1115859961 ∧
  (11: Int)*1000000000 < 10*3409612967 ∧
  (11: Int)*200000000 < 10*932596127 ∧
  (11: Int)*500000000 < 10*1712209373 := by decide

theorem perturbation_bound :
  ((142560:Int)+6*144)*3*10 < 100000000 := by decide

end SevaCover110
#print axioms SevaCover110.pair_split
#print axioms SevaCover110.pair_mass_penalty
#print axioms SevaCover110.diagonal_dominance_step
#print axioms SevaCover110.row_margins
#print axioms SevaCover110.perturbation_bound
