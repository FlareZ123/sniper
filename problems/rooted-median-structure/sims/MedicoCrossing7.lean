import MedicoBalanced7

/- Exact face-edge crossing characterization of Hamming isometry.
The interval form below is equivalent to the fixed-face formulation:
any two opposite-side vertices have their interval contained in the face. -/
namespace MedicoCrossing7
open MedicoBalanced7

def Between {n} (x y z : Bits n) : Prop := ∀ j, x j = y j → z j = x j

def Crossing {n} (F : Family n) : Prop :=
  ∀ x y, F x → F y → ∀ i, x i ≠ y i →
    ∃ z, F z ∧ F (flip z i) ∧ Between x y z ∧ z i = x i

theorem between_left {n} (x y : Bits n) : Between x y x := by intro j h; rfl

theorem between_flip {n} {x y z : Bits n} (hz : Between x y z) {i : Fin n}
    (hi : z i ≠ y i) : Between x y (flip z i) := by
  intro j hj
  by_cases e : j = i
  · subst j; exact False.elim (hi ((hz i hj).trans hj))
  · simpa [MedicoBalanced7.flip,e] using hz j hj

theorem diff_incl {n} {x y z : Bits n} (hz : Between x y z) : incl (diff x z) (diff x y) := by
  intro j hj
  by_cases e : x j = y j
  · have hh := hz j e
    simp [diff,hh] at hj
  · cases hx : x j <;> cases hy : y j <;> simp_all [diff]

theorem firststep_crossing {n} {F : Family n} (step : FirstStep F) : Crossing F := by
  intro x y hx hy i hi
  have go : ∀ m : Nat, ∀ z : Bits n, wt (diff z y) = m → F z → Between x y z → z i = x i →
      ∃ u, F u ∧ F (flip u i) ∧ Between x y u ∧ u i = x i := by
    intro m; induction m using Nat.strongRecOn with
    | ind m ih =>
      intro z hw hz hbet hzi
      have hne : z ≠ y := by intro e; subst z; exact hi hzi.symm
      obtain ⟨j,hj,hF⟩ := step z y hz hy hne
      by_cases e : j = i
      · subst j; exact ⟨z,hz,hF,hbet,hzi⟩
      · have hb := between_flip hbet hj
        have hs : flip z j i = x i := by simpa [MedicoBalanced7.flip,Ne.symm e] using hzi
        have hlt := distance_decreases z y j hj
        exact ih _ (by omega) _ rfl hF hb hs
  exact go _ x rfl hx (between_left x y) rfl

theorem crossing_firststep {n} {F : Family n} (cross : Crossing F) : FirstStep F := by
  classical
  have go : ∀ m : Nat, ∀ x y : Bits n, wt (diff x y) = m → F x → F y → x ≠ y →
      ∃ i, x i ≠ y i ∧ F (flip x i) := by
    intro m; induction m using Nat.strongRecOn with
    | ind m ih =>
      intro x y hw hx hy hne
      have hh : ∃ i, x i ≠ y i := by
        apply Classical.byContradiction
        intro hn
        apply hne; funext j
        apply Classical.byContradiction
        intro h
        exact hn ⟨j,h⟩
      obtain ⟨i,hi⟩ := hh
      obtain ⟨z,hz,hF,hbet,hzi⟩ := cross x y hx hy i hi
      by_cases e : z = x
      · subst z; exact ⟨i,hi,hF⟩
      · have hsub := diff_incl hbet
        have h0 : diff x z i = false := by simp [diff,hzi]
        have h1 : diff x y i = true := by cases hx : x i <;> cases hy : y i <;> simp_all [diff]
        have hlt := wtL_lt (List.finRange n) hsub (List.mem_finRange i) h0 h1
        obtain ⟨j,hj,hstep⟩ := ih _ (by unfold wt at hw ⊢; omega) x z rfl hx hz (Ne.symm e)
        have hxy : x j ≠ y j := by intro h; exact hj (hbet j h).symm
        exact ⟨j,hxy,hstep⟩
  intro x y hx hy hne
  exact go _ x y rfl hx hy hne

theorem firststep_iff_crossing {n} {F : Family n} : FirstStep F ↔ Crossing F :=
  ⟨firststep_crossing, crossing_firststep⟩

#print axioms firststep_crossing
#print axioms crossing_firststep
#print axioms firststep_iff_crossing
end MedicoCrossing7
