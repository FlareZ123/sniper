import Std
import Std.Tactic

namespace AdditiveHole21

theorem transfer (p a b t : Nat) (hp : 0 < p) (hab : a ≤ b) :
    p^(a+t) + p^b ≤ p^a + p^(b+t) := by
  have hpow : p^a ≤ p^b := Nat.pow_le_pow_right hp hab
  have ht : 1 ≤ p^t := Nat.one_le_pow _ _ hp
  have hm := Nat.mul_le_mul_right (p^t-1) hpow
  have ea : p^a * (p^t-1) + p^a = p^(a+t) := by
    rw [Nat.pow_add, ← Nat.mul_succ]
    rw [show (p^t - 1).succ = p^t by omega]
  have eb : p^b * (p^t-1) + p^b = p^(b+t) := by
    rw [Nat.pow_add, ← Nat.mul_succ]
    rw [show (p^t - 1).succ = p^t by omega]
  omega

theorem packed_bound (p R : Nat) (hp : 2 ≤ p) :
    p * (p^R - 1) ≤ p^(R+1) - 2 := by
  have ht : 1 ≤ p^R := Nat.one_le_pow _ _ (by omega)
  have eq : p * (p^R - 1) + p = p^(R+1) := by
    rw [Nat.pow_succ, Nat.mul_comm (p^R) p, ← Nat.mul_succ]
    rw [show (p^R - 1).succ = p^R by omega]
  omega

theorem boundary_degree (p R : Nat) (hp : 2 ≤ p) :
    p * (p^R - 1) + (p-1) = p^(R+1)-1 := by
  have ht : 1 ≤ p^R := Nat.one_le_pow _ _ (by omega)
  have eq : p * (p^R - 1) + p = p^(R+1) := by
    rw [Nat.pow_succ, Nat.mul_comm (p^R) p, ← Nat.mul_succ]
    rw [show (p^R - 1).succ = p^R by omega]
  omega

theorem boundary_dim (p h : Nat) (hp : 2 ≤ p) (hh : 2 ≤ h) :
    2*h-1 ≤ p*(h-1)+1 := by
  have hm := Nat.mul_le_mul_right (h-1) hp
  omega

theorem start_small (p d b : Nat) (hp : 2 ≤ p) (hd : d+2 ≤ p) :
    p-1+p*d ≤ (p-1)*(p-1)+b+d := by
  have h1 : p-1 ≥ d+1 := by omega
  have h2 := Nat.mul_le_mul_left (p-1) h1
  have e : (p-1)*(d+1)+d = p-1+p*d := by
    rw [Nat.mul_add, Nat.mul_one]
    have he : (p-1)*d+d=p*d := by
      rw [← Nat.succ_mul, show (p-1).succ=p by omega]
    omega
  omega

end AdditiveHole21
#print axioms AdditiveHole21.transfer
#print axioms AdditiveHole21.packed_bound
#print axioms AdditiveHole21.boundary_degree
#print axioms AdditiveHole21.boundary_dim
#print axioms AdditiveHole21.start_small
