import Lean

/-! Universal polynomial identity underlying the parameterized quadratic
positive-width interval obstructions. This is an algebraic certificate only;
the ordered-field sign argument and interval-generator termination are proved
in the accompanying manuscript. -/
namespace QuadraticFamily146

def cycleBase {K : Type} [Lean.Grind.CommRing K] (a b c t : K) : K :=
  (-a*t-1)*(-a*t-1)*(-b*t-1)*(-b*t-1)*(-c*t-1) -
  (a*t-1)*(a*t-1)*(b*t-1)*(b*t-1)*(c*t-1)

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem cycle_square_identity {K : Type} [Lean.Grind.CommRing K]
    (a b c t : K) (hab : a*b = -1) (hc : c*(a+b-2) = 2) :
    cycleBase a b c t = -2*c*t*(t*t-(1-a-b))*(t*t-(1-a-b)) := by
  have identity :
      cycleBase a b c t - (-2*c*t*(t*t-(1-a-b))*(t*t-(1-a-b))) =
      (a*b+1)*(-2*c*(a*b-1)*t*t*t*t*t - 4*(a+b+c)*t*t*t) +
      2*(a+b)*(c*(a+b-2)-2)*t*(1-t*t) := by
    unfold cycleBase
    grind
  have h1 : a*b+1 = 0 := by grind
  have h2 : c*(a+b-2)-2 = 0 := by grind
  rw [h1,h2] at identity
  grind

-- The root comparison needed for the fifth cyclic factor.
theorem root_factor_gap {K : Type} [Lean.Grind.CommRing K] (n a : K)
    (hna : n*a = 1) :
    (n*n+2*n-1)*(n*n+2*n-1) - 4*n*n*(1+n-a) =
      (n*n-1)*(n*n-1) := by
  have identity :
      (n*n+2*n-1)*(n*n+2*n-1) - 4*n*n*(1+n-a) -
      (n*n-1)*(n*n-1) = 4*n*(n*a-1) := by grind
  have hz : n*a-1 = 0 := by grind
  rw [hz] at identity
  grind

#print axioms cycle_square_identity
#print axioms root_factor_gap
end QuadraticFamily146
