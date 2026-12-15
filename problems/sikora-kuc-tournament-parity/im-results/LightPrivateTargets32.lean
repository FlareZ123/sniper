import Std
namespace LightPrivateTargets32
structure CellTarget where
  plusMass : Nat
  minusMass : Nat
  targetWeight : Nat
  representativePlus : Bool
  deriving Repr, DecidableEq
def minorityMass (x : CellTarget) : Nat := min x.plusMass x.minusMass
def representativeDisagreement (x : CellTarget) : Nat :=
  if x.representativePlus then x.minusMass else x.plusMass
theorem minority_le_representativeDisagreement (x : CellTarget) :
    minorityMass x ≤ representativeDisagreement x := by
  cases h : x.representativePlus <;>
    simp [minorityMass, representativeDisagreement, h, Nat.min_le_left, Nat.min_le_right]
def totalMinority (xs : List CellTarget) : Nat :=
  (xs.map fun x => x.targetWeight * minorityMass x).sum
def totalRepresentativeDisagreement (xs : List CellTarget) : Nat :=
  (xs.map fun x => x.targetWeight * representativeDisagreement x).sum
theorem totalMinority_le_totalRepresentativeDisagreement (xs : List CellTarget) :
    totalMinority xs ≤ totalRepresentativeDisagreement xs := by
  induction xs with
  | nil => simp [totalMinority, totalRepresentativeDisagreement]
  | cons x xs ih =>
      simp [totalMinority, totalRepresentativeDisagreement] at *
      exact Nat.add_le_add (Nat.mul_le_mul_left x.targetWeight
        (minority_le_representativeDisagreement x)) ih
theorem scaled_private_target_budget
    (xs : List CellTarget) (m R Q totalCoreMass : Nat)
    (hrow : m * totalRepresentativeDisagreement xs ≤ R * Q * totalCoreMass) :
    m * totalMinority xs ≤ R * Q * totalCoreMass := by
  have h := totalMinority_le_totalRepresentativeDisagreement xs
  exact Nat.le_trans (Nat.mul_le_mul_left m h) hrow
def countAbove (threshold : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => (if threshold < x then 1 else 0) + countAbove threshold xs
theorem threshold_mul_countAbove_le_sum (threshold : Nat) (xs : List Nat) :
    threshold * countAbove threshold xs ≤ xs.sum := by
  induction xs with
  | nil => simp [countAbove]
  | cons x xs ih =>
      simp only [countAbove, List.sum_cons]
      by_cases h : threshold < x
      · simp [h, Nat.mul_add, Nat.mul_one]
        exact Nat.add_le_add (Nat.le_of_lt h) ih
      · simp [h]
        exact Nat.le_trans ih (Nat.le_add_left _ _)
theorem bounded_profile_tail (threshold : Nat) (xs : List Nat) :
    threshold * countAbove threshold xs ≤ xs.sum :=
  threshold_mul_countAbove_le_sum threshold xs
end LightPrivateTargets32
#print axioms LightPrivateTargets32.minority_le_representativeDisagreement
#print axioms LightPrivateTargets32.totalMinority_le_totalRepresentativeDisagreement
#print axioms LightPrivateTargets32.scaled_private_target_budget
#print axioms LightPrivateTargets32.bounded_profile_tail
