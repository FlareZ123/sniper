import Std

namespace BaselineComplexity62

def bit (b : Bool) : Nat := if b then 1 else 0
def R (t : Nat) : Prop := t = 0 ∨ t = 1 ∨ t = 4 ∨ t = 5
instance (t : Nat) : Decidable (R t) := inferInstanceAs (Decidable (t = 0 ∨ t = 1 ∨ t = 4 ∨ t = 5))

theorem quota6 (t : Fin 6) : R t.val ↔
    ∃ s : Fin 2, 0 < t.val + s.val ∧ Nat.gcd (t.val + s.val) 6 = 1 := by
  decide +revert

theorem and_gate (a b c : Bool) : R (2 * bit a + bit b + bit c) ↔ a = (b && c) := by
  decide +revert

theorem equality_gate (a b c : Bool) : R (bit a + bit b + bit c + 1) ↔ (a = b ∧ b = c) := by
  decide +revert

theorem free_terminal (a : Bool) : R (bit a) := by
  decide +revert

theorem assert_one (a : Bool) : R (bit a + 3) ↔ a = true := by
  decide +revert

theorem assert_zero (a : Bool) : R (bit a + 1) ↔ a = false := by
  decide +revert

theorem parity_wire (a b s : Bool) : (bit a + bit b) % 2 = bit s ↔ a = (b != s) := by
  decide +revert

theorem degree6_extremes (t : Fin 6) (h : R t.val) :
    (t.val ≤ 1) ∨ (5 - t.val ≤ 1) := by
  revert h
  decide +revert

theorem quota_radius_zero (q : Fin 6) :
    (∀ t : Fin 6, t.val ≤ q.val → R t.val) ↔ q.val ≤ 1 := by
  decide +revert

theorem quota_radius_five (q : Fin 6) :
    (∀ t : Fin 6, 5 - q.val ≤ t.val → R t.val) ↔ q.val ≤ 1 := by
  decide +revert

theorem parity_gadget_degree (k : Fin 3) (hk : k.val = 1 ∨ k.val = 2) (p : Bool) :
    let g := bit p + 1
    let n := k.val + g + (k.val + g) % 2
    (n = 2 ∨ n = 4) ∧ n % 2 = 0 := by
  revert hk
  decide +revert

#print axioms quota6
#print axioms and_gate
#print axioms equality_gate
#print axioms free_terminal
#print axioms assert_one
#print axioms assert_zero
#print axioms parity_wire
#print axioms degree6_extremes
#print axioms quota_radius_zero
#print axioms quota_radius_five
#print axioms parity_gadget_degree
end BaselineComplexity62
