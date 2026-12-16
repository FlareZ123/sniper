import Std
namespace Pole46
def pole (m r a b : Nat) : Nat := (m-r)*a+r*b+m+1
theorem lower_order (m r a b : Nat) (hr : 0 < r) (hm : r <= m)
    (hab : b < a) : pole m r a b < pole m 0 a b := by
  have h := Nat.mul_lt_mul_of_pos_left hab hr
  have hsum : (m-r)*a + r*a = m*a := by
    rw [<- Nat.add_mul, Nat.sub_add_cancel hm]
  simp [pole]
  omega
theorem higher_order (m r s a b : Nat) (hrs : r < s) (hsm : s <= m)
    (hab : a < b) : pole m r a b < pole m s a b := by
  have hrm : r <= m := by omega
  have hd : 0 < s-r := by omega
  have h := Nat.mul_lt_mul_of_pos_left hab hd
  have h1 : (m-s)*a+(s-r)*a = (m-r)*a := by
    rw [<- Nat.add_mul]
    congr 1
    omega
  have h2 : r*b+(s-r)*b=s*b := by
    rw [<- Nat.add_mul]
    congr 1
    omega
  simp [pole]
  omega
theorem positive_weight (m r a b : Nat) (hm : 0 < m) (hr : r <= m) :
    0 < (m-r)*(a+1)+r*(b+1) := by
  have h1 : (m-r)*1 <= (m-r)*(a+1) := Nat.mul_le_mul_left _ (by omega)
  have h2 : r*1 <= r*(b+1) := Nat.mul_le_mul_left _ (by omega)
  simp at h1 h2
  omega
theorem mixed_three (a b : Int) (ha : 0 < a) (hb : 0 < b) :
    0 < a*b*b*(a+2*b+3) := by
  exact Int.mul_pos (Int.mul_pos (Int.mul_pos ha hb) hb) (by omega)
theorem gram_det (s : Int) : s*0-1*1 = -1 := by simp
theorem nonproportional (a b c : Int) (hab : a ≠ b) (hc : 0 < c) :
    a*(b-c) ≠ -b*(c-a) := by
  intro h
  have hh : (b-a)*c=0 := by grind
  have := Int.mul_eq_zero.mp hh
  rcases this with h | h <;> omega
theorem even_mixed_degree (e d : Int) (he : e % 2 = 0) : e+2*d ≠ -3 := by omega
theorem principal_cancel (p c g : Int) : (p-c*g)+(p+c*g)=2*p := by grind
#print axioms lower_order
#print axioms higher_order
#print axioms positive_weight
#print axioms mixed_three
#print axioms gram_det
#print axioms nonproportional
#print axioms even_mixed_degree
#print axioms principal_cancel
end Pole46
