import Std
namespace Radical46
theorem polarization (a b c d : Int) : (a+b)*(c+d)-(a-b)*(c-d)=2*(a*d+b*c) := by grind
theorem square_norm_bound (a b : Int) : (a+b)*(a+b)+(a-b)*(a-b)=2*(a*a+b*b) := by grind
theorem pole_gap (a q r s : Nat) (ha : 0 < a) (hq : 0 < q) (hrs : r < s) :
  r*(a+q)+q < s*(a+q)+q := by
  have h := Nat.mul_lt_mul_of_pos_right hrs (show 0 < a+q by omega)
  omega
theorem degree_gap (D r s : Nat) (hD : 0 < D) (hrs : r < s) : r*D < s*D :=
  Nat.mul_lt_mul_of_pos_right hrs hD
theorem degree_coefficient (m r D q : Nat) (hm : 0 < m) (hq : 0 < q) :
  0 < m*q+r*D := by
  have h := Nat.mul_pos hm hq
  omega
theorem exponent_nonzero (D q : Int) (h : D ≠ q) : q-D ≠ 0 := by omega
theorem circle_zero_budget (q a b : Nat) (hq : 0 < q) (ha : q <= a) (hb : q <= b) (h : a+b <= 2*q) :
  a=q ∧ b=q := by omega
theorem exact_max_degree (d q : Nat) (h1 : d <= q) (h2 : q <= d) : d=q := by omega
#print axioms polarization
#print axioms square_norm_bound
#print axioms pole_gap
#print axioms degree_gap
#print axioms degree_coefficient
#print axioms exponent_nonzero
#print axioms circle_zero_budget
#print axioms exact_max_degree
end Radical46
