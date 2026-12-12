import Std
set_option warningAsError true

namespace SigmaIndex3Critic

theorem edge_normalization (a b : Nat) :
    (1+a)*(1+a) >= 1+2*a+2*b ↔ 2*b <= a*a := by
  simp [Nat.add_mul, Nat.mul_add]
  omega

theorem margin (x y : Nat) :
    8*x*y + 2*x*x <= 3*(x+y)*(x+y) := by
  rcases Nat.le_total x y with h | h
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc]
    rw [Nat.mul_comm d x] at *
    omega
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc]
    rw [Nat.mul_comm d y] at *
    omega

theorem palette_threshold : 15 * 3^10 < (4:Nat)^10 := by decide

theorem margin_constants : 49 * 12 > 7 * 64 ∧ 49 > 3 * 16 := by decide

#print axioms edge_normalization
#print axioms margin
#print axioms palette_threshold
#print axioms margin_constants
end SigmaIndex3Critic
