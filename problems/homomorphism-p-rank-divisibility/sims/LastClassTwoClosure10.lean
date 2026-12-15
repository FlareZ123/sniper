import Std
namespace LastClassTwoClosure10

theorem split_rank (s l r : Nat) (hl : s-1<=l) (hr : r<=2) (hs : 3<=s) : s-3<=l-r := by omega
theorem direct_bound (l : Nat) : l^2+2*(l+2)+3=(l+1)^2+6 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega
theorem core_order (l : Nat) : 2*(l+3)+5-2*l=11 := by omega
theorem normalized_bound : 3^(11-2)*3=3^10 := by decide
theorem quadratic_bound (l : Nat) : l^2+4*l+10=(l+2)^2+6 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega
theorem linear_bound (l : Nat) : l^2+2*l+9<(l+2)^2+6 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega
theorem band (t : Nat) (h : 5<=t) : t^2+6<t^2+9 ∧ t^2+9<(t+1)^2 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega

#print axioms split_rank
#print axioms direct_bound
#print axioms core_order
#print axioms normalized_bound
#print axioms quadratic_bound
#print axioms linear_bound
#print axioms band
end LastClassTwoClosure10
