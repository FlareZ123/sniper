import Perimeter8Full
open Perimeter8
namespace Perimeter8.S5_13
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option Elab.async false
theorem p0_0 : checkAt 5 13 (0,0) = false := by decide +kernel
theorem p0_1 : checkAt 5 13 (0,1) = false := by decide +kernel
theorem p0_2 : checkAt 5 13 (0,2) = false := by decide +kernel
theorem p0_3 : checkAt 5 13 (0,3) = false := by decide +kernel
theorem p0_4 : checkAt 5 13 (0,4) = false := by decide +kernel
theorem p0_5 : checkAt 5 13 (0,5) = false := by decide +kernel
theorem p0_6 : checkAt 5 13 (0,6) = false := by decide +kernel
theorem p0_7 : checkAt 5 13 (0,7) = false := by decide +kernel
theorem p0_8 : checkAt 5 13 (0,8) = false := by decide +kernel
theorem p0_9 : checkAt 5 13 (0,9) = false := by decide +kernel
theorem p0_10 : checkAt 5 13 (0,10) = false := by decide +kernel
theorem p0_11 : checkAt 5 13 (0,11) = false := by decide +kernel
theorem p0_12 : checkAt 5 13 (0,12) = false := by decide +kernel
theorem p1_0 : checkAt 5 13 (1,0) = false := by decide +kernel
theorem p1_1 : checkAt 5 13 (1,1) = false := by decide +kernel
theorem p1_2 : checkAt 5 13 (1,2) = false := by decide +kernel
theorem p1_3 : checkAt 5 13 (1,3) = false := by decide +kernel
theorem p1_4 : checkAt 5 13 (1,4) = false := by decide +kernel
theorem p1_5 : checkAt 5 13 (1,5) = false := by decide +kernel
theorem p1_6 : checkAt 5 13 (1,6) = false := by decide +kernel
theorem p1_7 : checkAt 5 13 (1,7) = false := by decide +kernel
theorem p1_8 : checkAt 5 13 (1,8) = false := by decide +kernel
theorem p1_9 : checkAt 5 13 (1,9) = false := by decide +kernel
theorem p1_10 : checkAt 5 13 (1,10) = false := by decide +kernel
theorem p1_11 : checkAt 5 13 (1,11) = false := by decide +kernel
theorem p1_12 : checkAt 5 13 (1,12) = false := by decide +kernel
theorem p2_0 : checkAt 5 13 (2,0) = false := by decide +kernel
theorem p2_1 : checkAt 5 13 (2,1) = false := by decide +kernel
theorem p2_2 : checkAt 5 13 (2,2) = false := by decide +kernel
theorem p2_3 : checkAt 5 13 (2,3) = false := by decide +kernel
theorem p2_4 : checkAt 5 13 (2,4) = false := by decide +kernel
theorem p2_5 : checkAt 5 13 (2,5) = false := by decide +kernel
theorem p2_6 : checkAt 5 13 (2,6) = false := by decide +kernel
theorem p2_7 : checkAt 5 13 (2,7) = false := by decide +kernel
theorem p2_8 : checkAt 5 13 (2,8) = false := by decide +kernel
theorem p2_9 : checkAt 5 13 (2,9) = false := by decide +kernel
theorem p2_10 : checkAt 5 13 (2,10) = false := by decide +kernel
theorem p2_11 : checkAt 5 13 (2,11) = false := by decide +kernel
theorem p2_12 : checkAt 5 13 (2,12) = false := by decide +kernel
theorem p3_0 : checkAt 5 13 (3,0) = false := by decide +kernel
theorem p3_1 : checkAt 5 13 (3,1) = false := by decide +kernel
theorem p3_2 : checkAt 5 13 (3,2) = false := by decide +kernel
theorem p3_3 : checkAt 5 13 (3,3) = false := by decide +kernel
theorem p3_4 : checkAt 5 13 (3,4) = false := by decide +kernel
theorem p3_5 : checkAt 5 13 (3,5) = false := by decide +kernel
theorem p3_6 : checkAt 5 13 (3,6) = false := by decide +kernel
theorem p3_7 : checkAt 5 13 (3,7) = false := by decide +kernel
theorem p3_8 : checkAt 5 13 (3,8) = false := by decide +kernel
theorem p3_9 : checkAt 5 13 (3,9) = false := by decide +kernel
theorem p3_10 : checkAt 5 13 (3,10) = false := by decide +kernel
theorem p3_11 : checkAt 5 13 (3,11) = false := by decide +kernel
theorem p3_12 : checkAt 5 13 (3,12) = false := by decide +kernel
theorem p4_0 : checkAt 5 13 (4,0) = false := by decide +kernel
theorem p4_1 : checkAt 5 13 (4,1) = false := by decide +kernel
theorem p4_2 : checkAt 5 13 (4,2) = false := by decide +kernel
theorem p4_3 : checkAt 5 13 (4,3) = false := by decide +kernel
theorem p4_4 : checkAt 5 13 (4,4) = false := by decide +kernel
theorem p4_5 : checkAt 5 13 (4,5) = false := by decide +kernel
theorem p4_6 : checkAt 5 13 (4,6) = false := by decide +kernel
theorem p4_7 : checkAt 5 13 (4,7) = false := by decide +kernel
theorem p4_8 : checkAt 5 13 (4,8) = false := by decide +kernel
theorem p4_9 : checkAt 5 13 (4,9) = false := by decide +kernel
theorem p4_10 : checkAt 5 13 (4,10) = false := by decide +kernel
theorem p4_11 : checkAt 5 13 (4,11) = false := by decide +kernel
theorem p4_12 : checkAt 5 13 (4,12) = false := by decide +kernel
theorem board : searchFast 5 13 = false := by
  rw [search_at_eq]
  have hc : cells 5 13 = [(0,0),(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(0,7),(0,8),(0,9),(0,10),(0,11),(0,12),(1,0),(1,1),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(1,8),(1,9),(1,10),(1,11),(1,12),(2,0),(2,1),(2,2),(2,3),(2,4),(2,5),(2,6),(2,7),(2,8),(2,9),(2,10),(2,11),(2,12),(3,0),(3,1),(3,2),(3,3),(3,4),(3,5),(3,6),(3,7),(3,8),(3,9),(3,10),(3,11),(3,12),(4,0),(4,1),(4,2),(4,3),(4,4),(4,5),(4,6),(4,7),(4,8),(4,9),(4,10),(4,11),(4,12)] := by decide
  rw [hc]
  simp only [List.any_cons,List.any_nil,p0_0,p0_1,p0_2,p0_3,p0_4,p0_5,p0_6,p0_7,p0_8,p0_9,p0_10,p0_11,p0_12,p1_0,p1_1,p1_2,p1_3,p1_4,p1_5,p1_6,p1_7,p1_8,p1_9,p1_10,p1_11,p1_12,p2_0,p2_1,p2_2,p2_3,p2_4,p2_5,p2_6,p2_7,p2_8,p2_9,p2_10,p2_11,p2_12,p3_0,p3_1,p3_2,p3_3,p3_4,p3_5,p3_6,p3_7,p3_8,p3_9,p3_10,p3_11,p3_12,p4_0,p4_1,p4_2,p4_3,p4_4,p4_5,p4_6,p4_7,p4_8,p4_9,p4_10,p4_11,p4_12,Bool.false_or]
theorem no_perimeter {x y : Cell} (hx : InRect 5 13 x) (hy : InRect 5 13 y) (ha : Adj x y) : ¬ CanFinish 5 13 (initial (x,y)) :=
  no_finish_fast (by decide) (makeTable_correct (by decide)) board hx hy ha
#print axioms no_perimeter
end Perimeter8.S5_13
