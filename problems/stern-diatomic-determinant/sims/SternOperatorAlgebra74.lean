import Std

namespace SternOperatorAlgebra74

theorem order_three_q_relation {R : Type} [Ring R] (r : R)
    (hr : r * r * r = 1) :
    (r + r * r) * (r + r * r) = (r + r * r) + (r + r * r) + 1 := by
  calc
    (r + r * r) * (r + r * r) = r * r + r * (r * r) + (r * r) * r + (r * r) * (r * r) := by
      simp [mul_add, add_mul, add_assoc]
    _ = r * r + 1 + 1 + r := by
      rw [← mul_assoc r r r, hr]
      rw [mul_assoc r r r, hr]
      simp [mul_assoc]
    _ = (r + r * r) + (r + r * r) + 1 := by
      simp [add_assoc]

theorem left_twice_inverse {R : Type} [Ring R] (q k : R)
    (hk : k * k = 1) (hq : q * q = q + q + 1) :
    (q * k) * (k * q - k) = 1 + 1 := by
  calc
    (q * k) * (k * q - k) = (q * k) * (k * q) - (q * k) * k := by rw [mul_sub]
    _ = q * (k * k) * q - q * (k * k) := by simp [mul_assoc]
    _ = q * q - q := by rw [hk]; simp
    _ = 1 + 1 := by rw [hq]; simp [add_assoc]

theorem right_twice_inverse {R : Type} [Ring R] (q k : R)
    (hk : k * k = 1) (hq : q * q = q + q + 1) :
    (k * q - k) * (q * k) = 1 + 1 := by
  calc
    (k * q - k) * (q * k) = (k * q) * (q * k) - k * (q * k) := by rw [sub_mul]
    _ = k * (q * q) * k - k * q * k := by simp [mul_assoc]
    _ = k * (q + q + 1) * k - k * q * k := by rw [hq]
    _ = 1 + 1 := by rw [mul_add, mul_add, add_mul, add_mul, mul_one, mul_one, hk]; simp [mul_assoc, add_assoc]

#print axioms order_three_q_relation
#print axioms left_twice_inverse
#print axioms right_twice_inverse

end SternOperatorAlgebra74
