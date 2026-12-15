import Std
namespace AbelianClosure81Height10
theorem kernel_line (d h : Nat) (hd : d=1) (hh : h=1) : d+h=2 := by omega
theorem isotropic_internal (r : Nat) (h : 2*r<=2) : r<=1 := by omega
theorem full_rank_factor (s t u : Nat) (h : t+1=s) (hu : u<=2) : s-3<=t-u := by omega
theorem line_factor (s t u : Nat) (h : t+1=s) (hu : u<=1) : s-2<=t-u := by omega
theorem line_core_order (l : Nat) : 2*(l+2)+4-2*l=8 := by omega
theorem line_linear (l : Nat) : l^2+2*l+6=(l+1)^2+5 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega
theorem line_sum : 4*3^5<3^7 := by decide
theorem band (t : Nat) (h : 5<=t) : t^2+7<t^2+9 ∧ t^2+9<(t+1)^2 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega
#print axioms kernel_line
#print axioms isotropic_internal
#print axioms full_rank_factor
#print axioms line_factor
#print axioms line_core_order
#print axioms line_linear
#print axioms line_sum
#print axioms band
end AbelianClosure81Height10
