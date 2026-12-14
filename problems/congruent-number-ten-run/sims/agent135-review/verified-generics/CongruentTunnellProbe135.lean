import CongruentTunnellDefinitions135

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace TunnellProbe135
open CongruentTunnell135

theorem prefix0 : (solutionPrefix 2195801 32 0).length=0 := rfl

theorem row0 : (rowSolutions 2195801 32 0).length=4 := by decide +kernel
theorem prefix1 : (solutionPrefix 2195801 32 1).length=4 :=
  prefix_length_next 2195801 32 0 0 4 prefix0 row0

#print axioms prefix1

theorem row1 : (rowSolutions 2195801 32 1).length=16 := by decide +kernel
theorem prefix2 : (solutionPrefix 2195801 32 2).length=20 :=
  prefix_length_next 2195801 32 1 4 16 prefix1 row1

#print axioms prefix2

theorem row2 : (rowSolutions 2195801 32 2).length=32 := by decide +kernel
theorem prefix3 : (solutionPrefix 2195801 32 3).length=52 :=
  prefix_length_next 2195801 32 2 20 32 prefix2 row2

theorem row3 : (rowSolutions 2195801 32 3).length=0 := by decide +kernel
theorem prefix4 : (solutionPrefix 2195801 32 4).length=52 :=
  prefix_length_next 2195801 32 3 52 0 prefix3 row3

theorem row4 : (rowSolutions 2195801 32 4).length=32 := by decide +kernel
theorem prefix5 : (solutionPrefix 2195801 32 5).length=84 :=
  prefix_length_next 2195801 32 4 52 32 prefix4 row4

theorem row5 : (rowSolutions 2195801 32 5).length=24 := by decide +kernel
theorem prefix6 : (solutionPrefix 2195801 32 6).length=108 :=
  prefix_length_next 2195801 32 5 84 24 prefix5 row5

theorem row6 : (rowSolutions 2195801 32 6).length=16 := by decide +kernel
theorem prefix7 : (solutionPrefix 2195801 32 7).length=124 :=
  prefix_length_next 2195801 32 6 108 16 prefix6 row6

theorem row7 : (rowSolutions 2195801 32 7).length=0 := by decide +kernel
theorem prefix8 : (solutionPrefix 2195801 32 8).length=124 :=
  prefix_length_next 2195801 32 7 124 0 prefix7 row7

#print axioms prefix8

end TunnellProbe135
