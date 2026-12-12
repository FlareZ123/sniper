import Std

namespace C4RepeatedElim
variable {Q : Type} [DecidableEq Q]

theorem split_length (Z A : List Q) :
    (Z.filter (fun a => decide (a ∈ A))).length +
      (Z.filter (fun a => decide (a ∉ A))).length = Z.length := by
  induction Z with
  | nil => simp
  | cons a Z ih =>
    by_cases ha : a ∈ A
    · simp [ha] at *; omega
    · simp [ha] at *; omega

-- Additional diagonal worlds impose union-membership demands, not separate
-- demands on the two opposite players. Forced lists may overlap each other.
theorem diagonal_iff (P R Z : List Q) (s t : Nat)
    (hP : P.Nodup) (hR : R.Nodup) (hZ : Z.Nodup)
    (hPZ : ∀ a ∈ Z, a ∉ P) (hRZ : ∀ a ∈ Z, a ∉ R) :
    (∃ A C : List Q, P ⊆ A ∧ R ⊆ C ∧ A.length ≤ s ∧ C.length ≤ t ∧
      (∀ a ∈ Z, a ∈ A ∨ a ∈ C)) ↔
    (P.length ≤ s ∧ R.length ≤ t ∧ P.length + R.length + Z.length ≤ s + t) := by
  constructor
  · rintro ⟨A,C,hPA,hRC,hA,hC,hcov⟩
    let X := Z.filter (fun a => decide (a ∈ A))
    let Y := Z.filter (fun a => decide (a ∉ A))
    have hx : ∀ a, a ∈ X ↔ a ∈ Z ∧ a ∈ A := by intro a; simp [X]
    have hy : ∀ a, a ∈ Y ↔ a ∈ Z ∧ a ∉ A := by intro a; simp [Y]
    have ndX : (P ++ X).Nodup := by
      apply List.nodup_append.mpr
      refine ⟨hP, List.Pairwise.sublist List.filter_sublist hZ, ?_⟩
      intro a ha b hb he
      subst b
      exact hPZ a ((hx a).mp hb).1 ha
    have ndY : (R ++ Y).Nodup := by
      apply List.nodup_append.mpr
      refine ⟨hR, List.Pairwise.sublist List.filter_sublist hZ, ?_⟩
      intro a ha b hb he
      subst b
      exact hRZ a ((hy a).mp hb).1 ha
    have subX : P ++ X ⊆ A := by
      intro a ha
      rcases List.mem_append.mp ha with ha | ha
      · exact hPA ha
      · exact ((hx a).mp ha).2
    have subY : R ++ Y ⊆ C := by
      intro a ha
      rcases List.mem_append.mp ha with ha | ha
      · exact hRC ha
      · obtain ⟨hz,hn⟩ := (hy a).mp ha
        exact (hcov a hz).resolve_left hn
    have hlenX := Nat.le_trans (ndX.length_le_of_subset subX) hA
    have hlenY := Nat.le_trans (ndY.length_le_of_subset subY) hC
    simp only [List.length_append] at hlenX hlenY
    have hsplit : X.length + Y.length = Z.length := split_length Z A
    omega
  · rintro ⟨hp,hr,ht⟩
    let n := s - P.length
    refine ⟨P ++ Z.take n, R ++ Z.drop n, ?_, ?_, ?_, ?_, ?_⟩
    · intro a ha; exact List.mem_append.mpr (Or.inl ha)
    · intro a ha; exact List.mem_append.mpr (Or.inl ha)
    · simp [n, List.length_take]; omega
    · simp [n, List.length_drop]; omega
    · intro a ha
      have hm : a ∈ Z.take n ++ Z.drop n := by simpa only [List.take_append_drop] using ha
      rcases List.mem_append.mp hm with hm | hm
      · exact Or.inl (List.mem_append.mpr (Or.inr hm))
      · exact Or.inr (List.mem_append.mpr (Or.inr hm))

#print axioms diagonal_iff
end C4RepeatedElim
