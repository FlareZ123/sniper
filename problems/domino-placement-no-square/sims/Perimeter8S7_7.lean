import Perimeter8Full
open Perimeter8
namespace Perimeter8.S7_7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option Elab.async false
theorem p0_0 : checkAt 7 7 (0,0) = false := by decide +kernel
theorem p0_1 : checkAt 7 7 (0,1) = false := by decide +kernel
theorem p0_2 : checkAt 7 7 (0,2) = false := by decide +kernel
theorem p0_3 : checkAt 7 7 (0,3) = false := by decide +kernel
theorem p0_4 : checkAt 7 7 (0,4) = false := by decide +kernel
theorem p0_5 : checkAt 7 7 (0,5) = false := by decide +kernel
theorem p0_6 : checkAt 7 7 (0,6) = false := by decide +kernel
theorem p1_0 : checkAt 7 7 (1,0) = false := by decide +kernel
theorem p1_1 : checkAt 7 7 (1,1) = false := by decide +kernel
theorem p1_2 : checkAt 7 7 (1,2) = false := by decide +kernel
theorem p1_3 : checkAt 7 7 (1,3) = false := by decide +kernel
theorem p1_4 : checkAt 7 7 (1,4) = false := by decide +kernel
theorem p1_5 : checkAt 7 7 (1,5) = false := by decide +kernel
theorem p1_6 : checkAt 7 7 (1,6) = false := by decide +kernel
theorem p2_0 : checkAt 7 7 (2,0) = false := by decide +kernel
theorem p2_1 : checkAt 7 7 (2,1) = false := by decide +kernel
theorem p2_2 : checkAt 7 7 (2,2) = false := by decide +kernel
theorem p2_3 : checkAt 7 7 (2,3) = false := by decide +kernel
theorem p2_4 : checkAt 7 7 (2,4) = false := by decide +kernel
theorem p2_5 : checkAt 7 7 (2,5) = false := by decide +kernel
theorem p2_6 : checkAt 7 7 (2,6) = false := by decide +kernel
theorem p3_0 : checkAt 7 7 (3,0) = false := by decide +kernel
theorem p3_1 : checkAt 7 7 (3,1) = false := by decide +kernel
theorem p3_2 : checkAt 7 7 (3,2) = false := by decide +kernel
theorem p3_3 : checkAt 7 7 (3,3) = false := by decide +kernel
theorem p3_4 : checkAt 7 7 (3,4) = false := by decide +kernel
theorem p3_5 : checkAt 7 7 (3,5) = false := by decide +kernel
theorem p3_6 : checkAt 7 7 (3,6) = false := by decide +kernel
theorem p4_0 : checkAt 7 7 (4,0) = false := by decide +kernel
theorem p4_1 : checkAt 7 7 (4,1) = false := by decide +kernel
theorem p4_2 : checkAt 7 7 (4,2) = false := by decide +kernel
theorem p4_3 : checkAt 7 7 (4,3) = false := by decide +kernel
theorem p4_4 : checkAt 7 7 (4,4) = false := by decide +kernel
theorem p4_5 : checkAt 7 7 (4,5) = false := by decide +kernel
theorem p4_6 : checkAt 7 7 (4,6) = false := by decide +kernel
theorem p5_0 : checkAt 7 7 (5,0) = false := by decide +kernel
theorem p5_1 : checkAt 7 7 (5,1) = false := by decide +kernel
theorem p5_2 : checkAt 7 7 (5,2) = false := by decide +kernel
theorem p5_3 : checkAt 7 7 (5,3) = false := by decide +kernel
theorem p5_4 : checkAt 7 7 (5,4) = false := by decide +kernel
theorem p5_5 : checkAt 7 7 (5,5) = false := by decide +kernel
theorem p5_6 : checkAt 7 7 (5,6) = false := by decide +kernel
theorem p6_0 : checkAt 7 7 (6,0) = false := by decide +kernel
theorem p6_1 : checkAt 7 7 (6,1) = false := by decide +kernel
theorem p6_2 : checkAt 7 7 (6,2) = false := by decide +kernel
theorem p6_3 : checkAt 7 7 (6,3) = false := by decide +kernel
theorem p6_4 : checkAt 7 7 (6,4) = false := by decide +kernel
theorem p6_5 : checkAt 7 7 (6,5) = false := by decide +kernel
theorem p6_6 : checkAt 7 7 (6,6) = false := by decide +kernel
theorem board : searchFast 7 7 = false := by
  rw [search_at_eq]
  have hc : cells 7 7 = [(0,0),(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(1,0),(1,1),(1,2),(1,3),(1,4),(1,5),(1,6),(2,0),(2,1),(2,2),(2,3),(2,4),(2,5),(2,6),(3,0),(3,1),(3,2),(3,3),(3,4),(3,5),(3,6),(4,0),(4,1),(4,2),(4,3),(4,4),(4,5),(4,6),(5,0),(5,1),(5,2),(5,3),(5,4),(5,5),(5,6),(6,0),(6,1),(6,2),(6,3),(6,4),(6,5),(6,6)] := by decide
  rw [hc]
  simp only [List.any_cons,List.any_nil,p0_0,p0_1,p0_2,p0_3,p0_4,p0_5,p0_6,p1_0,p1_1,p1_2,p1_3,p1_4,p1_5,p1_6,p2_0,p2_1,p2_2,p2_3,p2_4,p2_5,p2_6,p3_0,p3_1,p3_2,p3_3,p3_4,p3_5,p3_6,p4_0,p4_1,p4_2,p4_3,p4_4,p4_5,p4_6,p5_0,p5_1,p5_2,p5_3,p5_4,p5_5,p5_6,p6_0,p6_1,p6_2,p6_3,p6_4,p6_5,p6_6,Bool.false_or]
theorem no_perimeter {x y : Cell} (hx : InRect 7 7 x) (hy : InRect 7 7 y) (ha : Adj x y) : ¬ CanFinish 7 7 (initial (x,y)) :=
  no_finish_fast (by decide) (makeTable_correct (by decide)) board hx hy ha
#print axioms no_perimeter
end Perimeter8.S7_7
