import Std

namespace ScherbakAThree39

-- Exact finite residual after b < 24*3^2 and c*(b-3) < 5*b*(b-1).
def lastC (b : Nat) : Nat := (5*b*(b-1)-1)/(b-3)
def rowCount (b : Nat) : Nat := lastC b-b
def pairCount : Nat := ((List.range 212).map (fun i => rowCount (i+4))).sum
set_option maxRecDepth 10000 in
theorem exact_pair_count : pairCount = 95079 := by decide

set_option maxRecDepth 10000 in
theorem largest_last_index : ((List.range 212).map (fun i => lastC (i+4))).foldl max 0 = 1085 := by decide

-- Relate the strict integer cutoff to the quotient used by the count.
theorem strict_cutoff_iff (b c : Nat) (hb : 4 ≤ b) :
    c*(b-3) < 5*b*(b-1) ↔ c ≤ lastC b := by
  have hpos : 0 < b-3 := by omega
  have hp : 0 < 5*b*(b-1) := by
    have hb0 : 0 < b := by omega
    have hb1 : 0 < b-1 := by omega
    exact Nat.mul_pos (Nat.mul_pos (by decide) hb0) hb1
  unfold lastC
  rw [Nat.le_div_iff_mul_le hpos]
  omega

-- In the d=-1 specialization the coefficient of z in all three F_m
-- is equal. The quadratic coefficients differ by index gaps times a
-- common factor. These identities are the cleared algebra of the lift.
theorem quadratic_difference (a b k e x y : Rat)
    (hx : k*x = a*e) (hy : k*y = b*e) :
    k*(y-x) = (b-a)*e := by grind

theorem cancel_two_gap_quadratics (a b c k e x y z : Rat)
    (hx : k*x = a*e) (hy : k*y = b*e) (hz : k*z = c*e) :
    k*((c-b)*(y-x)-(b-a)*(z-y)) = 0 := by grind

-- Valuation comparison for a double-root cluster with unit quadratic
-- and a constant of valuation s. The analytic/p-adic bridge is not
-- formalized; these are the exact ordered arithmetic inequalities.
theorem quadratic_lower_term (s v : Rat) (hv : 0 < v) : s < s+v := by grind

theorem higher_than_quadratic (v j : Rat) (hv : 0 < v) (hj : 3 ≤ j) : 2*v < j*v := by
  have h := Rat.mul_le_mul_of_nonneg_right hj (by grind : 0 ≤ v)
  grind

theorem higher_after_cancel (s v j : Rat) (hv : 0 < v)
    (hs : s = 2*v) (hj : 3 ≤ j) : s < j*v := by
  rw [hs]
  exact higher_than_quadratic v j hv hj

theorem positive_order_perturbation (s v j : Rat) (hv : 0 < v) (hj : 1 ≤ j) :
    s < s+j*v := by
  have h := Rat.mul_le_mul_of_nonneg_right hj (by grind : 0 ≤ v)
  grind

-- A degree bound of one suffices for a conjugation-paired gcd.
theorem even_degree_bound (k : Nat) (h : 2*k ≤ 1) : k = 0 := by omega

#print axioms exact_pair_count
#print axioms largest_last_index
#print axioms strict_cutoff_iff
#print axioms quadratic_difference
#print axioms cancel_two_gap_quadratics
#print axioms quadratic_lower_term
#print axioms higher_than_quadratic
#print axioms higher_after_cancel
#print axioms positive_order_perturbation
#print axioms even_degree_bound

end ScherbakAThree39
