import Lean

/-! Rational algebra for the sharp top-grid cone invariant.
All trigonometric identities, angle monotonicity and dual transfer are proved in prose. -/

theorem grid_kernel_numerator (s a h : Rat) :
    (s+a^2)*((s+a^2)^2+4*a^2*h) -
      (s-a^2)*((s-a^2)^2+4*a^2) =
    2*a^2*(s*(3*s-2+2*h)+(2+2*h)*a^2+a^4) := by grind

theorem grid_threshold_algebra (s h : Rat) :
    3*s-2+2*h = 3*(s-(2-2*h)/3) := by grind

theorem grid_weight_bracket (a s h : Rat) :
    -(a^2-s)+2*a^2+h = a^2+s+h := by grind

theorem cardinal_curvature (h : Rat) :
    2*(1/6+h/3) = (1+2*h)/3 := by grind

theorem quintic_example_factor (x d : Rat) :
    16*x^5-20*x^3+5*x-d*x = x*(16*x^4-20*x^2+5-d) := by grind

#print axioms grid_kernel_numerator
#print axioms grid_threshold_algebra
#print axioms grid_weight_bracket
#print axioms cardinal_curvature
#print axioms quintic_example_factor
