import Std

namespace PQChainAgent11

structure Shape where
  x : Nat
  r : Nat
  h : Nat
  deriving DecidableEq

def Edge (a b : Shape) : Prop :=
  (a.x < b.x ∧ b.x < a.r ∧ a.h < b.h) ∨
  (b.x < a.x ∧ a.x < b.r ∧ b.h < a.h)

theorem edge_ordered (a b : Shape) (hab : a.x < b.x) :
    Edge a b ↔ b.x < a.r ∧ a.h < b.h := by
  unfold Edge
  omega

theorem crossing_hits (a b c : Shape)
    (hab : a.x < b.x) (hbc : b.x < c.x)
    (eac : Edge a c) (reach : c.x < b.r) :
    Edge a b ∨ Edge b c := by
  unfold Edge at *
  omega

theorem no_crossed_induced_matching (a b c d : Shape)
    (hab : a.x < b.x) (hbc : b.x < c.x) (hcd : c.x < d.x)
    (eac : Edge a c) (ebd : Edge b d) :
    Edge a b ∨ Edge b c := by
  apply crossing_hits a b c hab hbc eac
  unfold Edge at ebd
  omega

theorem three_hits (a b₁ b₂ b₃ c : Shape)
    (ha₁ : a.x < b₁.x) (h₁c : b₁.x < c.x)
    (ha₂ : a.x < b₂.x) (h₂c : b₂.x < c.x)
    (ha₃ : a.x < b₃.x) (h₃c : b₃.x < c.x)
    (eac : Edge a c) (r₁ : c.x < b₁.r) (r₂ : c.x < b₂.r)
    (r₃ : c.x < b₃.r) :
    (Edge a b₁ ∧ Edge a b₂) ∨ (Edge a b₁ ∧ Edge a b₃) ∨
    (Edge a b₂ ∧ Edge a b₃) ∨ (Edge b₁ c ∧ Edge b₂ c) ∨
    (Edge b₁ c ∧ Edge b₃ c) ∨ (Edge b₂ c ∧ Edge b₃ c) := by
  rcases crossing_hits a b₁ c ha₁ h₁c eac r₁ with e₁ | e₁ <;>
  rcases crossing_hits a b₂ c ha₂ h₂c eac r₂ with e₂ | e₂ <;>
  rcases crossing_hits a b₃ c ha₃ h₃c eac r₃ with e₃ | e₃ <;>
  first
  | exact Or.inl ⟨e₁,e₂⟩
  | exact Or.inr (Or.inl ⟨e₁,e₃⟩)
  | exact Or.inr (Or.inr (Or.inl ⟨e₂,e₃⟩))
  | exact Or.inr (Or.inr (Or.inr (Or.inl ⟨e₁,e₂⟩)))
  | exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨e₁,e₃⟩))))
  | exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨e₂,e₃⟩))))

theorem alternating_hits (a b₁ b₂ b₃ c : Shape)
    (ha₁ : a.x < b₁.x) (h₁c : b₁.x < c.x)
    (ha₂ : a.x < b₂.x) (h₂c : b₂.x < c.x)
    (ha₃ : a.x < b₃.x) (h₃c : b₃.x < c.x)
    (eac : Edge a c) (r₁ : c.x < b₁.r) (r₂ : c.x < b₂.r)
    (r₃ : c.x < b₃.r) (h₁₂ : b₁.h < b₂.h) (h₂₃ : b₂.h < b₃.h) :
    (Edge a b₂ ∧ Edge a b₃) ∨ (Edge b₁ c ∧ Edge b₂ c) := by
  unfold Edge at *
  omega

theorem at_most_one_remaining (p q u v : Fin 3)
    (hpq : p ≠ q) (hup : u ≠ p) (huq : u ≠ q)
    (hvp : v ≠ p) (hvq : v ≠ q) : u = v := by
  omega

-- A bad height-ordered triple of colors is either rainbow or alternating.
-- This finite result checks precisely the two permissible witness forms.
def BadTriple (p q r : Fin 3) : Prop :=
  (p ≠ q ∧ p ≠ r ∧ q ≠ r) ∨ (p = r ∧ p ≠ q)

theorem bad_triple_middle_distinct (p q r : Fin 3)
    (h : BadTriple p q r) : p ≠ q ∧ q ≠ r := by
  unfold BadTriple at h
  omega

end PQChainAgent11
#print axioms PQChainAgent11.edge_ordered
#print axioms PQChainAgent11.crossing_hits
#print axioms PQChainAgent11.no_crossed_induced_matching
#print axioms PQChainAgent11.three_hits
#print axioms PQChainAgent11.alternating_hits
#print axioms PQChainAgent11.at_most_one_remaining
#print axioms PQChainAgent11.bad_triple_middle_distinct
