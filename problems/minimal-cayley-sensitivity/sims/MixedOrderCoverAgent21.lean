import Std

/-!
Arithmetic kernel for the mixed-order Cayley-cover theorem.
The graph-covering and gap arguments remain paper proofs.
-/

namespace CayleyMixedOrderAgent21

theorem odd_cycle_half_identity (p q r : Nat) (hp : p = 2 * q + 1) :
    2 * (q * p^r) = (p - 1) * p^r := by
  rw [hp]
  simp [Nat.mul_assoc]

theorem strict_surplus_lifts (baseWitness baseAlpha fiber : Nat)
    (h : baseAlpha < baseWitness) (hf : 0 < fiber) :
    baseAlpha * fiber < baseWitness * fiber :=
  Nat.mul_lt_mul_of_pos_right h hf

theorem cycle_bound_matches_base (p q r fiber : Nat)
    (hp : p = 2 * q + 1) :
    2 * (q * p^r * fiber) = (p - 1) * (p^r * fiber) := by
  rw [hp]
  simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]

end CayleyMixedOrderAgent21
