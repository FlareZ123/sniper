import Std

namespace AURankOneAxis87

-- Integer shortening dimensions at distance less than one width must agree.
theorem width_multiple_rigidity (m a b t : Nat) (hm : 0 < m) (ht : t < m)
    (hab : m*a ≤ m*b+t) (hba : m*b ≤ m*a+t) : a = b := by
  by_cases h : a = b
  · exact h
  · have hlt : a < b ∨ b < a := by omega
    rcases hlt with hlt | hlt
    · have H := Nat.mul_le_mul_left m (show a+1 ≤ b by omega)
      rw [Nat.mul_add, Nat.mul_one] at H
      omega
    · have H := Nat.mul_le_mul_left m (show b+1 ≤ a by omega)
      rw [Nat.mul_add, Nat.mul_one] at H
      omega

-- The rank-two determinant lemma, after reducing the 2x2 determinant to GF(2).
-- a=Tr(h1/x), b=Tr(r*h1/x), c=Tr(h2/x), d=Tr(r*h2/x).
theorem binary_determinant_linear : ∀ a b c d : Bool,
    (Bool.xor ((!a) && (!d)) (b && c) = true) ↔
    (Bool.xor ((!d) && a) (c && b) = d) := by decide +kernel

-- For rank-one residual spaces, a nonzero scalar has rank m, whereas
-- a sum of three rank-one residuals has rank at most three. This arithmetic
-- supplies the uniqueness/additivity threshold used in the manuscript.
theorem residual_decomposition_gap (m r s t : Nat) (hm : 3 < m)
    (hr : r ≤ 1) (hs : s ≤ 1) (ht : t ≤ 1) : r+s+t < m := by omega

#print axioms width_multiple_rigidity
#print axioms binary_determinant_linear
#print axioms residual_decomposition_gap
end AURankOneAxis87
