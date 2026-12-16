import Std

namespace IntervalMoment79

/-- The positions covered by one half-open interval `[j, j+d)`. -/
def intervalPositions (j : Nat) : Nat → List Nat
  | 0 => []
  | d + 1 => j :: intervalPositions (j + 1) d

/-- Sum of the offsets `0, ..., d-1`. -/
def offsetSum : Nat → Nat
  | 0 => 0
  | d + 1 => offsetSum d + d

/-- All covered positions, with multiplicity, for a list of intervals. -/
def allIntervalPositions : List (Nat × Nat) → List Nat
  | [] => []
  | (j, d) :: xs => intervalPositions j d ++ allIntervalPositions xs

/-- The weighted sum of interval starts, with each start weighted by its length. -/
def weightedStart (xs : List (Nat × Nat)) : Nat :=
  (xs.map (fun p => p.1 * p.2)).sum

/-- The total offset contribution, determined only by the interval lengths. -/
def offsetTotal (xs : List (Nat × Nat)) : Nat :=
  (xs.map (fun p => offsetSum p.2)).sum

/-- The first moment of the multiset of positions covered by all intervals. -/
def intervalMomentTotal (xs : List (Nat × Nat)) : Nat :=
  (allIntervalPositions xs).sum

theorem intervalPositions_sum (j d : Nat) :
    (intervalPositions j d).sum = d * j + offsetSum d := by
  induction d generalizing j with
  | zero => simp [intervalPositions, offsetSum]
  | succ d ih =>
      simp [intervalPositions, offsetSum, ih, Nat.mul_add,
        Nat.add_assoc, Nat.add_left_comm, Nat.add_comm]
      omega

theorem intervalMomentTotal_eq (xs : List (Nat × Nat)) :
    intervalMomentTotal xs = weightedStart xs + offsetTotal xs := by
  induction xs with
  | nil => simp [intervalMomentTotal, allIntervalPositions, weightedStart, offsetTotal]
  | cons p xs ih =>
      rcases p with ⟨j, d⟩
      simp [intervalMomentTotal, allIntervalPositions, weightedStart, offsetTotal,
        intervalPositions_sum, ih, Nat.mul_comm,
        Nat.add_assoc, Nat.add_left_comm, Nat.add_comm]

theorem perm_sum {xs ys : List Nat} (h : xs.Perm ys) : xs.sum = ys.sum := by
  induction h with
  | nil => rfl
  | cons a h ih => simp [ih]
  | swap a b xs => simp [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc]
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem offsetTotal_eq_of_lengths {xs ys : List (Nat × Nat)}
    (h : (xs.map Prod.snd).Perm (ys.map Prod.snd)) :
    offsetTotal xs = offsetTotal ys := by
  unfold offsetTotal
  have h' := h.map offsetSum
  simpa [List.map_map, Function.comp_def] using perm_sum h'

theorem weightedStart_eq_of_cover_and_lengths {xs ys : List (Nat × Nat)}
    (hCover : (allIntervalPositions xs).Perm (allIntervalPositions ys))
    (hLengths : (xs.map Prod.snd).Perm (ys.map Prod.snd)) :
    weightedStart xs = weightedStart ys := by
  have hMoment : intervalMomentTotal xs = intervalMomentTotal ys := perm_sum hCover
  have hOffset : offsetTotal xs = offsetTotal ys := offsetTotal_eq_of_lengths hLengths
  rw [intervalMomentTotal_eq xs, intervalMomentTotal_eq ys, hOffset] at hMoment
  exact Nat.add_right_cancel hMoment

end IntervalMoment79
