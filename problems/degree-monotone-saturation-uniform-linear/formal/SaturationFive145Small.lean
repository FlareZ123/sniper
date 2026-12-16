import SaturationFive145
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open SaturationFive145

theorem G4_check : @SatFive 4 G4 := (satCheck_correct 4 _).mp (by decide)
#print axioms G4_check
theorem G6_check : @SatFive 6 G6 := (satCheck_correct 6 _).mp (by decide)
#print axioms G6_check
theorem G7_check : @SatFive 7 G7 := (satCheck_correct 7 _).mp (by decide)
#print axioms G7_check
theorem G8_check : @SatFive 8 G8 := (satCheck_correct 8 _).mp (by decide)
#print axioms G8_check
theorem G9_check : @SatFive 9 G9 := (satCheck_correct 9 _).mp (by decide)
#print axioms G9_check
theorem G11_check : @SatFive 11 G11 := (satCheck_correct 11 _).mp (by decide)
#print axioms G11_check
theorem G9star_check : @SatFive 9 G9star := (satCheck_correct 9 _).mp (by decide)
#print axioms G9star_check
