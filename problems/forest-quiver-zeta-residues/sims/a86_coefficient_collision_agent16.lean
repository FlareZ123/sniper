import Lean

/-!
# Exact coefficient collision in the A86 x/y expansion

The real-interval evaluator must retain the absolute magnitude of each
integer coefficient. The two ordered x/y choices formalized below have the
same normalized kernel key and both contribute +1 times the same z coefficient.
Consequently their Counter entry has coefficient 2*c_z, not c_z.
-/

namespace A86CoefficientCollision16

def X : Int := 2177
def Z : Int := -1

/-- The normalized kernel key: total numerator exponent, the sorted first
    two denominator exponents, and the third denominator exponent. -/
def kernelKey (mx my mz ex ey ez : Int) : Int × Nat × Nat × Nat :=
  (ex + ey + ez,
   min (Int.natAbs (X + mx)) (Int.natAbs (X + my)),
   max (Int.natAbs (X + mx)) (Int.natAbs (X + my)),
   Int.natAbs (2*X + Z + mx + my + mz)

/-- Swapping the two x/y message choices leaves the complete key unchanged. -/
theorem swapped_terms_same_key (mz ez : Int) :
    kernelKey 0 (-241) mz (-241) (-241) ez =
    kernelKey (-241) 0 mz (-482) 0 ez := by
  simp [kernelKey, X, Z, min_comm, max_comm]

/-- For either allowed z-term, the third denominator is larger than 2177,
    so the displayed min/max/third tuple is exactly the sorted denominator
    triple used by the source Counter. -/
theorem third_denominator_above (mz : Int) (hmz : -1449 ≤ mz) :
    2177 < 2*X + Z - 241 + mz := by
  norm_num [X, Z]
  omega

def coefficientA (cz : Int) : Int := (-1) * (-1) * cz
def coefficientB (cz : Int) : Int := 1 * 1 * cz

theorem merged_coefficient (cz : Int) :
    coefficientA cz + coefficientB cz = 2 * cz := by
  simp [coefficientA, coefficientB]
  ring

/-- The untied x-leaf weight in row 7 is in [1,119]. -/
theorem untied_weight_bounds (wy wz : Int)
    (hwy : 1 ≤ wy) (hwz : 1 ≤ wz) (hsum : wy+wz < 121) :
    1 ≤ 121-wy-wz ∧ 121-wy-wz ≤ 119 := by
  omega

/-- A shifted x-label cannot be 0 or -241 in the allowed weight range. -/
theorem shifted_x_label_le (mx wb : Int)
    (hmx : mx ≤ 0) (hwb : 1 ≤ wb) :
    mx - 1089 - wb ≤ -1090 := by
  omega

/-- The y-leaf shift is -1210: its two shifted labels are -1210 and -1451. -/
theorem y_shifted_labels :
    (0:Int)-1210 = -1210 ∧ (-241:Int)-1210 = -1451 := by
  norm_num

end A86CoefficientCollision16

#print axioms A86CoefficientCollision16.swapped_terms_same_key
#print axioms A86CoefficientCollision16.merged_coefficient
