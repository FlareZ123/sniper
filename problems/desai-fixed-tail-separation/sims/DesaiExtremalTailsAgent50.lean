import Lean

/-! Exact scalar algebra underlying the extremal common-tail reductions.
The continuous logarithmic derivative and likelihood-order arguments remain analytic. -/

def p34 (z : Rat) : Rat := (1+3*z)*(1+z)
def p5 (z : Rat) : Rat := 1+10*z+5*z^2

theorem mixed_swap_numerator (z : Rat) :
  (4+6*z)*p5 z - p34 z*(10+10*z) = 2*(z-1)*(5*z+3) := by
  unfold p34 p5
  grind

theorem lower_even_swap_numerator (t : Rat) :
    6*t^3*(1-t^4)*(1-t^10) - 4*t^4*(1+t^3)*(1-t^10)
      + 10*t^10*(1+t^3)*(1-t^4)
      = 2*t^3*(1-t)^3*(1+t)^2*(3*t^6+t^5+7*t^4+3*t^3+7*t^2+t+3) := by
  grind

#print axioms mixed_swap_numerator
#print axioms lower_even_swap_numerator
