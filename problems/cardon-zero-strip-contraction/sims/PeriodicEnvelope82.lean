import Lean

/-! Scalar arithmetic in the periodic-symbol coefficient-envelope proof.
The trigonometric and complex-analytic arguments are proved in prose. -/

theorem multiplier_difference (n k a c : Rat) :
    ((a^2+c-n^2)^2+4*a^2*n^2)-((a^2+c-k^2)^2+4*a^2*k^2) =
      (n^2-k^2)*(n^2+k^2+2*a^2-2*c) := by grind

theorem quartic_threshold (p s d : Rat) :
    4*((2*p+3*s)^2-(1-d^2/4+p^2/4)) =
      15*p^2+48*s*p+36*s^2-4+d^2 := by grind

theorem stationary_boundary (s : Rat) :
    5*(1-s)^2/8+3*s-1 = (5*s-1)*(s+3)/8 := by grind

theorem hard_case_sum (a s : Rat) :
    (a-2*s)^2+(a+2*s)^2 = 2*a^2+8*s^2 := by grind

theorem hard_case_constants :
    36*(1/5:Rat)^2+60-15*(4/5:Rat)^2 = (36/5:Rat)^2 ∧
    2*(2/5:Rat)^2+8*(1/5:Rat)^2 = (4/5:Rat)^2 := by decide +kernel

theorem cubic_case_constants :
    (18:Rat)/(3+12/5)=10/3 ∧ (5/9:Rat)*6=10/3 ∧
    (5/9:Rat)*(6/(12/5-1)) < 3 := by decide +kernel

theorem cubic_example_factor (x d : Rat) :
    4*x^3-3*x-d*x = x*(4*x^2-3-d) := by grind

#print axioms multiplier_difference
#print axioms quartic_threshold
#print axioms stationary_boundary
#print axioms hard_case_sum
#print axioms hard_case_constants
#print axioms cubic_case_constants
#print axioms cubic_example_factor
