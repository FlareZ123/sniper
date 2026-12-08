import Std
namespace MixedSkew107

-- Positive-denominator clearing of the strict numerical budgets.
theorem rare_budgets :
    (1 + 18 : Nat) < 20 ∧
    201 < 270 ∧
    16 * 218 < 16 * 219 := by decide

theorem two_slice_budget : (2 : Nat)*16*100 < 16*201 := by decide

theorem ideal_cost_algebra (r : Rat) :
    (15*r-1)/16+(1+r)/16=r ∧
    15*((1+r)/16)=1+(15*r-1)/16 := by
  constructor <;> grind

theorem pair_identity (x y : Rat) :
    ((x+y)^6+(x-y)^6)/2=x^6+15*x^4*y^2+15*x^2*y^4+y^6 := by grind

theorem centered_fourth (y e m : Rat) :
    (y+e*m)^4=y^4+4*y^3*e*m+6*y^2*e^2*m^2+4*y*e^3*m^3+e^4*m^4 := by grind

theorem centered_second (y e m : Rat) :
    (y+e*m)^2=y^2+2*y*e*m+e^2*m^2 := by grind

theorem centered_sixth (y e m : Rat) :
    (y+e*m)^6=y^6+6*y^5*e*m+15*y^4*e^2*m^2+20*y^3*e^3*m^3+
      15*y^2*e^4*m^4+6*y*e^5*m^5+e^6*m^6 := by grind

#print axioms rare_budgets
#print axioms two_slice_budget
#print axioms ideal_cost_algebra
#print axioms pair_identity
#print axioms centered_fourth
#print axioms centered_second
#print axioms centered_sixth
end MixedSkew107
