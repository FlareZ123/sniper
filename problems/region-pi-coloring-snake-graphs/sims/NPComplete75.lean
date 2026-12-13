import Std

namespace NPComplete75

-- Finite saturation lemma, for a list of distinct signatures exhausting capacity.
theorem saturation {A : Type} (used allowed : List A) (hn : used.Nodup)
    (hs : used ⊆ allowed) (hl : allowed.length ≤ used.length) : allowed ⊆ used := by
  classical
  intro a ha
  by_cases hm : a ∈ used
  · exact hm
  · have hn' : (a :: used).Nodup := List.nodup_cons.mpr ⟨hm, hn⟩
    have hs' : a :: used ⊆ allowed := by
      intro b hb
      rcases List.mem_cons.mp hb with rfl | hb
      · exact ha
      · exact hs hb
    have hl' := hn'.length_le_of_subset hs'
    simp at hl'
    omega

-- The two large groups cannot have one center color.
theorem dummy_distinct_count (m t s : Int) (hm : m > 0) (ht : t = 2*s+1) :
    2*(s+m) > t+m-1 := by omega

theorem dummy_triple_capacity (m t s : Int) :
    t*(s+m) = t*s+t*m := by simp [Int.mul_add]

-- Double the total number of leaves: all unordered color pairs are exhausted.
theorem leaf_capacity (r s : Int) :
    2*((2*s+1)+(2*r+1)+(2*s+1)*s+(2*r+1)*((2*s+1)+r)) =
      ((2*s+1)+(2*r+1)+1)*((2*s+1)+(2*r+1)) := by
  grind [Int.mul_add, Int.add_mul, Int.mul_comm, Int.mul_assoc]

-- The allowed free-color loads form an interval narrower than a scale unit.
theorem interval_unique (M B a r t : Int) (hM : M > 2*r) (hr : r ≥ 0)
    (ht : t+r = M*B) (hlo : t ≤ M*a) (hhi : M*a ≤ t+2*r) : a = B := by
  have hmpos : 0 < M := by omega
  by_cases hab : a < B
  · have h1 : a+1 ≤ B := by omega
    have h2 := Int.mul_le_mul_of_nonneg_left h1 (Int.le_of_lt hmpos)
    rw [Int.mul_add, Int.mul_one] at h2
    omega
  · by_cases hba : B < a
    · have h1 : B+1 ≤ a := by omega
      have h2 := Int.mul_le_mul_of_nonneg_left h1 (Int.le_of_lt hmpos)
      rw [Int.mul_add, Int.mul_one] at h2
      omega
    · omega

-- Padding triples (3B-2,3B+1,3B+1) lie strictly in the required window.
theorem padding_window (B : Int) (hB : B ≥ 3) :
    9*B < 4*(3*B-2) ∧ 2*(3*B-2)<9*B ∧
    9*B < 4*(3*B+1) ∧ 2*(3*B+1)<9*B := by omega

theorem padding_sum (B : Int) : (3*B-2)+(3*B+1)+(3*B+1)=9*B := by omega

theorem padding_residues (B : Int) :
    (3*B-2)%3=1 ∧ (3*B+1)%3=1 ∧ (9*B)%3=0 := by omega

theorem no_mixed_padding (p : Int) (hp : 0 ≤ p) (h3 : p ≤ 3) (hmod : p%3=0) :
    p=0 ∨ p=3 := by omega

theorem scaled_item_has_dummy (m a r : Int) (hm : m ≥ 7) (ha : a ≥ 1)
    (hr : m=2*r+1) : (2*m)*a > r := by
  have h := Int.mul_le_mul_of_nonneg_left ha (show 0 ≤ 2*m by omega)
  rw [Int.mul_one] at h
  omega

#print axioms saturation
#print axioms dummy_distinct_count
#print axioms dummy_triple_capacity
#print axioms leaf_capacity
#print axioms interval_unique
#print axioms padding_window
#print axioms padding_sum
#print axioms padding_residues
#print axioms no_mixed_padding
#print axioms scaled_item_has_dummy
end NPComplete75
