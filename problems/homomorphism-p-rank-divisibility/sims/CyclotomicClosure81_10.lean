import Std
namespace CyclotomicClosure81_10

-- t = 7+u in the high rank-three regime.
theorem high_character_exponent (u : Nat) :
    u^2 + 6*(u+7) + 8 <= (u+7)^2+1 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega

-- Normal rank-(t+1) index-27 bound.
theorem normal_remainder_exponent (u : Nat) :
    u^2+6*(u+8)-21 <= (u+7)^2 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega

theorem high_sum_fraction : 26*3+1 < 3^4 := by decide

-- Optional weaker plane bound without the exact A108 rank-two count.
theorem plane_exponent (l : Nat) : l^2+2*l+6=(l+1)^2+5 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega

theorem plane_sum_fraction : 13*3^5+3^4 < 3^8 := by decide

-- In the low regime, the core has log order 7+2u, u<=2.
theorem core_linear_relevant (l u : Nat) (h1 : 1 <= u) (h2 : u <= 2) :
    l^2+2*l+(5+2*u) < (l+u)^2+8 := by
  have h : u=1 ∨ u=2 := by omega
  rcases h with h|h <;> subst u <;>
    simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega

theorem core_quadratic (l : Nat) : l^2+4*l+11 < (l+2)^2+8 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega

theorem window (t : Nat) (h : 4 <= t) : t^2+8 < (t+1)^2 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega

-- Primitive marked-plane exponent factor.
theorem primitive_exponent (j : Nat) : j^2+2*j+1=(j+1)^2 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega

#print axioms high_character_exponent
#print axioms normal_remainder_exponent
#print axioms high_sum_fraction
#print axioms plane_exponent
#print axioms plane_sum_fraction
#print axioms core_linear_relevant
#print axioms core_quadratic
#print axioms window
#print axioms primitive_exponent
end CyclotomicClosure81_10
