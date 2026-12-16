import Lean
open Lean Elab Tactic

-- Integer polynomial identity for the five rational slopes, cleared by 969.
theorem slopes (x T : Int) :
  (x-1938*T)*(x-3876*T)*(x-14535*T)*(x+2660*T)*(x+2142*T) =
  x^5-15547*T*x^4+216746001396*T^3*x^2-622090659118017600*T^5 := by grind

-- For variance V = 3/2, EQ = 405/8, EXQ =
-- (-15547*405*T + 216746001396*54*T^3 - 622090659118017600*12*T^5)/8.
-- T = 5 U makes the quotient d an integer polynomial.
def far (U : Int) : Int := -77735*U + 3612433356600*U^3 - 57600986955372000000*U^5

theorem far_identity (U : Int) :
  405 * far U = -15547*405*(5*U) + 216746001396*54*(5*U)^3 - 622090659118017600*12*(5*U)^5 := by
  simp [far]; grind

theorem leading_nonzero : (-57600986955372000000 : Int) != 0 := by decide
#print axioms slopes
#print axioms far_identity
#print axioms leading_nonzero
