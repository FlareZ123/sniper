import Std

namespace ConvexAverage16

-- Exact rational constants only; geometry and integration are proved in prose.
theorem endpoint_width : (1 / 2 : Rat) - 7 * 4 / 64 = 1 / 16 := by decide +kernel
theorem inner_box_width : (2 / 5 : Rat) < 1 / 2 - 7 * (3 / 4) / 64 := by decide +kernel
theorem inner_box_ball : (3 / 4 : Rat)^2 + (2 / 5)^2 < 1 := by decide +kernel
theorem c1_area : (2 * 4 : Rat) * (2 * (1 / 16)) = 1 := by decide +kernel
theorem c2_area : (2 * 4 : Rat) * (1 / 2 + 1 / 16) = 9 / 2 := by decide +kernel
theorem intersection_lower : (2 * (3 / 4) : Rat) * (2 * (2 / 5)) = 6 / 5 := by decide +kernel
theorem intersection_upper : (2 : Rat) * (2 * (1 / 16)) = 1 / 4 := by decide +kernel
theorem ball_ratio_gap : (6 / 5 : Rat) / (9 / 2) - (1 / 4) / 1 = 1 / 60 := by decide +kernel
theorem gaussian_profile_gap : (1 / 4 : Rat) * (1 / 2) * (1 / 2) * (7 / 8 - 8 / 17) = 55 / 2176 := by decide +kernel
theorem gaussian_transverse_loss : (3 / 100 : Rat)^2 / 2 = 9 / 20000 := by decide +kernel
theorem gaussian_strict_gap : (9 / 20000 : Rat) < 55 / 2176 := by decide +kernel

#print axioms endpoint_width
#print axioms inner_box_width
#print axioms inner_box_ball
#print axioms c1_area
#print axioms c2_area
#print axioms intersection_lower
#print axioms intersection_upper
#print axioms ball_ratio_gap
#print axioms gaussian_profile_gap
#print axioms gaussian_transverse_loss
#print axioms gaussian_strict_gap

end ConvexAverage16
