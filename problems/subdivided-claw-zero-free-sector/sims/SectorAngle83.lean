import Std

namespace SectorAngle83

-- Exact cross-multiplied rational inequalities. alpha=37/40,
-- beta=alpha^2/728.  The analytic/graph bridges are in the manuscript.
-- No floating-point evaluation, native_decide, or extra axioms.
theorem cone_lower : 713 * 40 > (37 * 768 : Nat) := by decide
-- beta*(alpha - 1/16) > 1/1024; alpha - 1/16 = 69/80.
theorem small_activity_discriminant : 37^2 * 69 * 1024 > (40^2 * 728 * 80 : Nat) := by decide
-- 4*alpha^3*(49/192) > (4/5)^2.
theorem noncubic_amgm : 4 * 37^3 * 49 * 25 > (16 * 40^3 * 192 : Nat) := by decide
theorem cubic_large_transition : 37 * 7 * 5 > (4 * 40 * 8 : Nat) := by decide
theorem cubic_grandchild_stop : 37 * 8 * 5 > (4 * 40 * 9 : Nat) := by decide
theorem double_cubic_stop : 2 * 4^3 > (5^3 : Nat) := by decide
-- alpha^2*(25/192) > 1/9.
theorem nonmonic_stop : 37^2 * 25 * 9 > (40^2 * 192 : Nat) := by decide
theorem nonmonic_shallow : 9 * 40 < (10 * 37 : Nat) := by decide
-- alpha^2*(25/576) > 1/27.
theorem linear_branch_stop : 37^2 * 25 * 27 > (40^2 * 576 : Nat) := by decide
theorem local_mix : 3 * 40 < (2 * 2 * 37 : Nat) := by decide
theorem mixed_high_charge : 40 < (4 * 37 : Nat) := by decide
theorem mixed_low_charge : 4 * 40 + 9 * 2 * 37 < (3 * 4 * 2 * 37 : Nat) := by decide
theorem linear_mix_charge : 3 * 27 < (17 * 5 : Nat) := by decide
theorem entry_charge : 37 + 15 * 40 < (18 * 37 : Nat) := by decide
-- 13/4 + 36 + (3/5)*(10+10+9+18) + 2+17+(3/5)*18 < 98.
theorem global_gauge : 13*5+36*20+3*4*(10+10+9+18)+(2+17)*20+3*4*18 < (98*20 : Nat) := by decide
theorem marked_angle : 98*4+13 < (102*4 : Nat) := by decide
theorem small_angle : 3*(2*16-1) = (93 : Nat) := by decide
theorem induction_cone : (102+3)*4 < (800 : Nat) := by decide
-- Root angle = 31/20 < pi/2 (elementary analytic bound pi > 3.1).
theorem root_angle : 4*(1+3*(1+102))*20 = (31*800 : Nat) := by decide

#print axioms cone_lower
#print axioms small_activity_discriminant
#print axioms noncubic_amgm
#print axioms cubic_large_transition
#print axioms cubic_grandchild_stop
#print axioms double_cubic_stop
#print axioms nonmonic_stop
#print axioms nonmonic_shallow
#print axioms linear_branch_stop
#print axioms local_mix
#print axioms mixed_high_charge
#print axioms mixed_low_charge
#print axioms linear_mix_charge
#print axioms entry_charge
#print axioms global_gauge
#print axioms marked_angle
#print axioms small_angle
#print axioms induction_cone
#print axioms root_angle
end SectorAngle83
