import Lean

namespace FractionalOrbit18Review

private theorem sqNonneg (x : Rat) : 0 <= x^2 := by
  by_cases h : 0 <= x
  · have hm := Rat.mul_nonneg h h
    grind
  · have hn : 0 <= -x := by grind
    have hm := Rat.mul_nonneg hn hn
    grind

/-- The algebraic core of the two-level downset estimate.
    With t=A+z and U=A*z, the AM-GM constraint gives U<=t^2/4.
    This is exactly the inequality needed for 9Q<=10V on the L-shape
    boundary after the separate-convexity endpoint reduction. -/
theorem lShapeCore (t u : Rat) (ht0 : 0 <= t) (ht1 : t <= 1)
    (hu0 : 0 <= u) (hu1 : u <= t^2/4) :
    9*u*(1-t) <= t*(1-t)+u := by
  have hEq : 9*u*(1-t)=u*(8-9*t)+u := by grind
  by_cases h : 8-9*t <= 0
  · have hprod := Rat.mul_nonneg hu0 (by grind : 0 <= 9*t-8)
    have hmul0 : u*(8-9*t) <= 0 := by grind
    have hT := Rat.mul_nonneg ht0 (by grind : 0 <= 1-t)
    have hmul : u*(8-9*t) <= t*(1-t) := by grind
    rw [hEq]
    grind
  · have hcoef : 0 <= 8-9*t := by grind
    have hprod := Rat.mul_nonneg (by grind : 0 <= t^2/4-u) hcoef
    have hsq := Rat.mul_nonneg ht0 (sqNonneg (3*t-2))
    have hbound : (t^2/4)*(8-9*t) <= t*(1-t) := by grind
    have hmul0 : u*(8-9*t) <= (t^2/4)*(8-9*t) := by grind
    have hmul : u*(8-9*t) <= t*(1-t) := by grind
    rw [hEq]
    grind

#print axioms lShapeCore

end FractionalOrbit18Review
