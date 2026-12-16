import Std

namespace HierarchicalMoments31

-- Finite independent sums: arithmetic part of eliminating sibling binders.
theorem sum_map_mul_right (xs : List Nat) (k : Nat) :
    (xs.map (fun x => x*k)).sum = xs.sum*k := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.add_mul]

theorem sum_map_mul_left (xs : List Nat) (k : Nat) :
    (xs.map (fun x => k*x)).sum = k*xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.mul_add]

def independent (xs ys : List Nat) : List Nat :=
  xs.flatMap (fun x => ys.map (fun y => x*y))

theorem independent_sum (xs ys : List Nat) :
    (independent xs ys).sum = xs.sum*ys.sum := by
  induction xs with
  | nil => simp [independent]
  | cons x xs ih =>
    unfold independent at ih ⊢
    simp [List.sum_append, sum_map_mul_left, ih, Nat.add_mul]

-- Multiple sibling index binders, each with a separate independent range.
def assignmentWeights : List (List Nat) → List Nat
  | [] => [1]
  | xs::xss => independent xs (assignmentWeights xss)

def productOfSums : List (List Nat) → Nat
  | [] => 1
  | xs::xss => xs.sum * productOfSums xss

theorem eliminate_siblings (xss : List (List Nat)) :
    (assignmentWeights xss).sum = productOfSums xss := by
  induction xss with
  | nil => rfl
  | cons xs xss ih => simp [assignmentWeights, productOfSums, independent_sum, ih]

-- The sibling ranges may have weights depending on a fixed ancestor index.
-- Eliminating them pointwise before summing over the ancestor is exact.
theorem eliminate_then_sum {A : Type} (ancestors : List A)
    (weights : A → List (List Nat)) :
    (ancestors.map (fun a => (assignmentWeights (weights a)).sum)).sum =
      (ancestors.map (fun a => productOfSums (weights a))).sum := by
  simp [eliminate_siblings]

-- Depth-two quadratic cone; multiply the rational basis coefficients by 2.
-- A: diagonal square, B: different leaves in same group, C: different groups.
theorem depth_two_quadratic (A B C : Int) :
    (0 ≤ C ∧ 0 ≤ B-C ∧ 0 ≤ 2*A-B) ↔ (0 ≤ C ∧ C ≤ B ∧ B ≤ 2*A) := by
  omega

-- The coefficients can be reconstructed without division after clearing 2.
theorem quadratic_reconstruction (A B C : Int) :
    (2*A-B)+(B-C)+C = 2*A ∧ (B-C)+C = B := by
  omega

end HierarchicalMoments31

#print axioms HierarchicalMoments31.sum_map_mul_right
#print axioms HierarchicalMoments31.sum_map_mul_left
#print axioms HierarchicalMoments31.independent_sum
#print axioms HierarchicalMoments31.eliminate_siblings
#print axioms HierarchicalMoments31.eliminate_then_sum
#print axioms HierarchicalMoments31.depth_two_quadratic
#print axioms HierarchicalMoments31.quadratic_reconstruction
