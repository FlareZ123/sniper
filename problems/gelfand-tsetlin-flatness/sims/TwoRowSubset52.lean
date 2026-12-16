import Std

namespace TwoRowSubset52

-- At the first reflection height h, the new word has r-1 selected letters.
theorem reflectedCount (i r h : Int) (hh : h = i-r+1) : i-h = r-1 := by
  omega

-- Every reflected endpoint reaches the negative threshold, including when
-- i+j is zero in the field: this count is an integer path statement.
theorem inverseHit (i j r : Int) (hj : r-1 <= j) :
    2*(r-1)-(i+j) <= -(i-r+1) := by
  omega

-- Replacing one or more larger selected letters by smaller unselected ones
-- strictly lowers the integer sum used in triangular straightening.
theorem replacementStrict (xs : List (Int × Int))
    (h : ∀ x ∈ xs, x.2 < x.1) (hne : xs ≠ []) :
    (xs.map Prod.snd).sum < (xs.map Prod.fst).sum := by
  induction xs with
  | nil => exact False.elim (hne rfl)
  | cons x xs ih =>
    have hx := h x (by simp)
    simp only [List.map_cons, List.sum_cons]
    by_cases hz : xs = []
    · subst xs
      simp_all
    · have hlt := ih (fun y hy => h y (by simp [hy])) hz
      omega

-- If the evaluated subset misses a pair, the two terms cancel before any
-- division. This elementary cancellation is valid even in characteristic 2.
theorem pairCancellation (xs : List Int) :
    (xs.map (fun x => x + (-x))).sum = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; omega

#print axioms reflectedCount
#print axioms inverseHit
#print axioms replacementStrict
#print axioms pairCancellation
end TwoRowSubset52
