import Std

namespace OddDualRefinement53

-- Dimensions of the annihilator of three independent translates.
theorem dual_intersection_dim (m b r a : Nat) (hm : m = 9) (hb : b = 5)
    (hr : r + 2*b = 2*m) (ha : a + 3*b = 2*m) : r = 8 ∧ a = 3 := by omega

-- A hypothetical pair of rows in P4 has three translates in P6^2.
theorem impossible_double_progression (b : Nat) (hb : b = 5)
    (h : 3*b ≤ 2*7) : False := by omega

-- Rank metric quotient Singleton arithmetic, for b columns over K/D.
theorem endpoint_singleton (b m : Nat) (hb : 2 ≤ b) (hm : 2 ≤ m)
    (h : m*(b-2) ≤ (m-2)*(b-1)) : 2*b ≤ m+2 := by
  have h1 : m*(b-2) + 2*m = m*b := by
    rw [Nat.mul_comm 2 m, ← Nat.mul_add]; congr 1; omega
  have h2 : (m-2)*(b-1) + (m-2) = (m-2)*b := by
    rw [← Nat.mul_succ]; congr 1; omega
  have h3 : (m-2)*b + 2*b = m*b := by
    rw [← Nat.add_mul]; congr 1; omega
  omega

-- The quotient code defect is exactly one in the odd endpoint.
theorem odd_defect : (9-2)*(5-1) = 9*(5-2)+1 := by decide

theorem even_mrd : (8-2)*(5-1) = 8*(5-2) := by decide

-- A 3-dimensional polynomial coefficient space with a rational-function
-- intersection of dimension at least 2 forces reduced degree <=1.
theorem mobius_degree (d c : Nat) (hd : 1 ≤ d) (hc : 2 ≤ c) (h : c+d ≤ 3) : d = 1 := by omega

-- Dimensions of the vertical differences and polynomial convolution image.
theorem convolution_dims : 3*5 = (6+1)+(7+1) ∧ 2*4 = 7+1 := by decide

#print axioms dual_intersection_dim
#print axioms impossible_double_progression
#print axioms endpoint_singleton
#print axioms odd_defect
#print axioms even_mrd
#print axioms mobius_degree
#print axioms convolution_dims
end OddDualRefinement53
