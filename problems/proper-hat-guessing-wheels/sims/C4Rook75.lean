import Std
namespace C4Rook75
abbrev Rule (q : Nat) := Fin q → Fin q → List (Fin q)
def Bounded {q : Nat} (s : Nat) (r : Rule q) : Prop :=
  ∀ x y, (r x y).length ≤ s
def Proper {q : Nat} (a b c d : Fin q) : Prop :=
  a ≠ b ∧ b ≠ c ∧ c ≠ d ∧ d ≠ a
def Wins {q : Nat} (l₀ l₂ r₁ r₃ : Rule q) : Prop :=
  ∀ a b c d, Proper a b c d →
    a ∈ l₀ b d ∨ c ∈ l₂ b d ∨ b ∈ r₁ a c ∨ d ∈ r₃ a c
def Coverable {q : Nat} (s : Nat) (l₀ l₂ : Rule q) : Prop :=
  ∀ a c : Fin q, ∃ rows cols : List (Fin q),
    rows.length ≤ s ∧ cols.length ≤ s ∧
      ∀ b d, Proper a b c d → a ∉ l₀ b d → c ∉ l₂ b d →
        b ∈ rows ∨ d ∈ cols
theorem rook_iff {q s : Nat} (l₀ l₂ : Rule q) :
    (∃ r₁ r₃ : Rule q, Bounded s r₁ ∧ Bounded s r₃ ∧ Wins l₀ l₂ r₁ r₃) ↔
    Coverable s l₀ l₂ := by
  classical
  constructor
  · rintro ⟨r₁, r₃, h₁, h₃, hw⟩ a c
    refine ⟨r₁ a c, r₃ a c, h₁ a c, h₃ a c, ?_⟩
    intro b d hp ha hc
    rcases hw a b c d hp with h | h | h | h
    · exact (ha h).elim
    · exact (hc h).elim
    · exact Or.inl h
    · exact Or.inr h
  · intro h
    let r₁ : Rule q := fun a c => Classical.choose (h a c)
    let r₃ : Rule q := fun a c => Classical.choose (Classical.choose_spec (h a c))
    have hs (a c : Fin q) := Classical.choose_spec (Classical.choose_spec (h a c))
    refine ⟨r₁, r₃, ?_, ?_, ?_⟩
    · intro a c; exact (hs a c).1
    · intro a c; exact (hs a c).2.1
    · intro a b c d hp
      by_cases ha : a ∈ l₀ b d
      · exact Or.inl ha
      by_cases hc : c ∈ l₂ b d
      · exact Or.inr (Or.inl hc)
      exact Or.inr (Or.inr ((hs a c).2.2 b d hp ha hc))
theorem adjacent_min_four (alpha beta i : Nat)
    (ha : alpha ≤ 7) (hb : beta ≤ 7)
    (hi₁ : i ≤ 7 - alpha) (hi₂ : i ≤ 7 - beta) (hi₃ : i ≤ 6)
    (hcover : (7-alpha)*(7-beta) ≤ i + 2*((7-alpha)+(7-beta))) :
    4 ≤ alpha + beta := by
  have hfinite : ∀ a b t : Fin 8,
      t.val ≤ 7-a.val → t.val ≤ 7-b.val → t.val ≤ 6 →
      (7-a.val)*(7-b.val) ≤ t.val + 2*((7-a.val)+(7-b.val)) →
      4 ≤ a.val + b.val := by decide
  exact hfinite ⟨alpha, by omega⟩ ⟨beta, by omega⟩ ⟨i, by omega⟩ hi₁ hi₂ hi₃ hcover
end C4Rook75
#print axioms C4Rook75.rook_iff
#print axioms C4Rook75.adjacent_min_four
