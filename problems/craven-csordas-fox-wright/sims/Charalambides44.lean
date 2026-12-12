import Std

/-! Exact algebra and rational interval certificates for the
    Charalambides integer gamma-ratio proof. The analytic gamma, Fourier,
    canonical-product and Rouche arguments are proved in the manuscript. -/
namespace Charalambides44

-- Clearing the three positive denominators in the coth-series estimate.
theorem kernel_numerator (v : Rat) :
    6*(v+4)*(v+25)*(v+1) -
      5*(12*(v+25)*(v+1)-10*(v+4)*(v+1)-2*(v+4)*(v+25)) =
    6*(v^3+30*v^2-41*v+50) := by
  grind

theorem kernel_positive (v : Rat) (h : 0 ≤ v) :
    0 < 6*(v^3+30*v^2-41*v+50) := by
  have h1 : 0 ≤ v^3 := by
    have hs : 0 ≤ v^2 := by
      have hh := Rat.mul_nonneg h h
      grind
    have hm := Rat.mul_nonneg hs h
    grind
  have h2 : 0 ≤ (60*v-41)^2 := by
    by_cases hsign : 0 ≤ 60*v-41
    · have hh := Rat.mul_nonneg hsign hsign
      grind
    · have hn : 0 ≤ -(60*v-41) := by grind
      have hh := Rat.mul_nonneg hn hn
      grind
  grind

theorem kernel_upper_cleared (v : Rat) (h : 0 ≤ v) :
    5*(12*(v+25)*(v+1)-10*(v+4)*(v+1)-2*(v+4)*(v+25)) <
      6*(v+4)*(v+25)*(v+1) := by
  have hp := kernel_positive v h
  have hi := kernel_numerator v
  grind

-- Clearing the denominators of the B_1-B_2 summand bound.
theorem kernel_lower_cleared (v : Rat) (h : 0 ≤ v) :
    2*(v+4)-4*(v+1) ≤ (v+1)*(v+4) := by
  have hs := Rat.mul_nonneg h h
  grind

-- Uniform correction constants, as exact rationals.
theorem exp_tail_bound :
    (1 : Rat) + 1/5 + (1/5)^2/2 + (1/5)^3/6/(1-1/20) < 1222/1000 := by
  grind

theorem error_constant : (113/100 : Rat)*(222/1000) + 103/1000 < 366/1000 := by
  grind

theorem odd_lower_constant :
    (1/2 : Rat) - 1/((157/50)*(61/25)) - 1/(6*(157/50)^3*(61/25)) > 366/1000 := by
  grind

theorem even_lower_constant : (1/2 : Rat)-1/(2*(157/50)) > 34/100 := by
  grind

theorem first_endpoint_certificate :
    (317/1000 : Rat) - (19/20)*(157/50)^2/2 +
      (1415/1000)*(40/39)*(22/7)^4/24 -
      (1732/1000)*(59/60)*(157/50)^6/720 +
      2*(80/79)*(22/7)^8/40320 < 0 := by
  grind

-- Algebraic checks of the elementary square-root rational bounds.
theorem sqrt_pi_bound : (200/113 : Rat)^2 < 157/50 := by grind
theorem sqrt_six_bound : (61/25 : Rat)^2 < 6 := by grind
theorem inverse_A_bound : (317/1000 : Rat)^2 * (16*(157/50)/5) > 1 := by grind
theorem inverse_Ax_bound : (103/1000 : Rat)^2 * (48*(157/50)^2/5) > 1 := by grind
theorem sqrt_two_bound : (1415/1000 : Rat)^2 > 2 := by grind
theorem sqrt_three_bound : (1732/1000 : Rat)^2 < 3 := by grind

#print axioms kernel_upper_cleared
#print axioms kernel_lower_cleared
#print axioms exp_tail_bound
#print axioms error_constant
#print axioms odd_lower_constant
#print axioms even_lower_constant
#print axioms first_endpoint_certificate
#print axioms sqrt_pi_bound
#print axioms sqrt_six_bound
#print axioms inverse_A_bound
#print axioms inverse_Ax_bound
#print axioms sqrt_two_bound
#print axioms sqrt_three_bound
end Charalambides44
