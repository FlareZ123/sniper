import Std

namespace PQCircleRecognitionDirector

/-- The two ranks of a chord, after cutting the circle at a nonendpoint. -/
structure Chord where
  l : Nat
  r : Nat
  valid : l < r

/-- The endpoints alternate in the cut circular order. -/
def Alternates (a b : Chord) : Prop :=
  (a.l < b.l ∧ b.l < a.r ∧ a.r < b.r) ∨
  (b.l < a.l ∧ a.l < b.r ∧ b.r < a.r)

/-- The exact F.1 fixed-order conflict, with strict overlap,
    strict weight comparison, and strict ending-rank comparison. -/
def Conflict (a b : Chord) (wa wb : Nat) : Prop :=
  (a.r < b.r ∧ b.l < a.r ∧ wb < wa) ∨
  (b.r < a.r ∧ a.l < b.r ∧ wa < wb)

/-- Positive integer weights on a matching with endpoints in [0,N). -/
def Weight (N : Nat) (a : Chord) : Nat := N - a.l

theorem weight_pos (N : Nat) (a : Chord) (ha : a.r < N) : 0 < Weight N a := by
  have h := a.valid
  unfold Weight
  omega

theorem weight_order (N : Nat) (a b : Chord)
    (ha : a.r < N) (hb : b.r < N) :
    Weight N b < Weight N a ↔ a.l < b.l := by
  have h1 := a.valid
  have h2 := b.valid
  unfold Weight
  omega

theorem conflict_iff_alternates (N : Nat) (a b : Chord)
    (ha : a.r < N) (hb : b.r < N) :
    Conflict a b (Weight N a) (Weight N b) ↔ Alternates a b := by
  unfold Conflict Alternates
  rw [weight_order N a b ha hb, weight_order N b a hb ha]
  constructor <;> intro h <;> rcases h with h | h
  · exact Or.inl ⟨h.2.2, h.2.1, h.1⟩
  · exact Or.inr ⟨h.2.2, h.2.1, h.1⟩
  · exact Or.inl ⟨h.2.2, h.2.1, h.1⟩
  · exact Or.inr ⟨h.2.2, h.2.1, h.1⟩

/-- A proper k-coloring of the chord graph, with actual Fin k colors. -/
def ChordColoring {m : Nat} (C : Fin m → Chord) {k : Nat}
    (color : Fin m → Fin k) : Prop :=
  ∀ i j, Alternates (C i) (C j) → color i ≠ color j

/-- A valid fixed-order page assignment, using source predicate F.1. -/
def PQAssignment {m : Nat} (N : Nat) (C : Fin m → Chord) {k : Nat}
    (page : Fin m → Fin k) : Prop :=
  ∀ i j, Conflict (C i) (C j) (Weight N (C i)) (Weight N (C j)) → page i ≠ page j

theorem assignment_iff_coloring {m k : Nat} (N : Nat) (C : Fin m → Chord)
    (hN : ∀ i, (C i).r < N) (c : Fin m → Fin k) :
    PQAssignment N C c ↔ ChordColoring C c := by
  unfold PQAssignment ChordColoring
  constructor
  · intro h i j hij
    exact h i j ((conflict_iff_alternates N (C i) (C j) (hN i) (hN j)).2 hij)
  · intro h i j hij
    exact h i j ((conflict_iff_alternates N (C i) (C j) (hN i) (hN j)).1 hij)

theorem exists_assignment_iff_coloring {m k : Nat} (N : Nat) (C : Fin m → Chord)
    (hN : ∀ i, (C i).r < N) :
    (∃ c : Fin m → Fin k, PQAssignment N C c) ↔
    (∃ c : Fin m → Fin k, ChordColoring C c) := by
  constructor
  · rintro ⟨c, hc⟩
    exact ⟨c, (assignment_iff_coloring N C hN c).1 hc⟩
  · rintro ⟨c, hc⟩
    exact ⟨c, (assignment_iff_coloring N C hN c).2 hc⟩

#print axioms weight_pos
#print axioms weight_order
#print axioms conflict_iff_alternates
#print axioms assignment_iff_coloring
#print axioms exists_assignment_iff_coloring

end PQCircleRecognitionDirector
