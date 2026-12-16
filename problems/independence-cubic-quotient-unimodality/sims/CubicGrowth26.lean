import Std

/-- The cubic elimination used at a level set F(t) = L. -/
theorem cubicEliminate (t a d : Rat) :
    t * (1 - 2*a*t + 3*d*t*t) =
      3 * (1+t-a*t*t+d*t*t*t) - 3 - 2*t + a*t*t := by
  grind

/-- Completion of the square in the level-set bound. -/
theorem squareLevel (t c : Rat) :
    t*t - c*(2*t-c) = (t-c)*(t-c) := by
  grind

/-- A rational shadow of the sharp transcendental bound. -/
theorem levelBound (a c t : Rat) (hc : 0 < c) (ht : 0 < t)
    (h : a*t*t <= 2*t-c) : a*c <= 1 := by
  have hh : 0 <= (t-c)*(t-c) := by
    rcases Rat.le_total (a := 0) (b := t-c) with hp | hn
    · exact Rat.mul_nonneg hp hp
    · have hneg : 0 ≤ -(t-c) := by grind
      have hn2 := Rat.mul_nonneg hneg hneg
      grind
  have h2 : c*(a*t*t) <= c*(2*t-c) := by exact Rat.mul_le_mul_of_nonneg_left h (Rat.le_of_lt hc)
  have h3 : c*(2*t-c) <= t*t := by grind
  have h4 : (a*c)*(t*t) <= 1*(t*t) := by grind
  exact Rat.le_of_mul_le_mul_right h4 (Rat.mul_pos ht ht)

#print axioms cubicEliminate
#print axioms squareLevel
#print axioms levelBound
