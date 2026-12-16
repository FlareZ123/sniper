import Std

namespace DavenportRank3

abbrev F3 := Fin 3

def triple (a b c x y z : F3) : F3 := a*b*z + a*c*y + b*c*x

def rowHyp (a b c d w x y z : F3) : Prop :=
  triple a b c w x y = 1 ∧ triple a b d w x z = 1 ∧
  triple a c d w y z = 1 ∧ triple b c d x y z = 1

instance (a b c d w x y z : F3) : Decidable (rowHyp a b c d w x y z) := by
  unfold rowHyp
  infer_instance

private theorem fin3_cases (i : F3) : i = 0 ∨ i = 1 ∨ i = 2 := by
  rcases i with ⟨i, hi⟩
  have h : i = 0 ∨ i = 1 ∨ i = 2 := by omega
  rcases h with h | h | h <;> subst i <;> simp

instance decForallF3 (p : F3 → Prop) [∀ i, Decidable (p i)] : Decidable (∀ i, p i) :=
  decidable_of_iff (p 0 ∧ p 1 ∧ p 2) (by
    constructor
    · intro h i
      rcases fin3_cases i with h0 | h1 | h2
      · simpa [h0] using h.1
      · simpa [h1] using h.2.1
      · simpa [h2] using h.2.2
    · intro h
      exact ⟨h 0, h 1, h 2⟩)

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem row_sum (a b c d w x y z : F3) :
  rowHyp a b c d w x y z → w + x + y + z = 2 := by
  have h : ∀ a b c d w x y z : F3, rowHyp a b c d w x y z → w+x+y+z=2 := by decide
  exact h a b c d w x y z

#print axioms row_sum

end DavenportRank3
