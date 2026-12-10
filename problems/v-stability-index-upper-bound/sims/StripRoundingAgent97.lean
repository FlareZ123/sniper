import Std
namespace Agent97StripRounding

-- The internal-strip losses are charged exactly to the unused room
-- of the first/last states; only one crossing can round down.
-- wx,wy are the simultaneous saving coefficients over denominator D.
theorem strip_charge (D wx wy k s t S T I J X Y dl dr : Int)
    (hD : 0 < D) (hwx : 0 <= wx) (hwy : 0 <= wy)
    (hxD : wx <= D) (hyD : wy <= D)
    (hS : S <= I+X-1) (hT : T <= J+Y-1)
    (hl : dl <= I-1-s) (hr : dr <= J-1-t)
    (h : D*k < D*(S+T+1)-wx*(S-s)-wy*(T-t)+wx*dl+wy*dr) :
    D*k < D*(I+J+X+Y-1)-wx*X-wy*Y := by
  have h1 := Int.mul_le_mul_of_nonneg_left hl hwx
  have h2 := Int.mul_le_mul_of_nonneg_left hr hwy
  have h3 := Int.mul_le_mul_of_nonneg_left hS (show 0 <= D-wx by omega)
  have h4 := Int.mul_le_mul_of_nonneg_left hT (show 0 <= D-wy by omega)
  grind

-- The strict less-than-one loss at the crossing is absorbed by the
-- integer target for the continuous expression, without any remainder.
theorem integer_target (D wx wy k I J X Y B : Int)
    (hD : 0 < D)
    (h : D*k < D*(I+J+X+Y-1)-wx*X-wy*Y)
    (hB : D*(I+J+X+Y)-wx*X-wy*Y <= D*B) : k <= B-2 := by
  have hh : D*k < D*(B-1) := by grind
  have hh1 : k < B-1 := Int.lt_of_mul_lt_mul_left hh (by omega)
  omega

-- The two reciprocal cases have an integer target no greater than 4r/3.
theorem small_total_target (r I J : Int) (h : 3*(I+J) <= r) :
    3*(r+I+J) <= 4*r := by omega

theorem two_small_sides_target (r I J : Int)
    (hI : 3*I < r) (hJ : 3*J < r) :
    3*(r+max I J) <= 4*r := by omega

-- Relate the integral envelope target to the actual reduction number.
theorem final_floor (R B k : Int)
    (hB : 3*B <= 4*(R+2)) (hk : k <= B-2) :
    3*k <= 4*R+2 := by omega

#print axioms strip_charge
#print axioms integer_target
#print axioms small_total_target
#print axioms two_small_sides_target
#print axioms final_floor
end Agent97StripRounding
