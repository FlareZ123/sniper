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


namespace W5LowFiberBudget.XorObstruction

/-- The eight colours are the vectors of `F₂³`, represented by `Fin 8`. -/
abbrev Color := Fin 8

/-- Bitwise addition in `F₂³`. The modulus is redundant but makes the `Fin 8` bound explicit. -/
def xor8 (x y : Color) : Color :=
  ⟨Nat.xor x.val y.val % 8, Nat.mod_lt _ (by decide)⟩

def xor3 (x y z : Color) : Color := xor8 (xor8 x y) z

/-- The four high rim players all miss hub colour `h` on rim word `(b,a,c,d,a)`. -/
def highMisses (a b c d h : Color) : Prop :=
  xor3 h b c ≠ a ∧
  xor3 h a d ≠ c ∧
  xor3 h c a ≠ d ∧
  xor3 h d b ≠ a

/--
For every two distinct possible hub colours outside `{a,b}`, there is a
proper four-colour rim word `(b,a,c,d,a)` on which all four high players
using the common XOR rule miss both hub colours. This is the affine-plane
coset obstruction, checked exhaustively in the eight-point algebra.
-/
theorem xor_four_color_pair_demand :
    ∀ a b h k : Color,
      a ≠ b → a ≠ h → a ≠ k → b ≠ h → b ≠ k → h ≠ k →
      ∃ c d : Color,
        c ≠ a ∧ c ≠ b ∧ c ≠ h ∧ c ≠ k ∧
        d ≠ a ∧ d ≠ b ∧ d ≠ h ∧ d ≠ k ∧ c ≠ d ∧
        highMisses a b c d h ∧ highMisses a b c d k := by
  decide

/-- Hub colours other than the fixed repeated-neighbour colour. -/
abbrev Hub (a : Color) := {h : Color // h ≠ a}

/-- The complete demand graph on the six hub colours other than `b`. -/
def completeDemand {a : Color} (b : Hub a) : Finset (Hub a × Hub a) :=
  Finset.univ.filter (fun e => e.1 ≠ b ∧ e.2 ≠ b ∧ e.1 ≠ e.2)

/-- A low rule must hit at least one endpoint of every demanded pair. -/
def IsPairCoveringLow {a : Color} (g : Hub a → Hub a) : Prop :=
  ∀ b h k : Hub a, h ≠ b → k ≠ b → h ≠ k → g h = b ∨ g k = b

/-- A four-colour-safe low rule must meet every edge of the complete demand graph. -/
theorem pair_covering_low_covers {a : Color} (g : Hub a → Hub a)
    (hsafe : IsPairCoveringLow g) :
    ∀ b : Hub a, IsVertexCover (completeDemand b) (fiber g b) := by
  intro b e he
  have he' := Finset.mem_filter.mp he
  rcases he' with ⟨_, ⟨h₁, h₂, h₃⟩⟩
  rcases hsafe b e.1 e.2 h₁ h₂ h₃ with hleft | hright
  · left
    simp [fiber, hleft]
  · right
    simp [fiber, hright]

/-- Every vertex cover of a complete graph on the six non-`b` hub colours has size at least five. -/
theorem complete_demand_cover_lower_bound :
    ∀ (a : Color) (b : Hub a) (M : Finset (Hub a)),
      IsVertexCover (completeDemand b) M → 5 ≤ M.card := by
  decide

/-- No low rule can complete the common XOR high table on the four-colour stratum. -/
theorem no_pair_covering_low (a : Color) :
    ¬ ∃ g : Hub a → Hub a, IsPairCoveringLow g := by
  rintro ⟨g, hsafe⟩
  have hcover : ∀ b : Hub a, IsVertexCover (completeDemand b) (fiber g b) :=
    pair_covering_low_covers g hsafe
  have hbudget := vertex_cover_budget g completeDemand (fun _ => 5) hcover
    (fun b M hM => complete_demand_cover_lower_bound a b M hM)
  have hcard : Fintype.card (Hub a) = 7 := by decide
  have hsum : (∑ b : Hub a, (5 : Nat)) = 35 := by decide
  have hfalse : 35 ≤ 7 := by simpa [hsum, hcard] using hbudget
  exact (Nat.not_le_of_gt (by decide : 7 < 35)) hfalse

end W5LowFiberBudget.XorObstruction

namespace W5LowFiberBudget.XorObstruction

/-- The actual four-colour pair-safety condition for the common XOR high rule. -/
def IsXorFourColorSafeLow {a : Color} (g : Hub a → Hub a) : Prop :=
  ∀ b h k : Hub a, h ≠ b → k ≠ b → h ≠ k →
    ∀ c d : Color,
      c ≠ a → c ≠ b.val → c ≠ h.val → c ≠ k.val →
      d ≠ a → d ≠ b.val → d ≠ h.val → d ≠ k.val → c ≠ d →
      highMisses a b.val c d h.val →
      highMisses a b.val c d k.val →
      g h = b ∧ g k = b

/-- Every safe low rule would have to cover the complete demand graph. -/
theorem xor_safe_implies_pair_covering {a : Color} (g : Hub a → Hub a)
    (hsafe : IsXorFourColorSafeLow g) : IsPairCoveringLow g := by
  intro b h k hne1 hne2 hne3
  obtain ⟨c, d, hca, hcb, hch, hck, hda, hdb, hdh, hdk, hcd, hmiss, kmiss⟩ :=
    xor_four_color_pair_demand a b.val h.val k.val
      (Ne.symm b.property)
      (Ne.symm h.property)
      (Ne.symm k.property)
      (by
        intro heq
        exact hne1 (Subtype.ext heq.symm))
      (by
        intro heq
        exact hne2 (Subtype.ext heq.symm))
      (by
        intro heq
        exact hne3 (Subtype.ext heq))
  exact Or.inl (hsafe b h k hne1 hne2 hne3 c d hca hcb hch hck hda hdb hdh hdk hcd hmiss kmiss).1

/-- The common XOR high rule cannot be completed by any low-view rule. -/
theorem no_xor_four_color_safe_low (a : Color) :
    ¬ ∃ g : Hub a → Hub a, IsXorFourColorSafeLow g := by
  rintro ⟨g, hsafe⟩
  exact no_pair_covering_low a ⟨g, xor_safe_implies_pair_covering g hsafe⟩

end W5LowFiberBudget.XorObstruction
