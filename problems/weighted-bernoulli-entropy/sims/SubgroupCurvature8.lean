import Std

namespace SubgroupCurvature8

-- Algebraic obligations only; the entropy and Fourier analysis is in the manuscript.
theorem young_identity (w l v : Rat) :
    w*w*l*l + 16*v*v - 8*w*l*v = (w*l-4*v)*(w*l-4*v) := by grind

theorem square_factor (c d t : Rat) :
    2*(2*d)*(c+d*t*t) - (2*d*t)*(2*d*t) = 4*d*c := by grind

theorem second_log_factor (c d t : Rat) (hc : 0 <= c) (hd : 0 <= d) :
    (2*d*t)*(2*d*t) <= 2*(2*d)*(c+d*t*t) := by
  have h : 0 <= d*c := Rat.mul_nonneg hd hc
  grind

theorem product_score (l1 l2 s1 s2 : Rat) (h1 : l1*l1 <= 2*s1)
    (h2 : l2*l2 <= 2*s2) (h : 0 <= l1*l2) :
    (l1+l2)*(l1+l2) <= 2*(s1+s2+2*l1*l2) := by grind

theorem pure_power_score (a : Nat) (ha : 1 <= a) :
    2*a*a <= (2*a)*(2*a-1) := by
  exact Nat.mul_le_mul_left (2*a) (by omega)

theorem small_bias_quadratic (l : Rat) (h : 8 <= l) :
    l*l/2 <= l*l-4*l := by
  have h' : 0 <= l*(l-8) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem conditional_small_bias_constants :
    (1+8+8+12 : Nat) = 29 ∧ 4*5^2+29=129 ∧ 4*129=516 ∧
    16+16+6=38 ∧ 4+2=6 ∧ 6^2=36 := by decide

theorem conditional_near_fair_constants :
    (1+12+4 : Nat)=17 ∧ 2+6=8 ∧ 4+24+18+34=80 := by decide

theorem scaled_score_identity (k x p : Rat) :
    (k-x)*(k-x)-k*(1-p)*(1-p)-(x-k*p)*p
      = k*(k-1)-2*(x-p)*k+x*(x-p) := by grind

theorem cycle_difference (a b : Rat) :
    ((a+b)/2)*((a+b)/2)-a*b=(a-b)*(a-b)/4 := by grind

theorem endpoint_constants :
    (1-3*(1/8)-(2/3)*(1/8)^2 : Rat)>1/2 ∧
    (8/7 : Rat)^2<2 ∧ (8/7 : Rat)/2<2/3 := by grind

theorem poisson_stability_constants :
    (44 : Rat)/(1000*1000)+21/1000<1/2 ∧ 44<7*7 := by grind

#print axioms young_identity
#print axioms square_factor
#print axioms second_log_factor
#print axioms product_score
#print axioms pure_power_score
#print axioms small_bias_quadratic
#print axioms conditional_small_bias_constants
#print axioms conditional_near_fair_constants
#print axioms scaled_score_identity
#print axioms cycle_difference
#print axioms endpoint_constants
#print axioms poisson_stability_constants

end SubgroupCurvature8
