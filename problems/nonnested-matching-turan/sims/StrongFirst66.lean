import Std

namespace StrongFirst66

def used (t i : Nat) : Nat := if i < t then i else i+1

def missing (k x y : Nat) : Prop :=
  (1 ≤ x ∧ x < y ∧ y ≤ 3) ∨
  (1 ≤ x ∧ x ≤ 3 ∧ 5 ≤ y ∧ y ≤ 2*(k/2)+1 ∧ y%2 = 1) ∨
  (1 ≤ x ∧ x ≤ 2 ∧ y = 2*(k/2)+2) ∨
  (k%2 = 1 ∧ 1 ≤ x ∧ x ≤ 2 ∧ y = 2*(k/2)+3)

theorem used_bounds (t i : Nat) : i ≤ used t i ∧ used t i ≤ i+1 := by
  unfold used
  split <;> omega

theorem used_of_lt (t i : Nat) (h : i < t) : used t i = i := by simp [used,h]

theorem used_of_ge (t i : Nat) (h : t ≤ i) : used t i = i+1 := by
  simp [used, show ¬ i < t by omega]

theorem used_mono (t i j : Nat) (h : i < j) : used t i < used t j := by
  unfold used
  split <;> split <;> omega

theorem odd_hit (k x y : Nat) (hx : 1 ≤ x ∧ x ≤ 3) (hxy : x < y)
    (hy : 3 ≤ y ∧ y ≤ 2*(k/2)+1 ∧ y%2 = 1) : missing k x y := by
  by_cases h : y ≤ 3
  · exact Or.inl ⟨hx.1, hxy, h⟩
  · exact Or.inr (Or.inl ⟨hx.1, hx.2, by omega, hy.2.1, hy.2.2⟩)

-- t is the unique omitted vertex; a is the size of the first crossing block.
theorem first_block_hit (k a t : Nat) (hk : 2 ≤ k) (ha : 1 ≤ a ∧ a ≤ k)
    (ht : 1 ≤ t) : ∃ i, 1 ≤ i ∧ i ≤ a ∧ missing k (used t i) (used t (a+i)) := by
  have b1 := used_bounds t 1
  have b2 := used_bounds t 2
  by_cases h1 : a = 1
  · subst a
    refine ⟨1, by omega, by omega, Or.inl ?_⟩
    change 1 ≤ used t 1 ∧ used t 1 < used t 2 ∧ used t 2 ≤ 3
    exact ⟨by omega, used_mono t 1 2 (by omega), by omega⟩
  have ha2 : 2 ≤ a := by omega
  by_cases he : a%2 = 0
  · by_cases ht1 : a+1 < t
    · refine ⟨1, by omega, by omega, odd_hit k _ _ (by omega) (used_mono t 1 (a+1) (by omega)) ?_⟩
      rw [used_of_lt t (a+1) ht1]
      omega
    · by_cases htop : a = 2*(k/2)
      · refine ⟨1, by omega, by omega, Or.inr (Or.inr (Or.inl ?_))⟩
        rw [used_of_ge t (a+1) (by omega)]
        exact ⟨by omega, by omega, by omega⟩
      · refine ⟨2, by omega, by omega, odd_hit k _ _ (by omega) (used_mono t 2 (a+2) (by omega)) ?_⟩
        rw [used_of_ge t (a+2) (by omega)]
        omega
  · have hao : a%2 = 1 := by omega
    have ha3 : 3 ≤ a := by omega
    by_cases htop : a = 2*(k/2)+1
    · have hko : k%2=1 := by omega
      by_cases hleft : t ≤ a+1
      · refine ⟨1, by omega, by omega, Or.inr (Or.inr (Or.inr ?_))⟩
        rw [used_of_ge t (a+1) (by omega)]
        exact ⟨hko, by omega, by omega, by omega⟩
      · by_cases hright : a+2 < t
        · refine ⟨2, by omega, by omega, Or.inr (Or.inr (Or.inr ?_))⟩
          rw [used_of_lt t 2 (by omega), used_of_lt t (a+2) hright]
          exact ⟨hko, by omega, by omega, by omega⟩
        · refine ⟨1, by omega, by omega, Or.inr (Or.inr (Or.inl ?_))⟩
          rw [used_of_lt t (a+1) (by omega)]
          exact ⟨by omega, by omega, by omega⟩
    · by_cases hleft : t ≤ a+1
      · refine ⟨1, by omega, by omega, odd_hit k _ _ (by omega) (used_mono t 1 (a+1) (by omega)) ?_⟩
        rw [used_of_ge t (a+1) (by omega)]
        omega
      · by_cases hright : a+2 < t
        · refine ⟨2, by omega, by omega, odd_hit k _ _ (by omega) (used_mono t 2 (a+2) (by omega)) ?_⟩
          rw [used_of_lt t (a+2) hright]
          omega
        · by_cases htop2 : a = 2*(k/2)-1
          · refine ⟨2, by omega, by omega, Or.inr (Or.inr (Or.inl ?_))⟩
            rw [used_of_lt t 2 (by omega), used_of_ge t (a+2) (by omega)]
            exact ⟨by omega, by omega, by omega⟩
          · refine ⟨3, by omega, by omega, odd_hit k _ _ ?_ (used_mono t 3 (a+3) (by omega)) ?_⟩
            · rw [used_of_lt t 3 (by omega)]; omega
            · rw [used_of_ge t (a+3) (by omega)]; omega

-- The exact number of missing edges is 3*(k/2)+2+2*(k%2).
-- This is the symbolic count of the disjoint families, including the last odd layer.
theorem surplus_count (k : Nat) (hk : 2 ≤ k) :
    2*k+1 = (3*(k/2)+2+2*(k%2)) + (k/2-1) := by omega

#print axioms used_bounds
#print axioms used_mono
#print axioms odd_hit
#print axioms first_block_hit
#print axioms surplus_count
end StrongFirst66
