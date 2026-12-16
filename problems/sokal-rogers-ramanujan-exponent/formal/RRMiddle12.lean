import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace RRMiddle12
theorem tail_ratio : (1152 : Int) * 1 < (1 : Int) * 390625 := by decide
theorem fixed_boundary : (3236714836265684428276 : Int) * 25 < (126 : Int) * 928575992584228515625 := by decide
theorem ray_lower_corr : (1433507201405352 : Int) * 1 < (1 : Int) * 11885772705078125 := by decide
theorem ray_upper_corr : (77678040414611637864 : Int) * 100 < (43 : Int) * 185715198516845703125 := by decide
theorem ray_convex : (1 : Int) * 5 < (12 : Int) * 1 := by decide
theorem ray_real_left : (-289035534147438308476397691 : Int) * 1 < (0 : Int) * 1451782137155532836914062500 := by decide
theorem ray_real_right : (-968962123507725798602856389 : Int) * 1 < (0 : Int) * 5807128548622131347656250000 := by decide
theorem arg_lower : (1 : Int) * 65 < (8 : Int) * 10 := by decide
theorem arg_upper : (7 : Int) * 4 < (3 : Int) * 10 := by decide
theorem sin_angle_high : (21 : Int) * 5 < (14 : Int) * 10 := by decide
theorem cut_modulus : (3 : Int) * 85 < (32 : Int) * 8 := by decide
theorem cut_mass : (3 : Int) * 225280 < (9 : Int) * 100000 := by decide
theorem outer_lower : (133663943864787408933559006 : Int) * 5 < (2 : Int) * 363630987703800201416015625 := by decide
theorem outer_bound : (1000 : Int) * 1 < (3 : Int) * 343 := by decide
theorem tail_ratio_growth : (1 : Int) * 33 < (40 : Int) * 1 := by decide
theorem tail_60 : (3 : Int) * 4302443124565861025839058557008968809751763819279746290400232587998250436864537208338900267 < (13292279957849158729038070602803445760000000000000000000000000000000000000000000000000000000 : Int) * 1 := by decide
#print axioms tail_ratio
#print axioms fixed_boundary
#print axioms ray_lower_corr
#print axioms ray_upper_corr
#print axioms ray_convex
#print axioms ray_real_left
#print axioms ray_real_right
#print axioms arg_lower
#print axioms arg_upper
#print axioms sin_angle_high
#print axioms cut_modulus
#print axioms cut_mass
#print axioms outer_lower
#print axioms outer_bound
#print axioms tail_ratio_growth
#print axioms tail_60
end RRMiddle12
