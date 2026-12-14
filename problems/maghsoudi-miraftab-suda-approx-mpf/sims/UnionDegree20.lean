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

/-- If every pair has a mixed walk, each vertex has two distinct
neighbors in the union of the two factor graphs. -/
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

end ExactTournamentFactor
