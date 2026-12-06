import Std

namespace MidpointPurificationAgent33

/-- The two signed endpoint norms are exact once the perturbation is
orthogonal to the source and has the prescribed squared length. The
third coordinate is the coefficient of a transverse J-rotation. -/
theorem odd_block_norms (a rho r R h d b : Rat)
    (hr : r*r = a*a + rho*rho)
    (horth : a*h + rho*d = 0)
    (hlen : h*h + d*d + b*b = R*R - r*r) :
    (a+h)*(a+h) + (rho+d)*(rho+d) + b*b = R*R ∧
    (a-h)*(a-h) + (rho-d)*(rho-d) + b*b = R*R := by
  constructor <;> grind

/-- The squared numerator of the transverse radicand is positive under
the strict scalar feasibility inequality. No extraction of square roots
is asserted in this rational lemma. -/
theorem radicand_numerator (a rho r R h d : Rat)
    (hr : r*r = a*a + rho*rho)
    (hd : rho*rho*d*d = a*a*h*h)
    (hstrict : r*r*h*h < rho*rho*(R*R-r*r)) :
    0 < rho*rho*(R*R-r*r-h*h-d*d) := by
  have h : rho*rho*(h*h+d*d) = r*r*h*h := by grind
  grind

/-- An equal-weight midpoint does not require the two endpoints to have
the same transverse component. -/
theorem axial_transverse_midpoint (a rho h d b : Rat) :
    ((a+h)+(a-h))/2 = a ∧
    ((rho+d)+(rho-d))/2 = rho ∧ (b + (-b))/2 = 0 := by
  constructor
  · grind
  · constructor <;> grind

/-- A fixed complex structure can realize a prescribed scalar combination
without changing the direction law: this is its exact norm identity on
each real coordinate pair. -/
theorem complex_pair_norm (A B x y : Rat) :
    (A*x-B*y)*(A*x-B*y)+(A*y+B*x)*(A*y+B*x) =
      (A*A+B*B)*(x*x+y*y) := by grind

/-- At the strict scalar endpoint bound, the remaining transverse square
is nonzero, so there is no undefined normalized complex rotation. -/
theorem transverse_nonzero (rho d b : Rat) (hb : 0 < b*b) :
    0 < (rho+d)*(rho+d)+b*b ∧ 0 < (rho-d)*(rho-d)+b*b := by
  have hs1 : 0 <= (rho+d)*(rho+d) := by
    rcases (Rat.le_total : 0 <= rho+d ∨ rho+d <= 0) with h | h
    · exact Rat.mul_nonneg h h
    · have h' : 0 <= -(rho+d) := by grind
      have hh := Rat.mul_nonneg h' h'
      grind
  have hs2 : 0 <= (rho-d)*(rho-d) := by
    rcases (Rat.le_total : 0 <= rho-d ∨ rho-d <= 0) with h | h
    · exact Rat.mul_nonneg h h
    · have h' : 0 <= -(rho-d) := by grind
      have hh := Rat.mul_nonneg h' h'
      grind
  constructor <;> grind

/-- One step of the geometric slack budget, written without a series. -/
theorem slack_budget_step (gap spent budget charge remaining : Rat)
    (hspent : spent <= budget*gap)
    (hcharge : charge <= remaining*gap) :
    spent+charge <= (budget+remaining)*gap := by grind

#print axioms odd_block_norms
#print axioms radicand_numerator
#print axioms axial_transverse_midpoint
#print axioms complex_pair_norm
#print axioms transverse_nonzero
#print axioms slack_budget_step

end MidpointPurificationAgent33
