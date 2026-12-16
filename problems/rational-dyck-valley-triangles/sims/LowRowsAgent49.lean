import Std

namespace RationalDyckAgent49

-- Ascending coefficient convention. Multiplying all coefficients by a
-- positive constant multiplies the cubic discriminant by its fourth power.
def disc3 (a b c d : Int) : Int :=
  b^2*c^2 - 4*a*c^3 - 4*b^3*d - 27*a^2*d^2 + 18*a*b*c*d

theorem sqNonneg (x : Int) : 0 <= x*x := by
  by_cases hx : 0 <= x
  · exact Int.mul_nonneg hx hx
  · have h := Int.mul_nonneg (by omega : 0 <= -x) (by omega : 0 <= -x)
    grind

theorem lower_four_discriminant (x y b c : Int)
    (hx : 0 <= x) (hy : 0 <= y) (hs : 0 < x+y)
    (hb : 3*(x+y) <= b) (hc : 2*c <= x*x+y*y+3*x*y) :
    0 < b*b - 12*c := by
  have h1 := Int.mul_nonneg (by omega : 0 <= b-3*(x+y))
    (by omega : 0 <= b+3*(x+y))
  have h2 := sqNonneg (x-y)
  have h3 := Int.mul_pos hs hs
  grind

theorem top_four_identity (t : Int) :
    disc3 24 (24*(3*(t+1)-1)) (12*t*(4*(t+1)-1))
      (t*(8*(t+1)^2-13*(t+1)+3)) =
      1728*t*(t+2)*(192*t^4+912*t^3+1527*t^2+1054*t+256) := by
  unfold disc3
  grind

theorem top_four_positive (t : Int) (ht : 0 < t) :
    0 < disc3 24 (24*(3*(t+1)-1)) (12*t*(4*(t+1)-1))
      (t*(8*(t+1)^2-13*(t+1)+3)) := by
  rw [top_four_identity]
  have h1 := Int.mul_nonneg (by decide : 0 <= (192 : Int)) (Int.pow_nonneg (m := 4) (by omega : 0 <= t))
  have h2 := Int.mul_nonneg (by decide : 0 <= (912 : Int)) (Int.pow_nonneg (m := 3) (by omega : 0 <= t))
  have h3 := Int.mul_nonneg (by decide : 0 <= (1527 : Int)) (Int.pow_nonneg (m := 2) (by omega : 0 <= t))
  have h4 := Int.mul_nonneg (by decide : 0 <= (1054 : Int)) (by omega : 0 <= t)
  exact Int.mul_pos (Int.mul_pos (Int.mul_pos (by decide) ht) (by omega)) (by omega)

#print axioms lower_four_discriminant
#print axioms top_four_identity
#print axioms top_four_positive

end RationalDyckAgent49
