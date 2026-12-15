import Std

namespace RectCore16

-- A non-designated vertex can be removed while a red vertex remains.
theorem extra_vertex (r i : Nat) (h : i < r) :
    r-i+1 ≤ 2*(r-i) := by omega

-- The coefficient-ratio bound absorbs the factorial denominator.
theorem ratio_product (r i : Nat) (h : i < r) :
    (r-i+1)*(2*r*r) ≤ (r-i)*(4*r*r) := by
  have hh := Nat.mul_le_mul_right (2*r*r) (extra_vertex r i h)
  simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hh

-- Uniform elementary rational constants for the top Bernstein coordinate.
theorem top_constant : 3*713 ≥ 5*408 := by decide

theorem square_bounds (r K : Nat) (hr : 2 ≤ r) (hK : 16*r*r ≤ K) :
    16*(K+r+1) ≤ 17*K ∧ 32*(r-1) ≤ K := by
  have h1 : 2*r ≤ r*r := Nat.mul_le_mul_right r hr
  rw [Nat.mul_assoc] at hK
  omega

theorem geometric_reserve (r K : Nat) (h : 16*r*r ≤ K) :
    4*(4*r*r) ≤ K := by
  rw [Nat.mul_assoc] at h
  rw [Nat.mul_assoc 4 r r]
  omega

-- The exact identity used in descending radix carry.
theorem radix_identity (K t : Int) :
    K*(t+1) = (K-1)*t+(t+K) := by
  rw [Int.mul_add, Int.mul_one, Int.sub_mul, Int.one_mul]
  omega

-- Constant payments q*(t+2)^2 + z*(t+1)^2 use at most C/4+9/4 words.
theorem quadratic_word_budget (A C q z : Int) (hz : 0 ≤ z ∧ z ≤ 3)
    (hC : C = 4*q+z) (hA : 4*A ≥ C+9) : 0 ≤ A-q-z := by omega

theorem quadratic_linear_budget (B C q z : Int) (hz : 0 ≤ z ∧ z ≤ 3)
    (hC : C = 4*q+z) (hB : B ≥ C+3) : 0 ≤ B-4*q-2*z := by omega

theorem quadratic_upper_budget (A B C q z K : Int)
    (hz : 0 ≤ z ∧ z ≤ 3) (hK : 2 ≤ K) (hC : C = 4*q+z)
    (h : 4*K*A-K*C-4*B+4*C ≥ 12*K-6) :
    B-4*q-2*z ≤ K*(A-q-z) := by
  have hzK := Int.mul_le_mul_of_nonneg_left hz.2 (show 0 ≤ 3*K-4 by omega)
  rw [Int.mul_sub, Int.mul_sub]
  rw [hC, Int.mul_add, Int.mul_comm K (4*q), Int.mul_assoc] at h
  rw [Int.sub_mul] at hzK
  rw [Int.mul_assoc 4 q K, Int.mul_comm q K] at h
  rw [Int.mul_assoc 3 K z, Int.sub_mul, Int.mul_assoc 3 K 3, Int.mul_comm K 3, ← Int.mul_assoc 3 3 K] at hzK
  omega

end RectCore16
#print axioms RectCore16.extra_vertex
#print axioms RectCore16.ratio_product
#print axioms RectCore16.top_constant
#print axioms RectCore16.square_bounds
#print axioms RectCore16.geometric_reserve
#print axioms RectCore16.radix_identity
#print axioms RectCore16.quadratic_word_budget
#print axioms RectCore16.quadratic_linear_budget
#print axioms RectCore16.quadratic_upper_budget
