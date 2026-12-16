import Std

namespace CubicSupport100

-- Only the nonnegative integer support argument, not invariant theory.
def dot (xs : List Nat) := xs.foldr (· + ·) 0

theorem member_zero_of_dot_zero (xs : List Nat) (h : dot xs = 0) :
    ∀ x ∈ xs, x = 0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [dot, List.foldr_cons, Nat.add_eq_zero_iff] at h
    intro x hx
    rcases List.mem_cons.mp hx with e | e
    · exact e.trans h.1
    · exact ih h.2 x e

def cubic {n : Nat} (M : Fin n → Fin n → Nat) : Nat :=
  dot ((List.finRange n).flatMap fun i =>
    (List.finRange n).flatMap fun k =>
      (List.finRange n).map fun j => M i k * M k j * M i j)

def square {n : Nat} (M : Fin n → Fin n → Nat) (i j : Fin n) : Nat :=
  dot ((List.finRange n).map fun k => M i k * M k j)

theorem no_shortcut {n : Nat} (M : Fin n → Fin n → Nat)
    (h : cubic M = 0) (i k j : Fin n) :
    M i k * M k j * M i j = 0 := by
  apply member_zero_of_dot_zero _ h
  apply List.mem_flatMap.mpr
  refine ⟨i, ?_, ?_⟩
  · simp
  apply List.mem_flatMap.mpr
  refine ⟨k, ?_, ?_⟩
  · simp
  apply List.mem_map.mpr
  exact ⟨j, by simp, rfl⟩

theorem transitive_support_square_zero {n : Nat} (M : Fin n → Fin n → Nat)
    (hc : cubic M = 0)
    (ht : ∀ i k j, M i k ≠ 0 → M k j ≠ 0 → M i j ≠ 0) :
    ∀ i j, square M i j = 0 := by
  intro i j
  have hz : ∀ k : Fin n, M i k * M k j = 0 := by
    intro k
    by_cases hp : M i k * M k j = 0
    · exact hp
    · have hi : M i k ≠ 0 := fun h => hp (by simp [h])
      have hj : M k j ≠ 0 := fun h => hp (by simp [h])
      have hh := no_shortcut M hc i k j
      exact False.elim ((Nat.mul_ne_zero hp (ht i k j hi hj)) hh)
  unfold square dot
  induction List.finRange n with
  | nil => rfl
  | cons a l ih =>
    rw [List.map_cons, List.foldr_cons, hz a, ih]

theorem product_support_obstruction {n : Nat} (M : Fin n → Fin n → Nat)
    (hc : cubic M = 0) (i k j : Fin n)
    (h1 : M i k ≠ 0) (h2 : M k j ≠ 0) : M i j = 0 := by
  rcases Nat.mul_eq_zero.mp (no_shortcut M hc i k j) with hh | hh
  · exact False.elim ((Nat.mul_ne_zero h1 h2) hh)
  · exact hh

#print axioms no_shortcut
#print axioms transitive_support_square_zero
#print axioms product_support_obstruction
end CubicSupport100
