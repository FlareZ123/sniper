import Lean

namespace MissingCell78

/-- Adding the missing-residue detours raises a pointwise minimum by at most
    the smaller of one unit of extra travel and the second-cycle slack. -/
theorem missingCellIncreaseBound (A B C : Rat) (hBC : B <= C) :
    0 <= min A (min (B + 1) C) - min A B /\
    min A (min (B + 1) C) - min A B <= min 1 (C - B) := by
  by_cases hAB : A <= B
  · grind
  · have hBA : B <= A := by grind
    by_cases hAB1 : A <= min (B+1) C
    · grind
    · have hAB2 : min (B+1) C <= A := by grind
      grind

/-- A cyclic translate of a finite periodic sample has exactly the same sum.
    This is the finite-grid counterpart of Haar translation invariance. -/
theorem cyclicSum (xs : List Rat) (k : Nat) :
    (xs.drop k ++ xs.take k).sum = xs.sum := by
  have h := congrArg List.sum (List.take_append_drop k xs)
  rw [List.sum_append] at h
  rw [List.sum_append]
  calc
    (xs.drop k).sum + (xs.take k).sum =
        (xs.take k).sum + (xs.drop k).sum := by grind
    _ = xs.sum := h

/-- Truncating the translated slack at one preserves the same cyclic sum. -/
theorem cyclicCappedSum (xs : List Rat) (k : Nat) :
    ((xs.drop k ++ xs.take k).map (fun x => min 1 x)).sum =
      (xs.map (fun x => min 1 x)).sum := by
  simpa [List.map_append] using cyclicSum (xs.map (fun x => min 1 x)) k

#print axioms missingCellIncreaseBound
#print axioms cyclicSum
#print axioms cyclicCappedSum

end MissingCell78
