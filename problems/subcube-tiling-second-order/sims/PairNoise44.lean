import Std

/-! Rational finite algebra used in the pair-overlap/diagonal noise split.
The hypergraph double counts, real analysis and probability are in the manuscript. -/
namespace PairNoise44
set_option maxHeartbeats 6000000

theorem sq_nonneg (x : Rat) : 0 <= x^2 := by
  by_cases h : 0 <= x
  · exact Rat.pow_nonneg h
  · have hh : 0 <= (-x)*(-x) := Rat.mul_nonneg (by grind) (by grind)
    grind

theorem triple_square (x y z : Rat) :
    (x+y+z)^2 <= 3*(x^2+y^2+z^2) := by
  have h1 := sq_nonneg (x-y)
  have h2 := sq_nonneg (x-z)
  have h3 := sq_nonneg (y-z)
  grind

theorem pair_diagonal (x y z : Rat) :
    (x+y+z)^2 = x^2+y^2+z^2+2*(x*y+x*z+y*z) := by grind

theorem bernoulli_three (h : Rat) (hh : 0 <= h) (hH : h <= 1/2) :
    1-3*h <= (1-h)^3 := by
  have h1 := sq_nonneg h
  have h2 : 0 <= h^2*(3-h) := Rat.mul_nonneg h1 (by grind)
  grind

theorem bernoulli_four (h : Rat) (hh : 0 <= h) (hH : h <= 1/2) :
    1-4*h <= (1-h)^4 := by
  have h1 := sq_nonneg h
  have h2 := sq_nonneg (h-2)
  have h3 : 0 <= h^2*(h^2-4*h+6) := Rat.mul_nonneg h1 (by grind)
  grind

theorem diag_le_codegree (w c : Rat) (hw : 0 <= w) (hc : w <= c) :
    w^2 <= c*w := by
  have h : 0 <= w*(c-w) := Rat.mul_nonneg hw (by grind)
  grind

theorem bonferroni_indicator_four (a b c d : Bool) :
    (if a then 1 else 0 : Int)+(if b then 1 else 0)+(if c then 1 else 0)+(if d then 1 else 0)
      - ((if a && b then 1 else 0)+(if a && c then 1 else 0)+(if a && d then 1 else 0)
        +(if b && c then 1 else 0)+(if b && d then 1 else 0)+(if c && d then 1 else 0))
      <= (if a || b || c || d then 1 else 0) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem bonferroni_indicator_three (a b c : Bool) :
    (if a then 1 else 0 : Int)+(if b then 1 else 0)+(if c then 1 else 0)
      - ((if a && b then 1 else 0)+(if a && c then 1 else 0)+(if b && c then 1 else 0))
      <= (if a || b || c then 1 else 0) := by
  cases a <;> cases b <;> cases c <;> decide

#print axioms triple_square
#print axioms pair_diagonal
#print axioms bernoulli_three
#print axioms bernoulli_four
#print axioms diag_le_codegree
#print axioms bonferroni_indicator_four
#print axioms bonferroni_indicator_three
end PairNoise44
