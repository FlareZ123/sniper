import Std

namespace ZigzagCap95

-- The degree-two contributions after taking the first/last terms out of
-- the differential recurrences.  Four times their coefficients are used.
-- These are scalar checks, not a formalization of the counting identities.

theorem even_coeffs (A k : Int) (hA : 1 ≤ A) (hk : 0 ≤ k)
    (h : k ≤ 2*A) :
    0 ≤ k ∧ 0 ≤ 4*A-2*k ∧ 0 ≤ 4*A*(A-1)+k := by
  have h1 : 0 ≤ A := by omega
  have h2 : 0 ≤ A-1 := by omega
  have h3 := Int.mul_nonneg (show 0 ≤ 4*A by omega) h2
  omega

theorem odd_coeffs (A k : Int) (hA : 1 ≤ A) (hk : 0 ≤ k)
    (h : k ≤ 4*A) :
    0 ≤ k ∧ 0 ≤ 8*A-2*k ∧ 0 ≤ 8*A*(A-1)+k := by
  have h2 : 0 ≤ A-1 := by omega
  have h3 := Int.mul_nonneg (show 0 ≤ 8*A by omega) h2
  omega

theorem even_expansion (A k z : Int) :
    2*(1+(2*A-1)*z)*A*z + 2*A*z*(1-z) + k*(1-z)*(1-z) =
    k + (4*A-2*k)*z + (4*A*(A-1)+k)*z*z := by
  grind

theorem odd_expansion (A k z : Int) :
    4*(1+(2*A-1)*z)*A*z + 4*A*z*(1-z) + k*(1-z)*(1-z) =
    k + (8*A-2*k)*z + (8*A*(A-1)+k)*z*z := by
  grind

-- Integer caps that suffice for the induction at every order <= n.
theorem cap_even (A n : Int) (h : n ≤ 2*A+2) : n-2 ≤ 2*A := by omega

theorem cap_odd (A n : Int) (hA : 1 ≤ A) (h : n ≤ 2*A+3) :
    n-1 ≤ 4*A := by omega

-- Four scaled coefficients for the base cases, including all zeros.
theorem base_two (A : Int) (hA : 1 ≤ A) :
    0 ≤ A ∧ 0 ≤ A*(A-1) := by
  exact ⟨by omega, Int.mul_nonneg (by omega) (by omega)⟩

theorem base_three (A : Int) (hA : 1 ≤ A) :
    0 ≤ A ∧ 0 ≤ A*(A-1) ∧ 0 ≤ 2*A*(A-1) ∧ 0 ≤ 2*A-1 := by
  refine ⟨by omega, Int.mul_nonneg (by omega) (by omega),
    Int.mul_nonneg (by omega) (by omega), by omega⟩

#print axioms even_coeffs
#print axioms odd_coeffs
#print axioms even_expansion
#print axioms odd_expansion
#print axioms cap_even
#print axioms cap_odd
#print axioms base_two
#print axioms base_three

end ZigzagCap95
