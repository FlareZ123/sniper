import Std

namespace MidOverlap31

-- The exact discrete maximum of p/((p+t)(p+t+1)) is at p=t or t+1.
theorem denominator_bound (p t : Int) : (4*t+2)*p <= (p+t)*(p+t+1) := by
  have h : 0 <= (p-t)*(p-t-1) := by
    by_cases hpt : p-t <= 0
    · exact Int.mul_nonneg_of_nonpos_of_nonpos hpt (by omega)
    · exact Int.mul_nonneg (by omega) (by omega)
  grind

-- Rounded transport affine constant is nonnegative, bounded by the new
-- leading multiplicity times the available low shift.
theorem exchange (lo hi k b : Nat) (hl : lo <= hi)
    (_hb : k <= b) (hc : hi*k <= lo*b) :
    lo*b-hi*k <= lo*(b-k) := by
  have hm := Nat.mul_le_mul_right k hl
  rw [Nat.mul_sub_left_distrib]
  omega

-- The boundary of the two reciprocal-budget estimate; cleared denominators.
theorem reciprocal_slack (q : Int) (hq : 4 <= q) :
    0 <= q*(q-4) := by
  exact Int.mul_nonneg (by omega) (by omega)

theorem boundary_large (a : Int) (ha : 30 <= a) :
    12*a < (a+1)*(a+3) := by
  have h : 0 <= (a-30)*(a-8) := Int.mul_nonneg (by omega) (by omega)
  grind

-- Sum of the two seed ratios has numerator bounded by a(a+1)(p+r).
theorem seed_sum (a p r P R : Nat) (hp : P <= a) (hr : R <= a)
    (hs : p+r <= a) : P*(P+1)*r + R*(R+1)*p <= a*(a+1)*a := by
  have hP : P*(P+1) <= a*(a+1) := Nat.mul_le_mul hp (by omega)
  have hR : R*(R+1) <= a*(a+1) := Nat.mul_le_mul hr (by omega)
  calc
    P*(P+1)*r + R*(R+1)*p <= a*(a+1)*r + a*(a+1)*p := Nat.add_le_add (Nat.mul_le_mul_right r hP) (Nat.mul_le_mul_right p hR)
    _ = a*(a+1)*(r+p) := by exact (Nat.mul_add (a*(a+1)) r p).symm
    _ <= a*(a+1)*a := Nat.mul_le_mul_left _ (by omega)

-- Bilinear split allocation maximum after clearing its positive denominator.
theorem seed_split (x y : Int) : 4*x*y <= (x+y)*(x+y) := by
  have hs : 0 <= (x-y)*(x-y) := by
    by_cases h : 0 <= x-y
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  grind

end MidOverlap31
#print axioms MidOverlap31.denominator_bound
#print axioms MidOverlap31.exchange
#print axioms MidOverlap31.reciprocal_slack
#print axioms MidOverlap31.boundary_large
#print axioms MidOverlap31.seed_sum
#print axioms MidOverlap31.seed_split
