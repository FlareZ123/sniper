import Std

namespace MonotoneRadix71

/-- The normalized horizontal residual after selecting a block whose
    horizontal/vertical slope is r, followed by slope s. -/
theorem residual_identity (r s q q' z t : Rat)
    (hs : 0 < s) (ht : s*t = r-s)
    (hq : s*q' = r*q - (r-s)*z) :
    q' = q-t*(z-q) := by
  have hz : s*(q'-(q-t*(z-q))) = 0 := by grind
  have hn : s != 0 := by grind
  grind

/-- Directed rounding of a nonnegative residual in the non-saturation case. -/
theorem positive_descent (q t g b e q' : Rat)
    (ht : 0 <= t) (hb : 0 <= b) (hg : b <= g)
    (hq : t*g <= q) (he : -b/2 <= e ∧ e <= b/2)
    (hstep : q' = q-t*(g+e)) :
    -(q-t*g/2) <= q' ∧ q' <= q-t*g/2 := by
  have h1 := Rat.mul_le_mul_of_nonneg_left he.1 ht
  have h2 := Rat.mul_le_mul_of_nonneg_left he.2 ht
  have h3 := Rat.mul_le_mul_of_nonneg_left hg ht
  constructor <;> grind

/-- Directed rounding of a nonpositive residual in the non-saturation case. -/
theorem negative_descent (q t g b e q' : Rat)
    (ht : 0 <= t) (hb : 0 <= b) (hg : b <= g)
    (hq : t*g <= -q) (he : -b/2 <= e ∧ e <= b/2)
    (hstep : q' = q+t*g-t*e) :
    -(-q-t*g/2) <= q' ∧ q' <= -q-t*g/2 := by
  have h1 := Rat.mul_le_mul_of_nonneg_left he.1 ht
  have h2 := Rat.mul_le_mul_of_nonneg_left he.2 ht
  have h3 := Rat.mul_le_mul_of_nonneg_left hg ht
  constructor <;> grind

/-- In the saturation case the ideal residual is zero. Only rounding remains. -/
theorem saturation_error (t b e q' : Rat)
    (ht : 0 <= t) (he : -b/2 <= e ∧ e <= b/2)
    (hstep : q' = -t*e) :
    -(t*b/2) <= q' ∧ q' <= t*b/2 := by
  have h1 := Rat.mul_le_mul_of_nonneg_left he.1 ht
  have h2 := Rat.mul_le_mul_of_nonneg_left he.2 ht
  constructor <;> grind

/-- The normalized rounding error is exactly the adjacent-radix increment. -/
theorem rounding_scale (r s t a a' b b' R : Rat)
    (ha : r*b=a) (ha' : s*b'=a') (hR : R*a'=a)
    (ht : s*t=r-s) (hs : 0 < s) :
    t*b=R*b'-b := by
  have hz : s*(t*b-(R*b'-b))=0 := by grind
  grind

/-- One step of the Abel identity for the horizontal block sum. -/
theorem abel_step (h s v r r' : Rat) :
    h+r*v-r'*(s+v) = (h-r*s)+(r-r')*(s+v) := by grind

/-- If each vertical partial total stays within B, the monotone-slope
    horizontal bound propagates as a telescoping weighted budget. -/
theorem abel_budget (h s B r r' : Rat)
    (hr : 0 <= r') (hd : r' <= r) (hs : -B <= s ∧ s <= B)
    (hh : -(B*r) <= h ∧ h <= B*r) :
    -(B*r+B*(r-r')) <= h+(r-r')*s ∧
    h+(r-r')*s <= B*r+B*(r-r') := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hs.1 (show 0 <= r-r' by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left hs.2 (show 0 <= r-r' by grind)
  constructor <;> grind

/-- A stronger telescoping form: budget initially B*(r0-r), after the
    slope drops from r to r' it becomes B*(r0-r'). -/
theorem abel_telescope (h s B r0 r r' : Rat)
    (hd : r' <= r) (hs : -B <= s ∧ s <= B)
    (hh : -(B*(r0-r)) <= h ∧ h <= B*(r0-r)) :
    -(B*(r0-r')) <= h+(r-r')*s ∧
    h+(r-r')*s <= B*(r0-r') := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hs.1 (show 0 <= r-r' by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left hs.2 (show 0 <= r-r' by grind)
  constructor <;> grind

#print axioms residual_identity
#print axioms positive_descent
#print axioms negative_descent
#print axioms saturation_error
#print axioms rounding_scale
#print axioms abel_step
#print axioms abel_budget
#print axioms abel_telescope

end MonotoneRadix71
