import Std
namespace DegreeTwoULC104
theorem triangle_cost (a b c : Nat) (hab : b <= a) (hbc : c <= b) (hc : 1 <= c) :
    a+b+c <= a*b+2 := by
  by_cases hb : b=1
  · have hcc : c=1 := by omega
    simp [hb,hcc]
  · have ha : 2 <= a := by omega
    have H := Nat.mul_le_mul_right (b-1) ha
    have hb' : b = (b-1)+1 := by omega
    have h1 : a*b = a*(b-1)+a := by
      conv => lhs; rw [hb', Nat.mul_add, Nat.mul_one]
    have h2 : 2*(b-1) = (b-1)+(b-1) := Nat.two_mul _
    omega
def budget (r d : Nat) : Nat := (r-2)*d*(r*(r-1)+2*d)
theorem budget_expand (r d z : Nat) :
    budget r (d+z) = budget r d + (r-2)*z*(r*(r-1)+4*d+2*z) := by
  unfold budget
  grind [Nat.add_mul, Nat.mul_add, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
theorem large_budget (r d z : Nat) (hr : 8 <= r) :
    6*r*(r-1)*z <= (r-2)*z*(r*(r-1)+4*d+2*z) := by
  have h1 : 6*z <= (r-2)*z := Nat.mul_le_mul_right _ (by omega)
  have h2 : r*(r-1) <= r*(r-1)+4*d+2*z := by omega
  have h3 := Nat.mul_le_mul h1 h2
  simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h3
theorem small_budget (r d z : Nat) (hz : 1 <= z)
    (H : (r=7 ∧ 3 <= d) ∨ (r=6 ∧ 4 <= d)) :
    6*r*(r-1)*z <= (r-2)*z*(r*(r-1)+4*d+2*z) := by
  rcases H with ⟨rfl,hd⟩ | ⟨rfl,hd⟩
  · have h : 252 <= 5*(42+4*d+2*z) := by omega
    have h' := Nat.mul_le_mul_right z h
    simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h'
  · have h : 180 <= 4*(30+4*d+2*z) := by omega
    have h' := Nat.mul_le_mul_right z h
    simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h'
theorem residual_five : 3*5*4*1 <= 2*(5-2)*6*6 := by decide
theorem residual_six : 3*6*5*7 <= 2*(6-2)*11*11 := by decide
end DegreeTwoULC104
#print axioms DegreeTwoULC104.triangle_cost
#print axioms DegreeTwoULC104.budget_expand
#print axioms DegreeTwoULC104.large_budget
#print axioms DegreeTwoULC104.small_budget
#print axioms DegreeTwoULC104.residual_five
#print axioms DegreeTwoULC104.residual_six
