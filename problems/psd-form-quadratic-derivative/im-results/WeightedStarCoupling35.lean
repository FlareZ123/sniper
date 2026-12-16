import Std
namespace WeightedStarCoupling35
theorem central_reserve : (15 : Rat)-(1-8+20+25/18)=11/18 := by decide +kernel
theorem epsilon_reserve : (11/18 : Rat)/21=11/378 := by decide +kernel
theorem pair_budget : (25/2 : Rat)/9=25/18 ∧ (11/18 : Rat)>0 := by decide +kernel
theorem ratio_box : (32 : Rat) < 120 ∧ (8 : Rat)^2*(1/16)/(1/8)=32 := by decide +kernel
#print axioms central_reserve
#print axioms epsilon_reserve
#print axioms pair_budget
#print axioms ratio_box
end WeightedStarCoupling35
