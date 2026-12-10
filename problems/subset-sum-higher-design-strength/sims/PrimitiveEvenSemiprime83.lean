import Std

namespace PrimitiveEvenSemiprime83

-- All large-quotient noncentral profiles fail this binomial margin.
theorem high_margin (d e : Int) (he : 71 <= e) (hd : d <= e) :
    60*(e+1)*d < (e-5)*(2*e-3)*(2*e-4) := by
  have h1 := Int.mul_le_mul_of_nonneg_left hd (show 0 <= 60*(e+1) by omega)
  have h2 := Int.mul_le_mul (show 60 <= e-5 by omega) (show e+1 <= 2*e-4 by omega)
    (show 0 <= e+1 by omega) (show 0 <= e-5 by omega)
  have h3 := Int.mul_lt_mul_of_pos_left (show e < 2*e-3 by omega)
    (show 0 < 60*(e+1) by omega)
  have h4 := Int.mul_le_mul_of_nonneg_right h2 (show 0 <= 2*e-3 by omega)
  calc
    60*(e+1)*d <= 60*(e+1)*e := h1
    _ < 60*(e+1)*(2*e-3) := h3
    _ <= (e-5)*(2*e-4)*(2*e-3) := h4
    _ = (e-5)*(2*e-3)*(2*e-4) := by ac_rfl

theorem signed_margin (e : Int) (he : 71 <= e) :
    10*(6*e+1) < (e-2)*(e-5) := by
  have h := Int.mul_le_mul_of_nonneg_left (show 66 <= e-5 by omega) (show 0 <= e-2 by omega)
  omega

theorem signed_endpoint (e : Int) (he : 71 <= e) :
    3*(e+1)*(e-2) <= 5*(e-3)*(e-4) := by
  have h := Int.mul_le_mul (show 4*(e+1) <= 5*(e-3) by omega)
    (show 3*(e-2) <= 4*(e-4) by omega)
    (show 0 <= 3*(e-2) by omega) (show 0 <= 5*(e-3) by omega)
  have hl : (4*(e+1))*(3*(e-2)) = 4*(3*(e+1)*(e-2)) := by ac_rfl
  have hr : (5*(e-3))*(4*(e-4)) = 4*(5*(e-3)*(e-4)) := by ac_rfl
  rw [hl,hr] at h
  omega

theorem sparse_margin (d k : Int) (hd : 11 <= d) (hk : d+1 <= k) (hk' : k <= 4*d) :
    4*d+(k+1) < d*(k-2) := by
  have h := Int.mul_le_mul_of_nonneg_left (show 11 <= k-1 by omega) (show 0 <= d-1 by omega)
  -- Equivalent to (d-1)*(k-1) > 5*d+2.
  have h' : (d-1)*(k-1) = d*k-d-k+1 := by
    rw [Int.sub_mul, Int.mul_sub]; omega
  rw [h'] at h
  rw [Int.mul_sub]
  omega

theorem comparable_margin (k A R L : Int) (hk : 216 <= k) (ha : A <= 16)
    (hr : R <= 5) (hl : L <= 1) :
    8*(2*k-4*A) > 5*R+704*L+480 := by omega

end PrimitiveEvenSemiprime83

#print axioms PrimitiveEvenSemiprime83.high_margin
#print axioms PrimitiveEvenSemiprime83.signed_margin
#print axioms PrimitiveEvenSemiprime83.signed_endpoint
#print axioms PrimitiveEvenSemiprime83.sparse_margin
#print axioms PrimitiveEvenSemiprime83.comparable_margin
