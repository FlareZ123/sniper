import Std

namespace SignedBinary115

def bit (b : Bool) : Int := if b then 1 else 0

/-- The two-copy character cancellation, for each signed coefficient. -/
theorem pair_weight (a b : Bool) (z : Int) :
    z * bit a + z * bit (xor a b) =
      z * bit b + 2 * z * (if b then 0 else bit a) := by
  cases a <;> cases b <;> simp [bit] <;> omega

/-- Algebra behind the normalized two-copy recurrence. -/
theorem normalize (x : Rat) :
    ((1+x*x)/2+x)/2 = ((1+x)/2)^2 := by grind

/-- Factored obstruction at an interior minimum. -/
theorem interior_factor (r c : Rat) :
    r*r-(r+c*(r-1))=(r-1)*(r-c) := by grind

/-- Factored first derivative at a boundary minimum. -/
theorem boundary_factor (c d s : Rat) :
    2*c*d-(2*d-2*s*c*(c-1)) = 2*(c-1)*(d+s*c) := by grind

/-- Integer signed deviations have a nonnegative variance excess. -/
theorem integer_gap (z : Int) : 0 <= z*z-z := by
  by_cases h : z <= 0
  · have hh : 0 <= z*z := Int.mul_nonneg_of_nonpos_of_nonpos h h
    omega
  · have hh : 0 <= z*(z-1) := Int.mul_nonneg (by omega) (by omega)
    have he : z*(z-1) = z*z-z := by grind
    omega

/-- Zero integer variance excess means the multiplicity is exactly 0 or 1. -/
theorem integer_gap_zero (z : Int) (h : z*z-z=0) : z=0 ∨ z=1 := by
  have he : z*(z-1)=0 := by grind
  rcases Int.mul_eq_zero.mp he with hz|hz
  · exact Or.inl hz
  · right; omega

#print axioms pair_weight
#print axioms normalize
#print axioms interior_factor
#print axioms boundary_factor
#print axioms integer_gap
#print axioms integer_gap_zero
end SignedBinary115
