import Perimeter8Full
open Perimeter8
namespace Perimeter8.S5_5
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option Elab.async false
theorem p0_0 : checkAt 5 5 (0,0) = false := by decide +kernel
theorem p0_1 : checkAt 5 5 (0,1) = false := by decide +kernel
theorem p0_2 : checkAt 5 5 (0,2) = false := by decide +kernel
theorem p0_3 : checkAt 5 5 (0,3) = false := by decide +kernel
theorem p0_4 : checkAt 5 5 (0,4) = false := by decide +kernel
theorem p1_0 : checkAt 5 5 (1,0) = false := by decide +kernel
theorem p1_1 : checkAt 5 5 (1,1) = false := by decide +kernel
theorem p1_2 : checkAt 5 5 (1,2) = false := by decide +kernel
theorem p1_3 : checkAt 5 5 (1,3) = false := by decide +kernel
theorem p1_4 : checkAt 5 5 (1,4) = false := by decide +kernel
theorem p2_0 : checkAt 5 5 (2,0) = false := by decide +kernel
theorem p2_1 : checkAt 5 5 (2,1) = false := by decide +kernel
theorem p2_2 : checkAt 5 5 (2,2) = false := by decide +kernel
theorem p2_3 : checkAt 5 5 (2,3) = false := by decide +kernel
theorem p2_4 : checkAt 5 5 (2,4) = false := by decide +kernel
theorem p3_0 : checkAt 5 5 (3,0) = false := by decide +kernel
theorem p3_1 : checkAt 5 5 (3,1) = false := by decide +kernel
theorem p3_2 : checkAt 5 5 (3,2) = false := by decide +kernel
theorem p3_3 : checkAt 5 5 (3,3) = false := by decide +kernel
theorem p3_4 : checkAt 5 5 (3,4) = false := by decide +kernel
theorem p4_0 : checkAt 5 5 (4,0) = false := by decide +kernel
theorem p4_1 : checkAt 5 5 (4,1) = false := by decide +kernel
theorem p4_2 : checkAt 5 5 (4,2) = false := by decide +kernel
theorem p4_3 : checkAt 5 5 (4,3) = false := by decide +kernel
theorem p4_4 : checkAt 5 5 (4,4) = false := by decide +kernel
theorem board : searchFast 5 5 = false := by
  rw [search_at_eq]
  have hc : cells 5 5 = [(0,0),(0,1),(0,2),(0,3),(0,4),(1,0),(1,1),(1,2),(1,3),(1,4),(2,0),(2,1),(2,2),(2,3),(2,4),(3,0),(3,1),(3,2),(3,3),(3,4),(4,0),(4,1),(4,2),(4,3),(4,4)] := by decide
  rw [hc]
  simp only [List.any_cons,List.any_nil,p0_0,p0_1,p0_2,p0_3,p0_4,p1_0,p1_1,p1_2,p1_3,p1_4,p2_0,p2_1,p2_2,p2_3,p2_4,p3_0,p3_1,p3_2,p3_3,p3_4,p4_0,p4_1,p4_2,p4_3,p4_4,Bool.false_or]
theorem no_perimeter {x y : Cell} (hx : InRect 5 5 x) (hy : InRect 5 5 y) (ha : Adj x y) : ¬ CanFinish 5 5 (initial (x,y)) :=
  no_finish_fast (by decide) (makeTable_correct (by decide)) board hx hy ha
#print axioms no_perimeter
end Perimeter8.S5_5
