import Std
namespace AbelianClosure81Elementary10
theorem rank_one_full (u : Nat) (h : 2*u+3<=3^1) : u=0 := by omega
theorem rank_one_obstruction (u : Nat) : ¬ (2*u+4<=3^1) := by omega
theorem rank_two_regular (u : Nat) (h : 2*u+3<=3^2) : u<=3 := by omega
theorem rank_two_near_regular (u : Nat) (h : 2*u+4<=3^2) : u<=2 := by omega
theorem core_order (l : Nat) : 2*(l+4)+5-2*l=13 := by omega
theorem core_external_bound : 4+3=7 := by decide
theorem cubic_core_bound : 3^11*3^6=3^17 := by decide
theorem quadratic_core_bound : 3^11*3^5=3^16 := by decide
theorem linear_exponent (l : Nat) : l^2+2*l+11<=l^2+6*l+17 := by omega
theorem quadratic_exponent (l : Nat) : l^2+4*l+16<=l^2+6*l+17 := by omega
theorem cubic_exponent (l : Nat) : l^2+6*l+17+1=(l+3)^2+9 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega
theorem signed_sum (n : Nat) : 2*3^n < 3^(n+1) := by
  rw [Nat.pow_succ]
  have h : 0<3^n := Nat.pow_pos (by decide)
  omega
theorem band (t : Nat) (h : 5<=t) : t^2+9<(t+1)^2 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega
#print axioms rank_one_full
#print axioms rank_one_obstruction
#print axioms rank_two_regular
#print axioms rank_two_near_regular
#print axioms core_order
#print axioms core_external_bound
#print axioms cubic_core_bound
#print axioms quadratic_core_bound
#print axioms linear_exponent
#print axioms quadratic_exponent
#print axioms cubic_exponent
#print axioms signed_sum
#print axioms band
end AbelianClosure81Elementary10
