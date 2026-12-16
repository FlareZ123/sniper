import Std

namespace MedialGlobalCharge65

-- x0 = 4347/2000, D0 = x0^2 = 18896409/4000000.
def a : Nat := 4347
def b : Nat := 2000
def c : Nat := a*b+8*b*b-2*a*a

theorem x_above_two : 2*b < a := by decide +kernel
theorem heavy_mass_positive : 2*a*a < a*b+8*b*b := by decide +kernel
theorem d0_exact : a*a = 18896409 ∧ b*b = 4000000 := by decide +kernel
--  [4/x0^2 * (1-2*x0+8/x0)]^2 > 1-2/x0, cross multiplied.
theorem strict_charge_gap : 16*b*b*c*c > (a-2*b)*a^5 := by decide +kernel

#print axioms x_above_two
#print axioms heavy_mass_positive
#print axioms d0_exact
#print axioms strict_charge_gap

end MedialGlobalCharge65
