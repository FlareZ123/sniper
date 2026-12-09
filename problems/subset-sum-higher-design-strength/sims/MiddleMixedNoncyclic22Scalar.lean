import Std
namespace MiddleMixedNoncyclic22

theorem digit_center (p g q : Int) (hg : g ≠ 0)
    (h : g*(p-1) = g*(2*q)) : 2*q=p-1 := by
  have h' := Int.eq_of_mul_eq_mul_left hg h
  omega

theorem digit_lift (p g q r s : Int)
    (h : s = g*q+r) (hq : 2*q=p-1) (hr : 2*r+1=g) :
    2*s+1 = p*g := by
  calc
    2*s+1 = g*(2*q)+(2*r+1) := by
      rw [h, Int.mul_add]
      have hh : 2*(g*q)=g*(2*q) := by ac_rfl
      omega
    _ = g*(p-1)+g := by rw [hq, hr]
    _ = p*g := by rw [Int.mul_sub]; simp; rw [Int.mul_comm]

theorem free_top_digit (g q r s : Int) (h : s=g*q+r) (hr:2*r+1=g) :
    2*s+1 = g*(2*q+1) := by
  calc
    2*s+1 = g*(2*q)+(2*r+1) := by
      rw [h, Int.mul_add]
      have hh : 2*(g*q)=g*(2*q) := by ac_rfl
      omega
    _ = g*(2*q+1) := by rw [hr, Int.mul_add]; simp

theorem elementary8_sign (b : Int) (hb : b=0 ∨ b=1) : -16-32*b < 0 := by omega
theorem mixed8_sign (b h : Int) (hb : b=0 ∨ b=1) (hh : h=0 ∨ h=1)
    (hsub : b<=h) : -16+32*b-32*h < 0 := by omega

theorem positivity20 : (10:Nat)*(3*2^10+4*2^4+12*2^2)<48620 := by decide
theorem positivity24_elem : (12:Nat)*(7*2^12+2*2^8+14*2^4)<705432 := by decide
theorem positivity24_mixed : (12:Nat)*(3*2^12+2*2^8+4*2^6+6*2^4+8*2^2)<705432 := by decide
theorem positivity28 : (14:Nat)*(3*2^14+6*2^4+18*2^2)<10400600 := by decide

#print axioms digit_center
#print axioms digit_lift
#print axioms free_top_digit
#print axioms elementary8_sign
#print axioms mixed8_sign
#print axioms positivity20
#print axioms positivity24_elem
#print axioms positivity24_mixed
#print axioms positivity28
end MiddleMixedNoncyclic22
