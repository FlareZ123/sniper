import Std

namespace HeightTransition53

-- The two numerators for g_i and f_i consecutive factorial ratios.
theorem shifted_ratio_f (t i : Int) :
    (2*t-i)*(2*t-i+1) =
      (4*t-2)*(t-i+1)+(i-1)*(i-2) := by grind
theorem shifted_ratio_g (t i : Int) :
    (2*t+i+1)*(2*t+i+2) =
      (4*(t+1)-2)*(t+i+1)+i*(i+1) := by grind

-- Exact variation of W_q after clearing denominators.
theorem denominator_step (t q : Int) :
    (t+1)*(t+q+2)-t*(t+q+1) = 2*t+q+2 := by grind

-- The normalized centered adjacent difference splits into two
-- ratio variations and a square. All denominators have been cleared.
theorem center_ratio_decomposition (f0 f1 g0 g1 : Int) :
    g1*g0 + f1*f0 - 2*f0*g0 =
      (g1-g0)*g0 + (f1-f0)*f0 + (f0-g0)*(f0-g0) := by grind

-- The one-step second difference separates first-ratio variation
-- and a nonnegative square (after multiplying by the old ratio).
theorem second_difference (u v : Int) :
    u*v - 2*v + 1 = (u-v)*v + (v-1)*(v-1) := by grind

-- Central-binomial adjacent comparison after positive denominators.
theorem binomial_gap (a b : Int) :
    (a+1)*(2*b-1) - b*(2*a+1) = b-a-1 := by grind
theorem center_gap (n : Int) :
    n*(2*n+1) - (n+1)*(2*n-1) = 1 := by grind

-- A sharp enough product bound for the uniform gap.
theorem denominator_bound (a b : Int) :
    (a+b+1)*(a+b+1) - 2*(a+1)*(2*b-1) =
      (a-b+1)*(a-b+1)+2*(a+1) := by grind

-- Tail exponential exponent increases with i, without division.
theorem tail_exponent_step (s i : Int) (hs : 0 < s) (hi : 1 ≤ i) :
    (i-1)*(i-1)*(s+i+1) < i*i*(s+i) := by
  have hid : i*i*(s+i)-(i-1)*(i-1)*(s+i+1) =
      (2*i-1)*s+i*i+i-1 := by grind
  have hp := Int.mul_pos (a := 2*i-1) (b := s) (by omega) hs
  have hsq := Int.mul_nonneg (a := i) (b := i) (by omega) (by omega)
  omega

-- For the weighted Cauchy inequality used in the tail bound.
theorem weighted_square (x y a b : Int) :
    (x*x*b+y*y*a)*(a+b) - (x+y)*(x+y)*a*b =
      (x*b-y*a)*(x*b-y*a) := by grind

#print axioms shifted_ratio_f
#print axioms shifted_ratio_g
#print axioms denominator_step
#print axioms center_ratio_decomposition
#print axioms second_difference
#print axioms binomial_gap
#print axioms center_gap
#print axioms denominator_bound
#print axioms tail_exponent_step
#print axioms weighted_square

end HeightTransition53
