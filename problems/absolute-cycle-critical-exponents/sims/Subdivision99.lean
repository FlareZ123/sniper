import Std

namespace Subdivision99

 theorem square_nonneg (x : Rat) : 0 <= x*x := by
  by_cases h : 0 <= x
  · exact Rat.mul_nonneg h h
  · have hn : 0 <= -x := by grind
    have hs := Rat.mul_nonneg hn hn
    grind

-- Denominator-cleared two-weight Cauchy--Schwarz.
theorem weighted_cauchy (a b u v : Rat) :
    (a+b)^2 * u*v <= (u+v)*(a*a*v+b*b*u) := by
  have hs := square_nonneg (a*v-b*u)
  grind

-- The three-edge path estimate 2/(1-x)+1/x >= 29/5, in a
-- denominator-cleared form. The exact quadratic slack is a square + 1.
theorem three_path_quadratic (x : Rat) :
    (29/5 : Rat)*x*(1-x) <= 2*x + (1-x) := by
  have hs := square_nonneg (29*x-12)
  grind

-- Rational arithmetic for the length-3 phase/deficit comparison.
theorem sqrt3_lower : (19 : Nat)^2 < 3*11^2 := by decide
theorem sqrt2_lower : (7 : Nat)^2 < 2*5^2 := by decide
theorem cube_root4_upper : 4*(80 : Nat)^3 < 127^3 := by decide
theorem three_path_margin : (765/242 : Rat) < (33/80)*(39/5) := by grind

-- General longer-path threshold (using pi^2 < 10 and
-- 1/sqrt(2) > 7/10): at L >= 4, kappa < 1/4.
theorem long_path_margin (n : Nat) : 4000 < 3*(37+10*n)^2 := by
  have hn : 37 <= 37+10*n := by omega
  grind

#print axioms weighted_cauchy
#print axioms three_path_quadratic
#print axioms sqrt3_lower
#print axioms sqrt2_lower
#print axioms cube_root4_upper
#print axioms three_path_margin
#print axioms long_path_margin
end Subdivision99
