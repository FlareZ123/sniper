import Std

theorem shifted_constant (x a : Rat) :
    a + (1 - x) - a * (1 - x) = 1 + x * (a - 1) := by
  grind

theorem corner_area : (1 + 3 + (3 : Rat)/4 + 1/3) / 36 = (61 : Rat)/432 := by grind

#print axioms shifted_constant
#print axioms corner_area
