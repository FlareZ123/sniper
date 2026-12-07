import Tail26KernelBase
open Tail26Kernel
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.unusedSimpArgs false
theorem r57_c0 : (((pairs r57.B).drop 0).take 10).all (fun bc => independent (pairCols r57 bc)) = true := by decide
theorem r57_c10 : (((pairs r57.B).drop 10).take 10).all (fun bc => independent (pairCols r57 bc)) = true := by decide
theorem r57_c20 : (((pairs r57.B).drop 20).take 10).all (fun bc => independent (pairCols r57 bc)) = true := by decide
theorem r57_c30 : (((pairs r57.B).drop 30).take 10).all (fun bc => independent (pairCols r57 bc)) = true := by decide
theorem r57_c40 : (((pairs r57.B).drop 40).take 10).all (fun bc => independent (pairCols r57 bc)) = true := by decide
theorem r57_c50 : (((pairs r57.B).drop 50).take 10).all (fun bc => independent (pairCols r57 bc)) = true := by decide
theorem r57_c60 : (((pairs r57.B).drop 60).take 10).all (fun bc => independent (pairCols r57 bc)) = true := by decide
theorem r57_c70 : (((pairs r57.B).drop 70).take 10).all (fun bc => independent (pairCols r57 bc)) = true := by decide
theorem r57_c80 : (((pairs r57.B).drop 80).take 10).all (fun bc => independent (pairCols r57 bc)) = true := by decide
theorem r57_c90 : (((pairs r57.B).drop 90).take 10).all (fun bc => independent (pairCols r57 bc)) = true := by decide
theorem r57_c100 : (((pairs r57.B).drop 100).take 10).all (fun bc => independent (pairCols r57 bc)) = true := by decide
theorem r57_c110 : (((pairs r57.B).drop 110).take 10).all (fun bc => independent (pairCols r57 bc)) = true := by decide
theorem r57_c120 : (((pairs r57.B).drop 120).take 10).all (fun bc => independent (pairCols r57 bc)) = true := by decide
theorem r57_c130 : (((pairs r57.B).drop 130).take 10).all (fun bc => independent (pairCols r57 bc)) = true := by decide
theorem r57_c140 : (((pairs r57.B).drop 140).take 10).all (fun bc => independent (pairCols r57 bc)) = true := by decide
theorem r57_c150 : (((pairs r57.B).drop 150).take 10).all (fun bc => independent (pairCols r57 bc)) = true := by decide
theorem r57_partition : pairs r57.B = (((pairs r57.B).drop 0).take 10) ++ (((pairs r57.B).drop 10).take 10) ++ (((pairs r57.B).drop 20).take 10) ++ (((pairs r57.B).drop 30).take 10) ++ (((pairs r57.B).drop 40).take 10) ++ (((pairs r57.B).drop 50).take 10) ++ (((pairs r57.B).drop 60).take 10) ++ (((pairs r57.B).drop 70).take 10) ++ (((pairs r57.B).drop 80).take 10) ++ (((pairs r57.B).drop 90).take 10) ++ (((pairs r57.B).drop 100).take 10) ++ (((pairs r57.B).drop 110).take 10) ++ (((pairs r57.B).drop 120).take 10) ++ (((pairs r57.B).drop 130).take 10) ++ (((pairs r57.B).drop 140).take 10) ++ (((pairs r57.B).drop 150).take 10) := by decide
theorem r57_checked : rankOK r57 = true := by
  unfold rankOK
  rw [r57_partition]
  simp only [List.all_append, r57_c0, r57_c10, r57_c20, r57_c30, r57_c40, r57_c50, r57_c60, r57_c70, r57_c80, r57_c90, r57_c100, r57_c110, r57_c120, r57_c130, r57_c140, r57_c150, Bool.true_and]
#print axioms r57_checked
