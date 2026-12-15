import Lean

namespace MissingCell78

/-- If a full-grid comparator uses B, but the exceptional route adds d units
    before being capped by the next complete cycle C, the increase is bounded
    by both the missing-anchor distance and the cycle slack. -/
theorem missingCellIncreaseBound (A B C d : Rat) (hd : 0 <= d) (hBC : B <= C) :
    0 <= min A (min (B + d) C) - min A B ∧
    min A (min (B + d) C) - min A B <= min d (C - B) := by
  by_cases hAB : A <= B
  · grind
  · have hBA : B <= A := by grind
    by_cases hAB1 : A <= min (B+d) C
    · grind
    · have hAB2 : min (B+d) C <= A := by grind
      grind

/-- A finite cyclic translate preserves the exact sum. -/
theorem cyclicSum (xs : List Rat) (k : Nat) :
    (xs.drop k ++ xs.take k).sum = xs.sum := by
  have h := congrArg List.sum (List.take_append_drop k xs)
  rw [List.sum_append] at h
  rw [List.sum_append]
  calc
    (xs.drop k).sum + (xs.take k).sum =
        (xs.take k).sum + (xs.drop k).sum := by grind
    _ = xs.sum := h

/-- Capping a translated periodic slack at one preserves its cyclic sum. -/
theorem cyclicCappedSum (xs : List Rat) (k : Nat) :
    ((xs.drop k ++ xs.take k).map (fun x => min 1 x)).sum =
      (xs.map (fun x => min 1 x)).sum := by
  simpa [List.map_append] using cyclicSum (xs.map (fun x => min 1 x)) k

/-- If t is an arrival index and at most 2q, the number of tail layers
    n in [0,q) with n+q<t is exactly (t-q)^+. -/
theorem truncatedTailCount (q t : Nat) (ht : t <= 2*q) :
    min q (t-q) = t-q := by omega

#print axioms missingCellIncreaseBound
#print axioms cyclicSum
#print axioms cyclicCappedSum
#print axioms truncatedTailCount

end MissingCell78
