import Std

def walkCounts (bounds : List Int) (s : Int) (target : Int) : Nat :=
  match bounds with
  | [] => if s = target then 1 else 0
  | b :: bs =>
      (if -b ≤ s+1 ∧ s+1 ≤ b then walkCounts bs (s+1) target else 0) +
      (if -b ≤ s-1 ∧ s-1 ≤ b then walkCounts bs (s-1) target else 0)

def leftBounds : List Int := [1,2,3,2,3,2]
def rightBounds : List Int := [1,2,3,4,3,2]

theorem left_zero : walkCounts leftBounds 0 0 = 20 := by decide
theorem left_pos : walkCounts leftBounds 0 2 = 14 := by decide
theorem left_neg : walkCounts leftBounds 0 (-2) = 14 := by decide
theorem right_zero : walkCounts rightBounds 0 0 = 20 := by decide
theorem right_pos : walkCounts rightBounds 0 2 = 15 := by decide
theorem right_neg : walkCounts rightBounds 0 (-2) = 15 := by decide

theorem parity_defect :
  walkCounts leftBounds 0 0 * walkCounts rightBounds 0 0 <
  walkCounts leftBounds 0 2 * walkCounts rightBounds 0 2 +
  walkCounts leftBounds 0 (-2) * walkCounts rightBounds 0 (-2) := by decide

#print axioms parity_defect
