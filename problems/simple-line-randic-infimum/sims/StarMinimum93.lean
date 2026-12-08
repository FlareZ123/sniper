import Std
/-! Arithmetic certificates for the generalized weighted neighborhood proof.
The graph, stability, tuple-cover and finite-size arguments are analytic. -/
namespace StarMinimum93
set_option maxHeartbeats 2000000

private theorem sq_nn (x : Rat) : 0 ≤ x^2 := by
  by_cases hx : 0 ≤ x
  · exact Rat.pow_nonneg hx
  · have h : 0 ≤ -x := by grind
    have h2 : 0 ≤ (-x)^2 := Rat.pow_nonneg h
    grind

private theorem mul_nn (a b : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a*b :=
  Rat.mul_nonneg ha hb

theorem constant_square (t d k a x tau : Rat) :
  tau*((d+k*a)*x-1)-(d+k*a^2)*x^2/2+(t-k)*tau^2/2 =
  (t+d)*tau^2/2-tau-d*(tau-x)^2/2-k*(tau-a*x)^2/2 := by grind

theorem small_degree (d j : Rat) (hd : 0 < d) (hj : 1 ≤ j) (hjd : j ≤ d) :
  d*(j+1)^2 < 2*j*(d+1)^2 := by
  have h1 : 0 ≤ j+1 := by grind
  have h2 := mul_nn (j+1) (2*j-(j+1)) h1 (by grind)
  have h3 := mul_nn (2*j) (d-j) (by grind) (by grind)
  have h4 : 0 ≤ 2*j*(d+1)-(j+1)^2 := by grind
  have h5 := mul_nn d (2*j*(d+1)-(j+1)^2) (Rat.le_of_lt hd) h4
  have h6 := Rat.mul_pos (show 0 < 2*j by grind) (show 0 < d+1 by grind)
  grind

theorem high_first (t : Rat) (ht : 2 < t) :
  0 < 2*(t-1)*(t+1)-t*(2*t-1) := by grind

theorem low_pair (s : Rat) : (2*s+1)^2-4*s*(s+1)=1 := by grind

theorem first_transition (d t : Rat) (h : d ≤ 2*t-1) :
  2*t*d ≤ (2*t-1)*(d+1) := by grind

theorem middle_transition (d t : Rat) (h : 2*t ≤ d) :
  (2*t-1)*(d+1) ≤ 2*t*d := by grind

theorem middle_diag (d t : Rat) (hd : 0 < d) (ht : 1 ≤ t) (h : 2*t ≤ d) :
  (d+t)*(2*t-1)^2 < 6*t^2*d := by
  have h1 : 0 < 4*t^2-(2*t-1)^2 := by grind
  have h2 : 0 < (d+t)*(4*t^2-(2*t-1)^2) := Rat.mul_pos (by grind) h1
  have h3 := mul_nn (d-2*t) (2*t^2) (by grind) (by grind [sq_nn t])
  grind


theorem large_degree (d t : Rat) (h : t*(2*t-1) < 4*d) :
  0 < 4*d-t*(2*t-1) := by grind

theorem critical_coefficient (d t : Rat) (ht : 4 ≤ t) (h : t+1 ≤ d) :
  0 ≤ (t-2)*(d+1)-t*(t-1) := by
  have h1 := mul_nn (t-2) (d-t-1) (by grind) (by grind)
  grind

theorem degree_square (d k s U : Rat) :
  (d+k)*(d*(s-U)^2+k*s^2)-d*k*U^2 = ((d+k)*s-d*U)^2 := by
  -- This identity uses the coefficients before dividing by 2dk(d+k).
  grind

theorem critical_four : (2:Rat)/175-1/150=1/210 := by grind

theorem critical_four_reserve : 0 < (3:Rat)/4*(2/175)-1/150 := by grind


theorem partition_square (k a s : Rat) (hk : k ≠ 0) (hk1 : k-1 ≠ 0) :
  (k-1)*s^2/(2*k)-((k-2)*a^2/(2*(k-1))+a*(s-a)) =
    k*(a-(k-1)*s/k)^2/(2*(k-1)) := by grind

#print axioms constant_square
#print axioms small_degree
#print axioms high_first
#print axioms low_pair
#print axioms first_transition
#print axioms middle_transition
#print axioms middle_diag
#print axioms large_degree
#print axioms critical_coefficient
#print axioms degree_square
#print axioms critical_four
#print axioms critical_four_reserve
#print axioms partition_square
end StarMinimum93
