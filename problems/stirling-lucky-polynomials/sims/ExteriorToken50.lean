import Std

namespace ExteriorToken50

/-- A primitive external block: every interior label is above the root,
so chronological displacement plus time is strictly below the root height. -/
def Block (w : Nat → Nat) (a b : Nat) : Prop :=
  a < b ∧ w a + a = w b + b ∧
  (∀ i, a < i → i < b → w i + i < w a + a) ∧
  (b - a) % 2 = 1 ∧ 0 < w b

theorem block_end_lt {w : Nat → Nat} {a b : Nat} (h : Block w a b) :
    w b < w a := by
  obtain ⟨hab, heq, _, _, _⟩ := h
  omega

theorem block_interior_lt {w : Nat → Nat} {a b i : Nat}
    (h : Block w a b) (hai : a < i) (hib : i < b) : w i < w a := by
  have hi := h.2.2.1 i hai hib
  omega

theorem nested_cannot_cross {w : Nat → Nat} {a b c d : Nat}
    (h1 : Block w a b) (h2 : Block w c d)
    (hac : a < c) (hcb : c < b) : d < b := by
  have hsmall := h1.2.2.1 c hac hcb
  have hend1 := h1.2.1
  have hend2 := h2.2.1
  by_cases hd : d < b
  · exact hd
  · by_cases h : b = d
    · subst d; omega
    · have hb := h2.2.2.1 b hcb (by omega)
      omega

theorem opposite_parity {w : Nat → Nat} {a b : Nat} (h : Block w a b) :
    w a % 2 ≠ w b % 2 := by
  have hpar := h.2.2.2.1
  have heq := h.2.1
  have hab := h.1
  omega

/-- If every possible continuation at a block endpoint gives another block
starting there, no initial block exists. The contradiction is a descent
in the positive displacement, not a finite-word enumeration. -/
theorem no_block_chain (w : Nat → Nat) (P : Nat → Prop)
    (step : ∀ a, P a → ∃ b, Block w a b ∧ P b) : ∀ a, ¬ P a := by
  have aux : ∀ m a, w a = m → ¬ P a := by
    intro m
    induction m using Nat.strongRecOn with
    | ind m ih =>
      intro a ha hp
      obtain ⟨b, hb, hpb⟩ := step a hp
      have hlt : w b < m := by have := block_end_lt hb; omega
      exact (ih (w b) hlt b rfl) hpb
  intro a
  exact aux (w a) a rfl

/-- The arithmetic parity of a balanced external block whose root
has two events. -/
theorem odd_distance_of_even_length {a b : Nat} (_hab : a ≤ b)
    (h : (b - a + 1) % 2 = 0) : (b - a) % 2 = 1 := by omega

#print axioms block_end_lt
#print axioms block_interior_lt
#print axioms nested_cannot_cross
#print axioms opposite_parity
#print axioms no_block_chain
#print axioms odd_distance_of_even_length

end ExteriorToken50
