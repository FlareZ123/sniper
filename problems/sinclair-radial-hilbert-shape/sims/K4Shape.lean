import Std

namespace K4Shape

theorem left1 (q : Nat) : 4*q+13 < (q+8)*(q+8) := by
  simp only [Nat.add_mul, Nat.mul_add]
  omega
theorem left2 (q : Nat) : (q+8)*(3*q+7) < (4*q+13)*(4*q+13) := by
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc]
  have h : q*(3*q) = 3*(q*q) := by ac_rfl
  have h' : (4*q)*(4*q) = 16*(q*q) := by
    calc (4*q)*(4*q) = (4*4)*(q*q) := by ac_rfl
         _ = _ := rfl
  simp only [Nat.mul_left_comm q, Nat.mul_comm q 7, Nat.mul_comm q 13, Nat.mul_assoc] at *
  omega
theorem left3 (q : Nat) : 4*q+13 < (3*q+7)*(3*q+7) := by
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc]
  omega
theorem right1 (q : Nat) : 5*q+13 < (2*q+8)*(2*q+8) := by
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc]
  omega
theorem right2 (q : Nat) : (2*q+8)*(q+7) < (5*q+13)*(5*q+13) := by
  have h : (2*q)*q = 2*(q*q) := by ac_rfl
  have h' : (5*q)*(5*q) = 25*(q*q) := by
    calc (5*q)*(5*q) = (5*5)*(q*q) := by ac_rfl
         _ = _ := rfl
  simp only [Nat.add_mul,Nat.mul_add,Nat.mul_assoc,Nat.mul_left_comm q,Nat.mul_comm q 7,Nat.mul_comm q 13] at *
  omega
theorem right3 (q : Nat) : 5*q+13 < (q+7)*(q+7) := by
  simp only [Nat.add_mul,Nat.mul_add]
  omega

theorem oddCenterLeft (q b u v w : Nat) (hu : v <= u) (hv : v < b) (hw : w <= b) :
  (4*q+14)*u+(q+8)*b+(3*q+7)*v+w <
  2*v+(15+5*q)*u+(13+3*q)*b := by
  have hq : q*v <= q*u := Nat.mul_le_mul_left q hu
  have hb : q*v <= q*b := Nat.mul_le_mul_left q (Nat.le_of_lt hv)
  simp only [Nat.add_mul,Nat.mul_assoc]
  omega
theorem oddCenterRight (q b u v w : Nat) (hu : v <= u) (hv : v < b) (hw : w <= v) :
  (5*q+14)*u+(q+7)*b+(2*q+8)*v+w <
  2*v+(15+5*q)*u+(13+3*q)*b := by
  have hb : q*v <= q*b := Nat.mul_le_mul_left q (Nat.le_of_lt hv)
  simp only [Nat.add_mul,Nat.mul_assoc]
  omega

#print axioms left1
#print axioms left2
#print axioms left3
#print axioms right1
#print axioms right2
#print axioms right3
#print axioms oddCenterLeft
#print axioms oddCenterRight
end K4Shape
