import Std
namespace PhaseExpansion102
theorem odd_block_prefix_parity (k h : Nat) : (k * (2*h+1)) % 2 = k % 2 := by
  rw [Nat.mul_add, Nat.mul_one, ← Nat.mul_assoc, Nat.mul_comm k 2, Nat.mul_assoc]
  omega

theorem two_bypasses_long (ell a b : Nat) (_hell : 2 <= ell)
    (_ha : ell <= a + 1) (hb : ell <= b + 1) : ell < a + b + 2 := by
  omega

theorem port_path_lower (g p : Nat) (h : g <= p + 2) : g - 2 <= p := by
  omega

theorem external_cycle_long (g p q : Nat) (hp : g <= p + 2)
    (hq : 2 <= q) : g <= p + q := by
  omega

theorem matching_partner_count (edges ball : Nat)
    (h : 2*ball < edges) : ¬ edges <= 2*ball := by
  omega

#print axioms odd_block_prefix_parity
#print axioms two_bypasses_long
#print axioms port_path_lower
#print axioms external_cycle_long
#print axioms matching_partner_count
end PhaseExpansion102
