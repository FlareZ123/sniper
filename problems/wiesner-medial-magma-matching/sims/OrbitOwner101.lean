import Std

namespace OrbitOwner101

-- At most three relative equations can serve four combinations of owners.
def relativeTag (i j : Bool) : Fin 3 :=
  if i = j then 0 else if i then 2 else 1

theorem relative_tags :
    relativeTag false false = 0 ∧ relativeTag true true = 0 ∧
    relativeTag false true = 1 ∧ relativeTag true false = 2 := by decide

-- Fin.ext is used to transfer a value equality to an equality of labels.
theorem four_owners_three_labels {L : Type} (root : Fin 3 → L)
    (ownerA ownerB : L → Bool) :
    ¬ (∀ i j : Bool, ∃ k : Fin 3,
      ownerA (root k) = i ∧ ownerB (root k) = j) := by
  intro h
  obtain ⟨k00, a00, b00⟩ := h false false
  obtain ⟨k01, a01, b01⟩ := h false true
  obtain ⟨k10, a10, b10⟩ := h true false
  obtain ⟨k11, a11, b11⟩ := h true true
  have n01 : k00.val ≠ k01.val := by
    intro eq
    have e : k00 = k01 := Fin.ext eq
    rw [e, b01] at b00
    contradiction
  have n02 : k00.val ≠ k10.val := by
    intro eq
    have e : k00 = k10 := Fin.ext eq
    rw [e, a10] at a00
    contradiction
  have n03 : k00.val ≠ k11.val := by
    intro eq
    have e : k00 = k11 := Fin.ext eq
    rw [e, a11] at a00
    contradiction
  have n12 : k01.val ≠ k10.val := by
    intro eq
    have e : k01 = k10 := Fin.ext eq
    rw [e, a10] at a01
    contradiction
  have n13 : k01.val ≠ k11.val := by
    intro eq
    have e : k01 = k11 := Fin.ext eq
    rw [e, a11] at a01
    contradiction
  have n23 : k10.val ≠ k11.val := by
    intro eq
    have e : k10 = k11 := Fin.ext eq
    rw [e, b11] at b10
    contradiction
  omega

-- A repeated relative ratio (order two) only reduces the number of labels.
theorem two_labels_not_four {L : Type} (root : Fin 2 → L)
    (ownerA ownerB : L → Bool) :
    ¬ (∀ i j : Bool, ∃ k : Fin 2,
      ownerA (root k) = i ∧ ownerB (root k) = j) := by
  intro h
  apply four_owners_three_labels
    (fun k : Fin 3 => root (if k.val = 1 then 1 else 0)) ownerA ownerB
  intro i j
  obtain ⟨k, ha, hb⟩ := h i j
  have he : (if k.val = 1 then (1 : Fin 2) else 0) = k := by
    apply Fin.ext
    split <;> simp_all <;> omega
  refine ⟨⟨k.val, by omega⟩, ?_, ?_⟩
  · simpa only [he] using ha
  · simpa only [he] using hb

-- Cube comparison: F >= (1 + 1/g)g^(2/3) gives F^3 >= (g+1)^3/g.
theorem order_four_cube : 125 * 4 < 8 * (4 + 1)^3 := by decide

theorem order_five_cube : 125 * 5 < 8 * (5 + 1)^3 := by decide

#print axioms relative_tags
#print axioms four_owners_three_labels
#print axioms two_labels_not_four
#print axioms order_four_cube
#print axioms order_five_cube

end OrbitOwner101
