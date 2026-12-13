import Lean

set_option maxHeartbeats 0

-- Exact numerator margin in the midpoint atom comparison.
theorem midpoint_cross (d k : Rat) :
    (1-d^2-k^2+2*d*k)*(1+d^2-k*d) -
    (1-d^2-k^2-2*d*k)*(1+d^2+k*d) =
    2*d*k*(1+3*d^2+k^2) := by grind

-- Unnormalized difference R_1(s=p)-R_1(0 at midpoint).
theorem midpoint_linear_margin (d k : Rat) :
    k^2*(-d^2*(1-d)+2*d) = k^2*d*(2-d+d^2) := by grind

-- Stieltjes-history margin at H=(X+x)/2.
theorem history_margin (X x : Rat) :
    (2*X-(X+x)/2)*(2*x+(2*X-(X+x)/2)) -
      (X+x)/2*(x+2*(2*X-(X+x)/2)) =
    3*(X+x)*(X-x)/4 := by grind

-- Atom primitive for m=1, up to scale 12.
def primitive (r x y : Rat) := x^2*((r^2+r)*x^2+4*(r+1)*x*y+6*y^2)

theorem primitive_shift (r x y t : Rat) :
    primitive r (x+t) (y-r*t) - primitive r x y =
    12*x*y*(x+y)*t + 6*(y^2-r*x^2+2*(1-r)*x*y)*t^2 +
    4*((1-2*r)*y+(r^2-2*r)*x)*t^3 + 3*(r^2-r)*t^4 := by unfold primitive; grind

#print axioms midpoint_cross
#print axioms midpoint_linear_margin
#print axioms history_margin
#print axioms primitive_shift
