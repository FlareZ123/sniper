import Std

namespace WordBall94

def F (n : Nat) : Nat := 1 + (n+1)*(n+1)/4

theorem even_payment (a l k x : Nat) (ha : a < l) (hk : 1 ≤ k)
    (hx : x ≤ a+k*l) : x ≤ k*(2*l) := by
  have hl : l ≤ k*l := by
    calc
      l = 1*l := by simp
      _ ≤ k*l := Nat.mul_le_mul_right l hk
  have he : k*(2*l) = 2*(k*l) := by ac_rfl
  omega

theorem origin_square (a h : Nat) (ha : F a < h) : (a+1)*(a+1) < 4*h := by
  unfold F at ha
  omega

theorem odd_payment (a h g x : Nat) (ha : F a < h)
    (hg : 3*h ≤ g) (hx : x ≤ g+a) (hsmall : g < x) :
    3*((a+1)*(a+1)) < 4*x ∧ x ≤ g+a := by
  have hh := origin_square a h ha
  omega

theorem budget_tail (m : Nat) (hm : 2000 ≤ m) :
    576*(m*m) ≤ 576*(m*m) + m ∧ 576*m+1440 ≤ m*m := by
  have h := Nat.mul_le_mul_right m hm
  omega

theorem tail_comparison (m : Nat) (hm : 2000 ≤ m) :
    36125*((m+1)*(m+1)) < 36864*(m*m) := by
  have h := Nat.mul_le_mul_right m hm
  have e : (m+1)*(m+1) = m*m+2*m+1 := by
    simp [Nat.add_mul, Nat.mul_add]
    omega
  rw [e]
  omega

#print axioms even_payment
#print axioms origin_square
#print axioms odd_payment
#print axioms budget_tail
#print axioms tail_comparison
end WordBall94
