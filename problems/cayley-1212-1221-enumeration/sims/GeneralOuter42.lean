import Std

namespace GeneralOuter42

def Q (k : Nat) : Nat := if k ≤ 1 then 0 else if k = 2 then 1 else if k = 3 then 3 else 3*k-7

theorem Qmono (i j : Nat) (h : i ≤ j) : Q i ≤ Q j := by
  unfold Q
  split <;> split <;> try omega
  all_goals (repeat' first | split | omega)

theorem marker_bound (h C e ell q M : Int)
    (hh : 2 ≤ h) (hc : C ≤ q) (he : C-e ≤ ell)
    (hm : M ≤ (h-1)*C-e) : M ≤ (h-2)*q+ell := by
  have hp := Int.mul_le_mul_of_nonneg_left hc (by omega : 0 ≤ h-2)
  have heq : (h-1)*C = (h-2)*C+C := by
    simp only [Int.sub_mul, Int.one_mul]
    omega
  omega

theorem primitive_marker_bound (h C e ell q M : Int)
    (hh : 2 ≤ h) (hc : C ≤ q) (he : C-e ≤ ell)
    (hm : M ≤ (h-1)*C-e) : 2*M+e ≤ (2*h-3)*q+ell := by
  have hp := Int.mul_le_mul_of_nonneg_left hc (by omega : 0 ≤ 2*h-3)
  have heq : (2*h-3)*C = 2*((h-1)*C)-C := by
    simp only [Int.sub_mul, Int.one_mul, Int.mul_sub, Int.mul_assoc]
    omega
  omega

theorem degree_bound (n ell s h q E M : Int)
    (hl : ell ≤ n) (he : E ≤ (s-1)*n+ell)
    (hm : M ≤ (h-2)*q+ell) : E+M ≤ (s+1)*n+(h-2)*q := by
  have heq : (s+1)*n = (s-1)*n+2*n := by
    simp only [Int.add_mul, Int.sub_mul, Int.one_mul]
    omega
  omega

theorem primitive_bound (n ell s h q E M e L : Int)
    (hl : ell ≤ n) (he : E ≤ (s-1)*n+ell)
    (hm : 2*M+e ≤ (2*h-3)*q+ell)
    (hL : L ≤ 2*(E+M)+1-(2*ell-e)) :
    L ≤ (2*s-1)*n+1+(2*h-3)*q := by
  have heq : (2*s-1)*n = 2*((s-1)*n)+n := by
    simp only [Int.sub_mul, Int.mul_sub, Int.one_mul, Int.mul_assoc]
    omega
  omega

theorem degree_equality_forces_long (n ell s h q E M : Int)
    (hl : ell ≤ n) (he : E ≤ (s-1)*n+ell)
    (hm : M ≤ (h-2)*q+ell)
    (hE : E+M = (s+1)*n+(h-2)*q) : ell=n := by
  have heq : (s+1)*n = (s-1)*n+2*n := by
    simp only [Int.add_mul, Int.sub_mul, Int.one_mul]
    omega
  omega

theorem primitive_equality_forces_long (n ell s h q E M e L : Int)
    (hl : ell ≤ n) (he : E ≤ (s-1)*n+ell)
    (hm : 2*M+e ≤ (2*h-3)*q+ell)
    (hL : L ≤ 2*(E+M)+1-(2*ell-e))
    (hEq : L = (2*s-1)*n+1+(2*h-3)*q) : ell=n := by
  have heq : (2*s-1)*n = 2*((s-1)*n)+n := by
    simp only [Int.sub_mul, Int.mul_sub, Int.one_mul, Int.mul_assoc]
    omega
  omega

#print axioms Qmono
#print axioms marker_bound
#print axioms primitive_marker_bound
#print axioms degree_bound
#print axioms primitive_bound
#print axioms degree_equality_forces_long
#print axioms primitive_equality_forces_long
end GeneralOuter42
