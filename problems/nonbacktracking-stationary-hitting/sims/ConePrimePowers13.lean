import Std.Tactic
set_option maxHeartbeats 0

def n4 (u : Rat) : Rat := 1147041*u^5-2216970*u^4-143334*u^3+817548*u^2-259352*u+23408
def n5 (u : Rat) : Rat := 1147041*u^5-8334522*u^4+2251080*u^3+1367760*u^2-585264*u+56672

theorem n4_shift (a : Rat) : n4 (a+4) = (((((1147041*a+20723850)*a+147911706)*a+520374660)*a+900069160)*a+609919056) := by
  simp only [n4]
  grind

theorem n5_shift (a : Rat) : n5 (a+7) = (((((1147041*a+31811913)*a+330934554)*a+1532641602)*a+2684735157)*a+102231269) := by
  simp only [n5]
  grind

theorem n4_pos (a : Rat) (ha : 0 ≤ a) : 0 < n4 (a+4) := by
  rw [n4_shift]
  have h1 : 0 ≤ 1147041*a+20723850 := by
    exact Rat.add_nonneg (Rat.mul_nonneg (by decide) ha) (by decide)
  have h2 : 0 ≤ (1147041*a+20723850)*a+147911706 := Rat.add_nonneg (Rat.mul_nonneg h1 ha) (by decide)
  have h3 : 0 ≤ ((1147041*a+20723850)*a+147911706)*a+520374660 := Rat.add_nonneg (Rat.mul_nonneg h2 ha) (by decide)
  have h4 : 0 ≤ (((1147041*a+20723850)*a+147911706)*a+520374660)*a+900069160 := Rat.add_nonneg (Rat.mul_nonneg h3 ha) (by decide)
  have h5 := Rat.mul_nonneg h4 ha
  grind

theorem n5_pos (a : Rat) (ha : 0 ≤ a) : 0 < n5 (a+7) := by
  rw [n5_shift]
  have h1 : 0 ≤ 1147041*a+31811913 := Rat.add_nonneg (Rat.mul_nonneg (by decide) ha) (by decide)
  have h2 : 0 ≤ (1147041*a+31811913)*a+330934554 := Rat.add_nonneg (Rat.mul_nonneg h1 ha) (by decide)
  have h3 : 0 ≤ ((1147041*a+31811913)*a+330934554)*a+1532641602 := Rat.add_nonneg (Rat.mul_nonneg h2 ha) (by decide)
  have h4 : 0 ≤ (((1147041*a+31811913)*a+330934554)*a+1532641602)*a+2684735157 := Rat.add_nonneg (Rat.mul_nonneg h3 ha) (by decide)
  have h5 := Rat.mul_nonneg h4 ha
  grind

#print axioms n4_shift
#print axioms n5_shift
#print axioms n4_pos
#print axioms n5_pos
