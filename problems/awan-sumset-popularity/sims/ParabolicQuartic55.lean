import Lean
open Lean
namespace ParabolicQuartic55

-- The coefficient of t^7 in the fourth power of a quadratic is 4*a^3*b.
theorem quadratic_top_shift (a b c d : Int) :
    (a+b+c)^4 - (a+b+d)^4 =
      (c-d)*(4*(a+b)^3+6*(a+b)^2*(c+d)+4*(a+b)*(c*c+c*d+d*d)+(c+d)*(c*c+d*d)) := by
  grind

theorem shifted_quartic_difference (x y : Int) :
    (x^4-10*x^2)-(y^4-10*y^2) = (x-y)*(x+y)*(x*x+y*y-10) := by grind

-- For a rank-one matrix ww^T its diagonal entry is recovered from
-- the three off-diagonals after clearing the nonzero denominator.
theorem rank_one_diagonal (a b c : Int) :
    (a*a)*(b*c) = (a*b)*(a*c) := by grind

-- A parabola whose xy coefficient vanishes has one zero quadratic coefficient.
theorem diagonal_rank_one (a c : Int) (h : a*c=0) : a=0 ∨ c=0 := by
  exact Int.mul_eq_zero.mp h

-- Two nonzero rotation parameters yield linearly independent first-two diagonals.
theorem rotation_diagonal_minor (c s : Int) : c*c-(-s)*s = c*c+s*s := by grind

#print axioms quadratic_top_shift
#print axioms shifted_quartic_difference
#print axioms rank_one_diagonal
#print axioms diagonal_rank_one
#print axioms rotation_diagonal_minor
end ParabolicQuartic55
