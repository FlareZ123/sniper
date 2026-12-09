import Std

-- A marker confined outside an ordinary target gives the quadratic anchor.
theorem marker_loss (a b : Nat) (hb : 0 < b) :
    (3*b-2)*(a+b) <= (3*(a+b)-2)*b := by
  have h : 3*(a+b)-2 = 3*a + (3*b-2) := by omega
  rw [h, Nat.mul_add, Nat.add_mul]
  have t := Nat.mul_le_mul_right a (Nat.sub_le (3*b) 2)
  have h1 : (3*b-2)*a <= (3*a)*b := by
    simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using t
  omega

-- The square telescoping charge for a single child and its complement.
theorem quadratic_charge (a b : Nat) :
    a*b + a*a + b*b <= (a+b)*(a+b) := by
  rw [Nat.add_mul, Nat.mul_add, Nat.mul_add]
  rw [Nat.mul_comm b a]
  omega

#print axioms marker_loss
#print axioms quadratic_charge
