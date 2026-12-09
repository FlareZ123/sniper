import Std

namespace AUCubicSparsity77

abbrev I := Fin 3

def basis (i k : I) : Nat := if i = k then 1 else 0

def entryWeight (i j k : I) : Nat := basis i k + basis j k

def rot (i k : I) : I := ⟨(i.val+k.val)%3, by omega⟩

-- The three transpositions are precisely the reflections about their fixed index.
def reflection (f i : I) : I := ⟨(2*f.val+3-i.val)%3, by omega⟩

theorem reflection_fixed_iff : ∀ f i : I, reflection f i = i ↔ f = i := by decide

theorem conjugate_reflection : ∀ f i k : I,
    reflection (rot f k) (rot i k) = rot (reflection f i) k := by decide

theorem no_double_fixed : ∀ f i k l : I, k ≠ l →
    ¬ (reflection (rot f k) i = i ∧ reflection (rot f l) i = i) := by decide

theorem distinct_columns_distinct_weight : ∀ i j m : I, j ≠ m →
    ∃ k : I, entryWeight i j k ≠ entryWeight i m k := by decide

theorem same_column_same_weight : ∀ i j l : I,
    (∀ k : I, entryWeight i j k = entryWeight l j k) → i = l := by decide

theorem two_surviving_planes : ∀ j : I,
    ∃ k l : I, k ≠ j ∧ l ≠ j ∧ k ≠ l := by decide

-- Pure finite core of the UFD argument: a matching row with equal entry weight
-- in each of the two planes retaining a column would be fixed in both.
theorem no_irreducible_entry_matching : ∀ f i j : I,
    ¬ (∀ k : I, k ≠ j →
      ∀ a : I, entryWeight i j a = entryWeight (reflection (rot f k) i) j a) := by decide

#print axioms reflection_fixed_iff
#print axioms conjugate_reflection
#print axioms no_double_fixed
#print axioms distinct_columns_distinct_weight
#print axioms same_column_same_weight
#print axioms two_surviving_planes
#print axioms no_irreducible_entry_matching

end AUCubicSparsity77
