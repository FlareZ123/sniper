import Lean

/-!
# Low-fibre vertex-cover budget for proper hat guessing

Fix a rim position and a repeated-neighbour colour. A low-view rule is a
function from the seven possible hub colours to the seven possible guesses.
Its output fibres partition those seven hub colours. If every four-colour
demand graph `E b` must be covered by the fibre producing `b`, then the sum
of any valid lower bounds on the vertex-cover sizes is at most seven.

This lemma is independent of the high-rule construction. It formalizes the
finite combinatorial gate used when projecting the four-colour stratum onto
the low-view rules.
-/

namespace W5LowFiberBudget

variable {α β : Type} [Fintype α] [Fintype β]

/-- The inputs on which the low-view rule guesses `b`. -/
def fiber (g : α → β) (b : β) : Finset α :=
  Finset.univ.filter (fun x => g x = b)

/-- A set of inputs meeting every edge of a finite demand graph. -/
def IsVertexCover [DecidableEq α]
    (E : Finset (α × α)) (M : Finset α) : Prop :=
  ∀ e ∈ E, e.1 ∈ M ∨ e.2 ∈ M

/-- The fibres of a function partition its domain, counted with multiplicity. -/
theorem sum_fiber_card [DecidableEq β] (g : α → β) :
    (∑ b : β, (fiber g b).card) = Fintype.card α := by
  classical
  let e : (Σ b : β, {x : α // g x = b}) ≃ α where
    toFun := fun s => s.2.1
    invFun := fun x => ⟨g x, ⟨x, rfl⟩⟩
    left_inv := by
      rintro ⟨b, ⟨x, hx⟩⟩
      cases hx
      rfl
    right_inv := by
      intro x
      rfl
  calc
    (∑ b : β, (fiber g b).card)
        = ∑ b : β, Fintype.card {x : α // g x = b} := by
            simp [fiber]
    _ = Fintype.card (Σ b : β, {x : α // g x = b}) := by
          symm
          exact Fintype.card_sigma
    _ = Fintype.card α := Fintype.card_congr e

/--
If each output fibre covers its demand graph, and `tau b` is a lower bound
for the size of every vertex cover of that graph, then the total cover-number
budget cannot exceed the number of hub inputs.
-/
theorem vertex_cover_budget [DecidableEq α] [DecidableEq β]
    (g : α → β)
    (E : β → Finset (α × α))
    (tau : β → Nat)
    (hcover : ∀ b, IsVertexCover (E b) (fiber g b))
    (hlower : ∀ b (M : Finset α), IsVertexCover (E b) M → tau b ≤ M.card) :
    (∑ b : β, tau b) ≤ Fintype.card α := by
  calc
    (∑ b : β, tau b) ≤ ∑ b : β, (fiber g b).card := by
      apply Finset.sum_le_sum
      intro b hb
      exact hlower b (fiber g b) (hcover b)
    _ = Fintype.card α := sum_fiber_card g

/-- A nonempty demand graph forces its covering fibre to be nonempty. -/
theorem fiber_nonempty_of_cover [DecidableEq α] [DecidableEq β]
    (g : α → β) (b : β) (E : Finset (α × α))
    (hE : E.Nonempty)
    (hcover : IsVertexCover E (fiber g b)) :
    (fiber g b).Nonempty := by
  obtain ⟨e, he⟩ := hE
  rcases hcover e he with hleft | hright
  · exact ⟨e.1, hleft⟩
  · exact ⟨e.2, hright⟩

/-- If every demand graph is nonempty, the low rule is surjective. -/
theorem surjective_of_nonempty_demands [DecidableEq α] [DecidableEq β]
    (g : α → β)
    (E : β → Finset (α × α))
    (hcover : ∀ b, IsVertexCover (E b) (fiber g b))
    (hnonempty : ∀ b, (E b).Nonempty) :
    Function.Surjective g := by
  intro b
  obtain ⟨e, he⟩ := hnonempty b
  rcases hcover b e he with hleft | hright
  · exact ⟨e.1, (Finset.mem_filter.mp hleft).2⟩
  · exact ⟨e.2, (Finset.mem_filter.mp hright).2⟩

end W5LowFiberBudget
