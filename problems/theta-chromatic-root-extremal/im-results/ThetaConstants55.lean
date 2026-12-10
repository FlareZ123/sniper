-- Exact arithmetic certificates; not a formalization of the analytic proof.
set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace ThetaConstants55
theorem radialDominance : (3*7*25 + 2*7^2 : Nat) < 25^2 := by decide
theorem phaseDominance : (2*7*25*(25^3-7^3) + 3*7^2*25*(25^2-7^2) : Nat) < (25^2-7^2)*(25^3-7^3) := by decide
theorem angle : (9*(7*3*26^2 - 7^3)*14 : Nat) > 33*3*26^3 := by decide
theorem radial : (464^9 * 625 : Nat) < 49 * 625^9 := by decide
theorem initial : (5*25 : Nat) < 7*18 := by decide
theorem sqrtBound : (12^2 : Nat) < 3*7^2 := by decide
theorem alphaBound : (2*4*22 : Nat) < 5*3*12 := by decide
theorem expBound : (135827*5 : Nat) < 18*38912 := by decide
theorem radialTestIdentity : (625 - 2*7*3*5 + 7^2 : Nat) = 464 := by decide
theorem phaseTestIdentity : (7*4*26 : Nat) = 7*(25*5-7*3) := by decide
theorem coefficientRatio : (3*7 : Nat) < 2*25 := by decide
#print axioms radialDominance
#print axioms phaseDominance
#print axioms angle
#print axioms radial
#print axioms initial
#print axioms sqrtBound
#print axioms alphaBound
#print axioms expBound
#print axioms radialTestIdentity
#print axioms phaseTestIdentity
#print axioms coefficientRatio
end ThetaConstants55
