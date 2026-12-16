import Std

/-! Logical core of exterior-sign comparison. All sums are exact integers. -/
namespace MarginComparison42

theorem sum_le_of_pairwise (xs : List (Int × Int))
    (h : ∀ p ∈ xs, p.1 ≤ p.2) :
    (xs.map Prod.fst).sum ≤ (xs.map Prod.snd).sum := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
    have hp : p.1 ≤ p.2 := h p (by simp)
    have hx : ∀ q ∈ xs, q.1 ≤ q.2 := by
      intro q hq
      exact h q (by simp [hq])
    have hs := ih hx
    simp only [List.map_cons, List.sum_cons]
    omega

theorem comparison_impossible (xs : List (Int × Int)) (lo hi : Int)
    (gap : hi < lo) (lower : lo ≤ (xs.map Prod.fst).sum)
    (upper : (xs.map Prod.snd).sum ≤ hi)
    (pointwise : ∀ p ∈ xs, p.1 ≤ p.2) : False := by
  have h := sum_le_of_pairwise xs pointwise
  omega

#print axioms comparison_impossible

end MarginComparison42
