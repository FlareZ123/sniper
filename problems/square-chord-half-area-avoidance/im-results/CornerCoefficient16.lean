import Std

theorem lambda_cube : (3 : Rat) / (320 * (61/432)) = 81/1220 := by grind

theorem sym_cube_middle (h d : Rat) :
  ((h+d)^3+(h-d)^3)/36 = h^3/18 + h*d^2/6 := by grind

theorem sym_cube_outer (h d : Rat) :
  ((h+d)^3-(d-h)^3)/36 = h^3/18 + h*d^2/6 := by grind

#print axioms lambda_cube
#print axioms sym_cube_middle
#print axioms sym_cube_outer
