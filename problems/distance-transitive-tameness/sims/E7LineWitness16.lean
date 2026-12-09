import Std

namespace E7LineWitness16

-- On a line containing a point opposite to a fixed vertex, precisely one
-- point is not opposite. If x is known to be that point, every other
-- member has the same opposite status, even without choosing coordinates.
theorem same_line_far {α : Type} (L far : α → Prop) (x u v : α)
    (hx : L x) (hu : L u) (hv : L v) (hxu : u ≠ x) (hxv : v ≠ x)
    (hnear : ¬ far x)
    (hunique : (∃ z, L z ∧ far z) →
      ∀ a b, L a → L b → ¬ far a → ¬ far b → a = b) :
    far u ↔ far v := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro hn
    exact hxv (hunique ⟨u, hu, h⟩ v x hv hx hn hnear)
  · intro h
    apply Classical.byContradiction
    intro hn
    exact hxu (hunique ⟨v, hv, h⟩ u x hu hx hn hnear)

-- A line's unique near representative for the fixed vertex is a middle
-- witness precisely when it differs from the original geodesic mark.
theorem mark_diff_iff_far {α : Type} (L far : α → Prop) (g n : α)
    (hg : L g) (hn : L n) (hnnear : ¬ far n)
    (hunique : ∀ a b, L a → L b → ¬ far a → ¬ far b → a = b) :
    n ≠ g ↔ far g := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro hf
    exact h (hunique n g hn hg hnnear hf)
  · intro h hEq
    apply hnnear
    simpa [hEq] using h

-- Count one selected witness per line, only on lines whose original mark
-- is opposite. The line-to-witness injection is an explicit hypothesis
-- (distinct lines through the same endpoint intersect only there).
theorem mark_count {ι : Type} (L : List ι) (far witness : ι → Bool)
    (h : ∀ i, witness i = far i) :
    (L.filter witness).length = (L.filter far).length := by
  have heq : witness = far := funext h
  rw [heq]

-- If all q off-centre points of every selected line are far, their total
-- count is q times the number of such lines. In E7 the total is q^17.
theorem far_line_count (q m : Nat) (hq : 0 < q)
    (h : q*m = q^17) : m = q^16 := by
  have h' : q*m = q*(q^16) := by
    rw [h, ← Nat.pow_succ']
  exact Nat.eq_of_mul_eq_mul_left hq h'

-- Local middle-block arithmetic in the split rank-six polar symplecton.
def P5 (q : Nat) : Nat := q^4+q^3+q^2+q+1
def mu (q : Nat) : Nat := (q^4+1)*P5 q

theorem outer_degree (q : Nat) : mu q - P5 q = q^4*P5 q := by
  have h : mu q = q^4*P5 q + P5 q := by simp [mu, Nat.add_mul]
  omega

theorem outer_positive (q : Nat) (hq : 0 < q) : 0 < mu q - P5 q := by
  rw [outer_degree]
  exact Nat.mul_pos (Nat.pow_pos hq) (by unfold P5; omega)

theorem inner_positive (q : Nat) (hq : 0 < q) : 0 < q^8 := Nat.pow_pos hq

theorem terminal_positive (q : Nat) (hq : 0 < q) : 0 < q^16 := Nat.pow_pos hq

#print axioms same_line_far
#print axioms mark_diff_iff_far
#print axioms mark_count
#print axioms far_line_count
#print axioms outer_degree
#print axioms outer_positive
#print axioms inner_positive
#print axioms terminal_positive

end E7LineWitness16
