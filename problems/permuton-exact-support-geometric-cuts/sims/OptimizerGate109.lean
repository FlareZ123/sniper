import Std
namespace OptimizerGate109
-- Local conservation cancels the identity-return mode.
theorem rotation_balance (a b c : Nat) (h : a+b=c+b) : a=c := by omega
-- Integer common-denominator form of the strict winner inequality.
theorem mode1_strict (d x a b : Int) (hx : x < d) (hab : b < a) :
    x*a+(d-x)*b < d*a := by
  have hp : 0 < (d-x)*(a-b) := Int.mul_pos (by omega) (by omega)
  grind

theorem mode2_strict (d x a b : Int) (hx : 0 < x) (hab : a < b) :
    x*a+(d-x)*b < d*b := by
  have hp : 0 < x*(b-a) := Int.mul_pos hx (by omega)
  grind

-- At a tie the aggregate weighted reward does not depend on the mixing weight.
theorem tie_reward (d x a : Int) : x*a+(d-x)*a=d*a := by grind

-- Saturation and nonnegative local optimality gaps.
theorem sum_gap (a b c d : Nat) (ha : a <= c) (hb : b <= d)
    (h : a+b=c+d) : a=c ∧ b=d := by omega

-- Uniform component residual is feasible after a small cycle allocation.
theorem residual_cycle (d m : Nat) (h : 2*m <= d) :
    m+(d-m)=d ∧ 2*(d-m)>=d := by omega
#print axioms rotation_balance
#print axioms mode1_strict
#print axioms mode2_strict
#print axioms tie_reward
#print axioms sum_gap
#print axioms residual_cycle
end OptimizerGate109
