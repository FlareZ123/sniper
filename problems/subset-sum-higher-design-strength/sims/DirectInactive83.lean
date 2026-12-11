import Init
import Std.Tactic

namespace DirectInactive83

theorem first_unit_gap (p g : Nat) (hp : 5 <= p) (hg : p*p <= g) :
    p*p+4*p+3 < 4*g-(p*p+4*p-1) := by
  have h1 : 5*p <= p*p := Nat.mul_le_mul_right _ hp
  rw [Nat.mul_comm 5 p] at h1
  omega

theorem first_large_gap (p g : Nat) (hp : 3 <= p) (hg : p*p <= g) :
    2*(p*p)+2*p < 10*g-10-(p*p-1) := by
  have h1 : 3*p <= p*p := Nat.mul_le_mul_right _ hp
  omega

theorem second_gap (p g : Nat) (hp : 3 <= p) (hg : p*p <= g) :
    27*(p*p)+18*p < 4*(g*g) := by
  have h1 : 9 <= p*p := Nat.mul_le_mul hp hp
  have h2 : 3*p <= p*p := Nat.mul_le_mul_right _ hp
  have h3 : 9*(p*p) <= g*g := by
    exact Nat.mul_le_mul (by omega) hg
  have h4 : 4*(9*(p*p)) <= 4*(g*g) := Nat.mul_le_mul_left _ h3
  omega

theorem third_p3_gap (g : Nat) (hg : 27 <= g) :
    192*g < (11*g-2)*(g-2) := by
  have h1 : 25*(10*g) <= (g-2)*(11*g-2) := Nat.mul_le_mul (by omega) (by omega)
  rw [Nat.mul_comm (g-2) (11*g-2)] at h1
  omega

#print axioms first_unit_gap
#print axioms first_large_gap
#print axioms second_gap
#print axioms third_p3_gap
end DirectInactive83
