import Lean

namespace MultipleLeftIdentities

def mul (k a b : Nat) : Nat := b + (a - k)
def div (k a b : Nat) : Nat := if a ≤ b then 0 else a - b + k
def le (a b : Nat) : Prop := b ≤ a
def cap (k a b : Nat) : Nat := mul k (div k a b) b

theorem right_residuation (k a b c : Nat) :
    le (mul k a b) c ↔ le a (div k c b) := by
  unfold le mul div
  split <;> omega

theorem cap_eq_max (k a b : Nat) : cap k a b = max a b := by
  unfold cap mul div
  split <;> omega

theorem narhoop_order (k a b : Nat) :
    le a b ↔ cap k a b = a ∧ a = cap k b a := by
  rw [cap_eq_max, cap_eq_max]
  unfold le
  omega

theorem distinguished (k a : Nat) : div k a a = 0 := by
  simp [div]

theorem identity_iff (k e : Nat) : (∀ b, mul k e b = b) ↔ e ≤ k := by
  constructor
  · intro h
    have h0 := h 0
    unfold mul at h0
    omega
  · intro h b
    unfold mul
    omega

theorem two_left_identities :
    (∀ b, mul 1 0 b = b) ∧ (∀ b, mul 1 1 b = b) ∧ (0 : Nat) ≠ 1 := by
  exact ⟨(identity_iff 1 0).2 (by omega), (identity_iff 1 1).2 (by omega), by omega⟩

end MultipleLeftIdentities

#print axioms MultipleLeftIdentities.right_residuation
#print axioms MultipleLeftIdentities.narhoop_order
#print axioms MultipleLeftIdentities.identity_iff
#print axioms MultipleLeftIdentities.two_left_identities
