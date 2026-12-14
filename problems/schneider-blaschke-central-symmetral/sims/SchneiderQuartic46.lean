import Std
namespace Quartic46
-- Numerator rewrite after leading cancellation P = c+u*v, V = -U*v+l.
theorem even_numer (U u v c l : Int) :
  U*(c+u*v)+(-U*v+l)*u = c*U+u*l := by grind
-- W = U + u*l/c (denominator-cleared): translation cancellation.
theorem odd_numer (U u v c l : Int) :
  c*((-U*v+l)*(c+u*v)-U*u)-l*((c+u*v)^2+u^2)
    = -(c*U+u*l)*(v*(c+u*v)+u) := by grind
-- Exact identity behind degree-1 and degree-minus-1 expansion.
theorem quotient_remainder (u v c : Int) :
  u^2*v^2+c*u*v+u^2 = (c+u*v)^2+u^2-c*(u*v+c) := by grind
-- Highest mixed term outruns the all-even curvature determinant.
theorem leading_gap (e : Int) (he : e <= -2) : 3*e < e-2 := by omega
-- At d=-1, the leading normal entry of curvature vanishes.
theorem normal_cancel : (-1 : Int)*(-1-1) - (1-(-1)) = 0 := by decide
-- For a homogeneous even gauge of degree -2 the normal entry is opposite the tangential one.
theorem normal_even : (1+(-2 : Int))*(1-(-2)) = -3 := by decide
-- Trace determined by two distinct roots of the same quadratic.
theorem root_trace (x y t d : Int) (hxy : x ≠ y)
  (hx : x*x-t*x+d=0) (hy : y*y-t*y+d=0) : x+y=t := by
  have hz : (x-y)*(x+y-t)=0 := by grind
  rcases Int.mul_eq_zero.mp hz with h | h <;> omega
-- A nonzero real rank-one product cannot be scalar in three dimensions;
-- this is the component relation for the off-diagonal entries.
theorem product_offdiag (b d : Int) : (b+d)^2-(b-d)^2=4*b*d := by grind
#print axioms even_numer
#print axioms odd_numer
#print axioms quotient_remainder
#print axioms leading_gap
#print axioms normal_cancel
#print axioms normal_even
#print axioms root_trace
#print axioms product_offdiag
end Quartic46
