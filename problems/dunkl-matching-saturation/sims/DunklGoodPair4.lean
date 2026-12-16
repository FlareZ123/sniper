import Lean

open Lean.Grind

-- The arithmetic condition obtained by comparing all pairs of B with
-- the sum of the pairs in its maximal tight neighborhoods.
def gap (a r : Int) : Int := a*a - (r*r-3*r+1)*a + 4*r*r-2*r

-- Twice the lost pair-cover capacity when c singleton blocks are replaced
-- by one block of cost c. No division in the certificate.
theorem singletonPenalty (r c : Int) :
    c*r*(r+1)-(r+c)*(r+c-1) = (c-1)*(r*(r-1)-c) := by grind

-- Twice the cost-normalized capacity comparison with the largest block,
-- after multiplying both sides by a.
theorem largeBlockPenalty (r a c : Int) :
    c*(r+a)*(r+a-1)-a*(r+c)*(r+c-1) = (a-c)*(a*c-r*(r-1)) := by grind

theorem gapPairCount (a r : Int) :
    (a+2*r)*(a+2*r-1)-a*r*(r+1)=gap a r := by
  unfold gap
  grind

theorem gapSquare (a r : Int) :
    4*gap a r = (2*a-(r*r-3*r+1))*(2*a-(r*r-3*r+1)) +
      (16*r*r-8*r)-(r*r-3*r+1)*(r*r-3*r+1) := by
  unfold gap
  grind

theorem positiveConstants : ∀ r : Fin 7, 0 < (r : Nat) →
    0 < (16*(r : Int)*(r : Int)-8*(r : Int)) -
      ((r : Int)*(r : Int)-3*(r : Int)+1)*((r : Int)*(r : Int)-3*(r : Int)+1) := by
  decide

theorem gapInterpolation (a r s : Int) :
    (r-1)*gap a s = (r-s)*gap a 1 + (s-1)*gap a r +
      (a-4)*(r-1)*(s-1)*(r-s) := by
  unfold gap
  grind

theorem sevenSquare (a : Int) :
    4*gap a 7 = (2*a-29)*(2*a-29)-113 := by
  unfold gap
  grind

theorem sevenCapacityBounds : ∀ a : Fin 42,
    gap (a : Int) 7 ≤ 0 →
      (10 ≤ (a : Nat) ∧ (a : Nat) ≤ 19 ∧ -gap (a : Int) 7 ≤ 28) := by
  decide

theorem sevenBlockPenalty : ∀ c : Fin 20,
    2 ≤ (c : Nat) → 28 < ((c : Int)-1)*(42-(c : Int)) := by
  decide

-- Residual possibilities after all blocks are forced to be singleton-cost.
theorem sevenIncidenceCases : ∀ a : Fin 20,
    10 ≤ (a : Nat) →
    ((a : Nat) ≤ 15 → 4*((a : Nat)+14) ≤ 8*(a : Nat)) →
    (16 ≤ (a : Nat) → 5*((a : Nat)+14) ≤ 8*(a : Nat)) →
    ((a : Nat)=14 ∨ (a : Nat)=15) := by
  decide

-- If all points of B have at least three incidences, t≤6 is impossible.
theorem atMostSix (a r t s : Nat) (ha : 0 < a) (ht : t ≤ 6)
    (hs : s ≤ a) : t*r+s < 3*(a+2*r) := by
  have h : t*r ≤ 6*r := Nat.mul_le_mul_right r ht
  omega

#print axioms singletonPenalty
#print axioms largeBlockPenalty
#print axioms gapPairCount
#print axioms gapSquare
#print axioms positiveConstants
#print axioms gapInterpolation
#print axioms sevenSquare
#print axioms sevenCapacityBounds
#print axioms sevenBlockPenalty
#print axioms sevenIncidenceCases
#print axioms atMostSix
