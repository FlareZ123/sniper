import Tail26KernelBase
open Tail26Kernel
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.unusedSimpArgs false
theorem r61_c0 : (((pairs r61.B).drop 0).take 10).all (fun bc => independent (pairCols r61 bc)) = true := by decide
theorem r61_c10 : (((pairs r61.B).drop 10).take 10).all (fun bc => independent (pairCols r61 bc)) = true := by decide
theorem r61_c20 : (((pairs r61.B).drop 20).take 10).all (fun bc => independent (pairCols r61 bc)) = true := by decide
theorem r61_c30 : (((pairs r61.B).drop 30).take 10).all (fun bc => independent (pairCols r61 bc)) = true := by decide
theorem r61_c40 : (((pairs r61.B).drop 40).take 10).all (fun bc => independent (pairCols r61 bc)) = true := by decide
theorem r61_c50 : (((pairs r61.B).drop 50).take 10).all (fun bc => independent (pairCols r61 bc)) = true := by decide
theorem r61_c60 : (((pairs r61.B).drop 60).take 10).all (fun bc => independent (pairCols r61 bc)) = true := by decide
theorem r61_c70 : (((pairs r61.B).drop 70).take 10).all (fun bc => independent (pairCols r61 bc)) = true := by decide
theorem r61_c80 : (((pairs r61.B).drop 80).take 10).all (fun bc => independent (pairCols r61 bc)) = true := by decide
theorem r61_c90 : (((pairs r61.B).drop 90).take 10).all (fun bc => independent (pairCols r61 bc)) = true := by decide
theorem r61_c100 : (((pairs r61.B).drop 100).take 10).all (fun bc => independent (pairCols r61 bc)) = true := by decide
theorem r61_c110 : (((pairs r61.B).drop 110).take 10).all (fun bc => independent (pairCols r61 bc)) = true := by decide
theorem r61_c120 : (((pairs r61.B).drop 120).take 10).all (fun bc => independent (pairCols r61 bc)) = true := by decide
theorem r61_c130 : (((pairs r61.B).drop 130).take 10).all (fun bc => independent (pairCols r61 bc)) = true := by decide
theorem r61_c140 : (((pairs r61.B).drop 140).take 10).all (fun bc => independent (pairCols r61 bc)) = true := by decide
theorem r61_c150 : (((pairs r61.B).drop 150).take 10).all (fun bc => independent (pairCols r61 bc)) = true := by decide
theorem r61_partition : pairs r61.B = (((pairs r61.B).drop 0).take 10) ++ (((pairs r61.B).drop 10).take 10) ++ (((pairs r61.B).drop 20).take 10) ++ (((pairs r61.B).drop 30).take 10) ++ (((pairs r61.B).drop 40).take 10) ++ (((pairs r61.B).drop 50).take 10) ++ (((pairs r61.B).drop 60).take 10) ++ (((pairs r61.B).drop 70).take 10) ++ (((pairs r61.B).drop 80).take 10) ++ (((pairs r61.B).drop 90).take 10) ++ (((pairs r61.B).drop 100).take 10) ++ (((pairs r61.B).drop 110).take 10) ++ (((pairs r61.B).drop 120).take 10) ++ (((pairs r61.B).drop 130).take 10) ++ (((pairs r61.B).drop 140).take 10) ++ (((pairs r61.B).drop 150).take 10) := by decide
theorem r61_checked : rankOK r61 = true := by
  unfold rankOK
  rw [r61_partition]
  simp only [List.all_append, r61_c0, r61_c10, r61_c20, r61_c30, r61_c40, r61_c50, r61_c60, r61_c70, r61_c80, r61_c90, r61_c100, r61_c110, r61_c120, r61_c130, r61_c140, r61_c150, Bool.true_and]
#print axioms r61_checked
