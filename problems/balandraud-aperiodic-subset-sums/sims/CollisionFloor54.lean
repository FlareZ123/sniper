import Std

namespace CollisionFloor54

-- The integer tangent of the ordered-pair count x(x-1) at q and q+1.
theorem pair_tangent (x q : Int) :
    2*q*x - q*(q+1) ≤ x*(x-1) := by
  have h : 0 ≤ (x-q)*(x-q-1) := by
    by_cases h : x ≤ q
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
    · exact Int.mul_nonneg (by omega) (by omega)
  grind

-- Total ordered-pair count in the bins, over the integers.
def pairs : List Int → Int
  | [] => 0
  | x :: xs => x*(x-1) + pairs xs

-- Sum the tangent inequality over all bins. No positivity assumptions are
-- needed for this purely integer algebraic statement.
theorem sum_tangent (xs : List Int) (q : Int) :
    2*q*xs.sum - (Int.ofNat xs.length)*q*(q+1) ≤ pairs xs := by
  induction xs with
  | nil => simp [pairs]
  | cons x xs ih =>
    have hx := pair_tangent x q
    simp only [List.sum_cons, List.length_cons, pairs]
    grind

-- If p = c*q+s, the lower bound is c*q*(q-1)+2*s*q.
-- In the actual application 0 ≤ s < c and c is the number of bins.
theorem collision_floor (xs : List Int) (q s : Int)
    (h : xs.sum = (Int.ofNat xs.length)*q+s) :
    (Int.ofNat xs.length)*q*(q-1)+2*s*q ≤ pairs xs := by
  have hh := sum_tangent xs q
  rw [h] at hh
  grind

-- Exact attained value for a balanced occupancy list, provided all entries
-- are q or q+1. The equality has the same tangent as the lower bound.
theorem pair_tangent_equal (x q : Int) (h : x = q ∨ x = q+1) :
    x*(x-1) = 2*q*x-q*(q+1) := by
  rcases h with h | h <;> subst x <;> grind

theorem sum_tangent_equal (xs : List Int) (q : Int)
    (h : ∀ x ∈ xs, x=q ∨ x=q+1) :
    pairs xs = 2*q*xs.sum - (Int.ofNat xs.length)*q*(q+1) := by
  induction xs with
  | nil => simp [pairs]
  | cons x xs ih =>
    have hx := pair_tangent_equal x q (h x (by simp))
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons, List.length_cons, pairs]
    grind

theorem collision_floor_equal (xs : List Int) (q s : Int)
    (h : xs.sum = (Int.ofNat xs.length)*q+s)
    (hb : ∀ x ∈ xs, x=q ∨ x=q+1) :
    pairs xs = (Int.ofNat xs.length)*q*(q-1)+2*s*q := by
  have hh := sum_tangent_equal xs q hb
  rw [h] at hh
  grind

#print axioms pair_tangent
#print axioms sum_tangent
#print axioms collision_floor
#print axioms pair_tangent_equal
#print axioms sum_tangent_equal
#print axioms collision_floor_equal

end CollisionFloor54
