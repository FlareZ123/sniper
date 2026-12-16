import Std

namespace AnnulusMoment20

/-- The ceiling choice h = ceil(2*n/m) is in the range of Lopez--Pirola. -/
theorem cb_parameters (n m h : Nat)
    (hm : 4 ≤ m) (hh : 2 ≤ h) (hlo : 2*n ≤ h*m)
    (hhi : h*m ≤ 2*n + m) (hlarge : 16*n ≤ m*m) :
    2*h ≤ m ∧ n+1 ≤ h*(m-h+3) := by
  have hmpos : 0 < m := by omega
  have hm4 : 4*m ≤ m*m := Nat.mul_le_mul_right m hm
  have hh2 : (2*h)*m ≤ m*m := by
    have H := Nat.mul_le_mul_left 2 hhi
    rw [← Nat.mul_assoc, Nat.mul_add] at H
    have heq : 2*(2*n) = 4*n := by omega
    rw [heq] at H
    omega
  have hmid : 2*h ≤ m := Nat.le_of_mul_le_mul_right hh2 hmpos
  have hr : m+2 ≤ 2*(m-h+3) := by omega
  have hmul := Nat.mul_le_mul_left h hr
  rw [Nat.mul_add] at hmul
  have heq : h*(2*(m-h+3)) = 2*(h*(m-h+3)) := by
    simp [Nat.mul_left_comm]
  rw [heq] at hmul
  have ht : 4 ≤ h*2 := by omega
  exact ⟨hmid, by omega⟩

/-- The degree budget for the auxiliary reduced plane curve. -/
theorem curve_degree_budget (n m h : Nat)
    (hhi : h*m ≤ 2*n + m) : (h-1)*m ≤ 2*n := by
  by_cases hh : h = 0
  · simp [hh]
  · have H : h-1+1 = h := by omega
    have hm' : (h-1+1)*m = h*m := by rw [H]
    rw [Nat.add_mul, Nat.one_mul] at hm'
    omega

/-- Elementary weighted-deletion budget, used in the independent extraction lemma. -/
theorem deletion_budget (n m d k : Nat)
    (hscale : 4*n ≤ (d+3)*m)
    (hdelete : k*(d*(d+3)) ≤ 2*n) : 2*(k*d) ≤ m := by
  have h : (2*(k*d))*(d+3) ≤ m*(d+3) := by
    calc
      (2*(k*d))*(d+3) = 2*(k*(d*(d+3))) := by simp [Nat.mul_assoc]
      _ ≤ 2*(2*n) := Nat.mul_le_mul_left 2 hdelete
      _ = 4*n := by omega
      _ ≤ (d+3)*m := hscale
      _ = m*(d+3) := Nat.mul_comm _ _
  exact Nat.le_of_mul_le_mul_right h (by omega)

#print axioms cb_parameters
#print axioms curve_degree_budget
#print axioms deletion_budget

end AnnulusMoment20
