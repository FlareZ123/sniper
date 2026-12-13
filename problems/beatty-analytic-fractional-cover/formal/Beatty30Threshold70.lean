import Std

namespace Beatty30Threshold70

-- `twicePhase` is twice a rational phase vector.  Doubling makes every
-- coordinate integral, so all 31 phase-sum identities are kernel-checked
-- by finite computation rather than floating-point arithmetic.
def twicePhaseData : Array Int :=
  #[43,14,13,28,33,20,39,45,47,28,47,37,46,35,13,
   47,20,25,14,13,30,15,13,15,38,23,37,32,47,13]

def twicePhase (j : Fin 30) : Int := twicePhaseData.getD j.val 0

def pairLiftData : Array Int := #[1,0,0,0,0,0,0,0,0,0,0,0,0,0,-1]
def tripleLiftData : Array Int := #[1,0,0,0,0,0,0,0,0,-1]
def quintLiftData : Array Int := #[1,0,0,0,0,-1]

def pairLift (j : Fin 15) : Int := pairLiftData.getD j.val 0
def tripleLift (j : Fin 10) : Int := tripleLiftData.getD j.val 0
def quintLift (j : Fin 6) : Int := quintLiftData.getD j.val 0

theorem closedBounds : ∀ j : Fin 30, 13 ≤ twicePhase j ∧ twicePhase j ≤ 47 := by decide

theorem pairSums : ∀ j : Fin 15,
    twicePhase ⟨j.val, by omega⟩ + twicePhase ⟨j.val+15, by omega⟩ =
      4 * (j.val : Int) + 30 + 60 * pairLift j := by decide

theorem tripleSums : ∀ j : Fin 10,
    twicePhase ⟨j.val, by omega⟩ + twicePhase ⟨j.val+10, by omega⟩ +
      twicePhase ⟨j.val+20, by omega⟩ =
      6 * (j.val : Int) + 60 + 60 * tripleLift j := by decide

theorem quintSums : ∀ j : Fin 6,
    twicePhase ⟨j.val, by omega⟩ + twicePhase ⟨j.val+6, by omega⟩ +
      twicePhase ⟨j.val+12, by omega⟩ + twicePhase ⟨j.val+18, by omega⟩ +
      twicePhase ⟨j.val+24, by omega⟩ =
      10 * (j.val : Int) + 120 + 60 * quintLift j := by decide

-- The interval bounds are exactly `c < w_j < 30-c` after dividing by two.
theorem feasibleBelowThreshold (c : Rat) (hc : c < 13/2) :
    ∀ j : Fin 30, 2*c < (twicePhase j : Rat) ∧ (twicePhase j : Rat) < 60-2*c := by
  intro j
  have h := closedBounds j
  have hLo : (13 : Rat) ≤ (twicePhase j : Rat) := Rat.intCast_le_intCast.mpr h.1
  have hHi : (twicePhase j : Rat) ≤ (47 : Rat) := Rat.intCast_le_intCast.mpr h.2
  constructor
  · have hc' : 2*c < (13 : Rat) := by grind
    grind
  · have hc' : (47 : Rat) < 60-2*c := by grind
    grind

-- At the cutoff the witness touches both endpoints, explaining why the
-- strict feasibility statement is only asserted below 13/2.
theorem endpointTouch :
    (∃ j : Fin 30, twicePhase j = 13) ∧ (∃ j : Fin 30, twicePhase j = 47) := by decide

#print axioms closedBounds
#print axioms pairSums
#print axioms tripleSums
#print axioms quintSums
#print axioms feasibleBelowThreshold
#print axioms endpointTouch

end Beatty30Threshold70
