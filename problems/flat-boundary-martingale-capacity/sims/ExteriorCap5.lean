import Lean
import Std

namespace ExteriorCap5

theorem projection_gap_identity (a b s : Rat) :
    2*a*b*(1+2*s) - (a+b)*(a*(1+s)^2-b*s^2)
      = a*(b-a)*(1+2*s)+(b-a)*(b+a)*s^2 := by grind

theorem projection_gap_nonnegative (a b s : Rat)
    (ha : 0 < a) (hab : a <= b) (hs : 0 <= s) :
    0 <= 2*a*b*(1+2*s) - (a+b)*(a*(1+s)^2-b*s^2) := by
  rw [projection_gap_identity]
  have h1 := Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= a by grind) (show 0 <= b-a by grind)) (show 0 <= 1+2*s by grind)
  have h2 := Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= b-a by grind) (show 0 <= b+a by grind)) (Rat.mul_nonneg hs hs)
  grind

theorem projection_gap_strict (a b s : Rat)
    (ha : 0 < a) (hab : a < b) (hs : 0 <= s) :
    0 < 2*a*b*(1+2*s) - (a+b)*(a*(1+s)^2-b*s^2) := by
  rw [projection_gap_identity]
  have h1 := Rat.mul_pos (Rat.mul_pos ha (show 0 < b-a by grind)) (show 0 < 1+2*s by grind)
  have h2 := Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= b-a by grind) (show 0 <= b+a by grind)) (Rat.mul_nonneg hs hs)
  grind

theorem active_crossing_before_root (x y s : Rat)
    (hx : 0 <= x) (hx' : x < 1) (hy : 0 <= y)
    (h : (x+y)*s <= 1-x) :
    (1+y)*s <= (1-x)*(1+s) := by grind

theorem linear_width_bound (L P H : Rat)
    (hL : 0 < L) (hP : 0 <= P) (hH : 0 <= H) (h : P*H <= L) :
    P*(L*H-P*H^2/2) <= L^2/2 := by
  have h1 := Rat.mul_nonneg (show 0 <= L-P*H by grind) (show 0 <= L-P*H by grind)
  grind

#print axioms projection_gap_identity
#print axioms projection_gap_nonnegative
#print axioms projection_gap_strict
#print axioms active_crossing_before_root
#print axioms linear_width_bound
end ExteriorCap5
