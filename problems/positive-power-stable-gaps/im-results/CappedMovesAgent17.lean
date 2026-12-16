import Std

namespace CappedMoves

/-- Number of moves subject to both the digit and the available x-coordinate. -/
def count (x v w e : Nat) : Nat :=
  if w = 0 then v / e else min (v / e) (x / w)

/-- Both resource constraints hold, and one resource is exhausted up to a remainder. -/
theorem feasible_exhausted (x v w e : Nat) (he : 0 < e) :
    count x v w e * w ≤ x ∧ count x v w e * e ≤ v ∧
      (x - count x v w e * w < w ∨ v - count x v w e * e < e) := by
  by_cases hw : w = 0
  · subst w
    simp only [count, ite_true, Nat.mul_zero, Nat.sub_zero, Nat.zero_le, true_and, Nat.not_lt_zero, false_or]
    constructor
    · exact Nat.div_mul_le_self v e
    · rw [Nat.mul_comm (v / e) e, ← Nat.mod_eq_sub_mul_div]
      exact Nat.mod_lt v he
  · simp only [count, ite_eq_right hw]
    constructor
    · exact Nat.le_trans (Nat.mul_le_mul_right w (Nat.min_le_right _ _)) (Nat.div_mul_le_self x w)
    constructor
    · exact Nat.le_trans (Nat.mul_le_mul_right e (Nat.min_le_left _ _)) (Nat.div_mul_le_self v e)
    · by_cases h : v / e ≤ x / w
      · right
        rw [Nat.min_eq_left h, Nat.mul_comm (v / e) e, ← Nat.mod_eq_sub_mul_div]
        exact Nat.mod_lt v he
      · left
        rw [Nat.min_eq_right (by omega : x / w ≤ v / e), Nat.mul_comm (x / w) w, ← Nat.mod_eq_sub_mul_div]
        exact Nat.mod_lt x (Nat.pos_of_ne_zero hw)

/-- The extra cost is controlled solely by the new-coordinate cost C, not by w. -/
theorem capped_cost (Q l x v w e C E : Nat)
    (hx : x ≤ l) (hv : v ≤ Q) (he : 0 < e)
    (hc : count x v w e * C ≤ E) :
    x - count x v w e * w + count x v w e * C +
      (v - count x v w e * e) ≤ max (Q+w) (l+e) + E := by
  obtain ⟨_,_,h⟩ := feasible_exhausted x v w e he
  have hmax1 := Nat.le_max_left (Q+w) (l+e)
  have hmax2 := Nat.le_max_right (Q+w) (l+e)
  rcases h with h | h <;> omega

#print axioms feasible_exhausted
#print axioms capped_cost
end CappedMoves
