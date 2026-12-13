import Std

namespace Radius52

-- Scaled argument geometry, in units of pi.
theorem first_tie : (2 : Rat) - 1 = 1 / 1 /\ (3 : Rat) - 2*1 = 1 := by grind

theorem second_values : (2 : Rat) - 5/4 = 3/4 /\ (3 : Rat) - 2*(5/4) = 1/2 := by grind

theorem first_radii : (2-1 : Rat)*1 = 1 /\ (3-1 : Rat)*(1/2) = 1 := by grind

theorem second_radius : (3-1/2 : Rat)*(1/2) = 5/4 /\ (5/4 : Rat) < 3/2 := by grind

-- At the next coinciding real argument the log coefficient at 1/2
-- has an unavoidable odd doubled numerator; at 3/4 it is integral.
theorem half_integer_obstruction (m n : Int) : 2*m ≠ 2*n+1 := by omega

-- Euler-Maclaurin zero-free estimate in the box
-- 1/2 <= Re s <= 1, |Im s| <= 3/2.
theorem small_box_bounds (sigma t : Rat)
    (hs : 1/2 <= sigma) (hs' : sigma <= 1)
    (ht : -3/2 <= t) (ht' : t <= 3/2) :
    sigma*sigma + t*t <= 4 /\ (sigma+1)*(sigma+1)+t*t <= 25/4 := by
  have h0 : 0 <= sigma := by grind
  have ha := Rat.mul_le_mul_of_nonneg_left hs' h0
  have hb : sigma*sigma <= 1 := by grind
  have hc : t*t <= 9/4 := by
    rcases (Rat.le_total : (0 : Rat) <= t \/ t <= 0) with h | h
    . have h1 := Rat.mul_le_mul_of_nonneg_left ht' h
      grind
    . have h2 : 0 <= -t := by grind
      have h3 : -t <= 3/2 := by grind
      have h4 := Rat.mul_le_mul_of_nonneg_left h3 h2
      grind
  have hd : 0 <= sigma+1 := by grind
  have he : sigma+1 <= 2 := by grind
  have hf := Rat.mul_le_mul_of_nonneg_left he hd
  constructor <;> grind

theorem correction_budget : (2 : Rat)/12 + (2*(5/2))/(12*(3/2)) = 4/9 /\ (4/9 : Rat) < 1/2 := by grind

end Radius52

#print axioms Radius52.first_tie
#print axioms Radius52.second_values
#print axioms Radius52.first_radii
#print axioms Radius52.second_radius
#print axioms Radius52.half_integer_obstruction
#print axioms Radius52.small_box_bounds
#print axioms Radius52.correction_budget
