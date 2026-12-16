import Std

/-! Logical core of weighted exterior-sign comparison. Positive-support and
    tournament-matrix calculations are separate graph certificates. -/
namespace Agent79

-- A smaller support Q in a base B of order m+k has exterior sign sum
-- in B equal to 2*u-(m+k-j), after selecting one of the two orientations.
-- The extremality bound in the whole host implies the following lower bound.
theorem oriented_lower_bound (m k j u s : Int)
    (h : -(m-j-1) ≤ 2*u-(m+k-j)+s) : k+1-2*u ≤ s := by
  omega

-- The coefficient of each oriented constraint must be nonnegative.
theorem scale_lower_bound (a lo s : Int) (ha : 0 ≤ a) (h : lo ≤ s) :
    a*lo ≤ a*s := Int.mul_le_mul_of_nonneg_left h ha

-- A list of rows of already scaled lower bounds can be added.
def sumI : List Int → Int
  | [] => 0
  | x :: xs => x + sumI xs

theorem sum_lower_bounds (rows : List (Int × Int))
    (h : ∀ p ∈ rows, p.1 ≤ p.2) :
    sumI (rows.map Prod.fst) ≤ sumI (rows.map Prod.snd) := by
  induction rows with
  | nil => simp [sumI]
  | cons p ps ih =>
    simp only [List.map_cons, sumI]
    have hp : p.1 ≤ p.2 := h p (by simp)
    have hs : ∀ q ∈ ps, q.1 ≤ q.2 := fun q hq => h q (by simp [hq])
    have hh := ih hs
    omega

theorem sum_nonpositive (s : List Int) (h : ∀ x ∈ s, x ≤ 0) : sumI s ≤ 0 := by
  induction s with
  | nil => simp [sumI]
  | cons x xs ih =>
    simp only [sumI]
    have hx : x ≤ 0 := h x (by simp)
    have hs : ∀ y ∈ xs, y ≤ 0 := fun y hy => h y (by simp [hy])
    have hh := ih hs
    omega

-- A positive global lower bound on the weighted exterior sum forces a
-- vertex with strictly positive weighted payoff score (including empty exterior).
theorem weighted_witness (scores : List Int) (lower : Int)
    (hpos : 0 < lower) (hlo : lower ≤ sumI scores) :
    ∃ x ∈ scores, 0 < x := by
  classical
  by_cases h : ∃ x ∈ scores, 0 < x
  · exact h
  · have hn : ∀ x ∈ scores, x ≤ 0 := by
      intro x hx
      by_cases hxp : 0 < x
      · exact False.elim (h ⟨x, hx, hxp⟩)
      · omega
    have hh := sum_nonpositive scores hn
    omega

end Agent79
#print axioms Agent79.oriented_lower_bound
#print axioms Agent79.scale_lower_bound
#print axioms Agent79.sum_lower_bounds
#print axioms Agent79.sum_nonpositive
#print axioms Agent79.weighted_witness
