import Std

namespace PhaseSlopes16

-- Clearing denominators from the log-activity recursion at q=1/3.
theorem centered_slope_step (r x y : Int) (h : 3*y = -2*(1+r*x)) :
    3*((3+2*r)*y+2) = -2*r*((3+2*r)*x+2) := by
  grind

-- The exact multiplicative recurrence after clearing powers of 3.
theorem scaled_step (r n a b : Int) (h : 3*b = -2*r*a) :
    (3*n)*b = (-2*r)*(n*a) := by
  grind

-- Algebra behind the cancellation of the common padding baseline.
theorem baseline_cancel (base a b : Int) : (base+a)-(base+b)=a-b := by omega

-- Scalar final step, with scaled integral units.
theorem signed_margin (l r err eta m delta s : Int)
    (h1 : l-r >= delta*m) (h2 : s = l-r+err)
    (h3 : err >= -2*eta*m) : s >= (delta-2*eta)*m := by
  grind

#print axioms centered_slope_step
#print axioms scaled_step
#print axioms baseline_cancel
#print axioms signed_margin
end PhaseSlopes16
