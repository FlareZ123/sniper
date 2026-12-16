import Lean
open Rat

/-! Rational constants for the explicit C5 compact reduction. -/
theorem c5_B_min : (5:Rat) < (7/3)^2 := by grind
theorem c5_B_max : (5:Rat) < (25/11)^2 := by grind
theorem c5_kantorovich : (441:Rat)/80 < (5/2)^2 := by grind
theorem c5_near_monotone : (25:Rat)^2 * (43/64) < 24^2 := by grind
theorem c5_near2_monotone : (29:Rat)^2 * (11/16) < 28^2 := by grind
theorem c5_middle_monotone : (33:Rat)^2 * (3/4) < 32^2 := by grind
theorem c5_near : (1+(9/4)*24:Rat)*2*((43/64)^12+(1/4)^12) < 1 := by grind
theorem c5_near2 : (1+(9/4)*28:Rat)*2*((11/16)^14+(1/4)^14) < 1 := by grind
theorem c5_middle : (1+(9/4)*32/(1+31/24):Rat)*2*((3/4)^16+(3/8)^16) < 1 := by grind
theorem c5_far : (1+(9/4)*6:Rat)*4/2^6 < 1 := by grind
#print axioms c5_B_min
#print axioms c5_B_max
#print axioms c5_kantorovich
#print axioms c5_near_monotone
#print axioms c5_near2_monotone
#print axioms c5_middle_monotone
#print axioms c5_near
#print axioms c5_near2
#print axioms c5_middle
#print axioms c5_far
