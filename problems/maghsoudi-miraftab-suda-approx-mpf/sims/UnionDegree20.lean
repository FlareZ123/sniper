import Std

namespace ExactTournamentFactor

variable {α : Type}
variable (B C : α → α → Prop)

def Adjacent (v w : α) : Prop := B v w ∨ C v w

/-- The anticommutator identity BC + CB = J - I, together with
looplessness, says every distinct pair has a mixed walk with an
intermediate vertex different from both endpoints. -/
def MixedWalk : Prop :=
  ∀ v u, v ≠ u → ∃ w, w ≠ v ∧ w ≠ u ∧
    ((B v w ∧ C w u) ∨ (C v w ∧ B w u))

theorem every_vertex_has_two_distinct_union_neighbors
    (hwalk : MixedWalk B C)
    (hlarge : ∀ v : α, ∃ u : α, u ≠ v) :
    ∀ v : α, ∃ w x : α,
      w ≠ x ∧ w ≠ v ∧ x ≠ v ∧ Adjacent B C v w ∧ Adjacent B C v x := by
  intro v
  obtain ⟨u, huv⟩ := hlarge v
  obtain ⟨w, hwv, hwu, hpw⟩ := hwalk v u huv.symm
  have hwadj : Adjacent B C v w := by
    rcases hpw with ⟨hB, _⟩ | ⟨hC, _⟩
    · exact Or.inl hB
    · exact Or.inr hC
  obtain ⟨x, hxv, hxw, hpx⟩ := hwalk v w hwv.symm
  have hxadj : Adjacent B C v x := by
    rcases hpx with ⟨hB, _⟩ | ⟨hC, _⟩
    · exact Or.inl hB
    · exact Or.inr hC
  exact ⟨w, x, hxw.symm, hwv, hxv, hwadj, hxadj⟩

/-- A vertex of union-degree two cannot have one incident edge of each
factor color. This is the local obstruction used in the sharper degree bound. -/
theorem no_mixed_two_neighbor_colors
    (hwalk : MixedWalk B C)
    (hBsymm : ∀ v w, B v w → B w v)
    (hdisjoint : ∀ v w, ¬ (B v w ∧ C v w))
    {v a b : α} (hva : v ≠ a) (hvb : v ≠ b)
    (hBva : B v a) (hCvb : C v b)
    (honly : ∀ x, Adjacent B C v x → x = a ∨ x = b) : False := by
  have hnotBvb : ¬ B v b := by
    intro h
    exact hdisjoint v b ⟨h, hCvb⟩
  have hnotCva : ¬ C v a := by
    intro h
    exact hdisjoint v a ⟨hBva, h⟩
  obtain ⟨w, hwv, hwa, hp1⟩ := hwalk v a hva
  have hwadj : Adjacent B C v w := by
    rcases hp1 with ⟨hB, _⟩ | ⟨hC, _⟩
    · exact Or.inl hB
    · exact Or.inr hC
  have hwb : w = b := by
    rcases honly w hwadj with h | h
    · exact (hwa h).elim
    · exact h
  subst w
  have hBba : B b a := by
    rcases hp1 with ⟨hB, hC⟩ | ⟨hC, hB⟩
    · exact (hnotBvb hB).elim
    · exact hB
  obtain ⟨x, hxv, hxb, hp2⟩ := hwalk v b hvb
  have hxadj : Adjacent B C v x := by
    rcases hp2 with ⟨hB, _⟩ | ⟨hC, _⟩
    · exact Or.inl hB
    · exact Or.inr hC
  have hxa : x = a := by
    rcases honly x hxadj with h | h
    · exact h
    · exact (hxb h).elim
  subst x
  have hCab : C a b := by
    rcases hp2 with ⟨hB, hC⟩ | ⟨hC, hB⟩
    · exact hC
    · exact (hnotCva hC).elim
  exact hdisjoint a b ⟨hBsymm b a hBba, hCab⟩

end ExactTournamentFactor

#print axioms ExactTournamentFactor.every_vertex_has_two_distinct_union_neighbors
#print axioms ExactTournamentFactor.no_mixed_two_neighbor_colors
