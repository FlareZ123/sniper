import Tail26KernelBase
open Tail26Kernel
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.unusedSimpArgs false
theorem r59_c0 : (((pairs r59.B).drop 0).take 10).all (fun bc => independent (pairCols r59 bc)) = true := by decide
theorem r59_c10 : (((pairs r59.B).drop 10).take 10).all (fun bc => independent (pairCols r59 bc)) = true := by decide
theorem r59_c20 : (((pairs r59.B).drop 20).take 10).all (fun bc => independent (pairCols r59 bc)) = true := by decide
theorem r59_c30 : (((pairs r59.B).drop 30).take 10).all (fun bc => independent (pairCols r59 bc)) = true := by decide
theorem r59_c40 : (((pairs r59.B).drop 40).take 10).all (fun bc => independent (pairCols r59 bc)) = true := by decide
theorem r59_c50 : (((pairs r59.B).drop 50).take 10).all (fun bc => independent (pairCols r59 bc)) = true := by decide
theorem r59_c60 : (((pairs r59.B).drop 60).take 10).all (fun bc => independent (pairCols r59 bc)) = true := by decide
theorem r59_c70 : (((pairs r59.B).drop 70).take 10).all (fun bc => independent (pairCols r59 bc)) = true := by decide
theorem r59_c80 : (((pairs r59.B).drop 80).take 10).all (fun bc => independent (pairCols r59 bc)) = true := by decide
theorem r59_c90 : (((pairs r59.B).drop 90).take 10).all (fun bc => independent (pairCols r59 bc)) = true := by decide
theorem r59_c100 : (((pairs r59.B).drop 100).take 10).all (fun bc => independent (pairCols r59 bc)) = true := by decide
theorem r59_c110 : (((pairs r59.B).drop 110).take 10).all (fun bc => independent (pairCols r59 bc)) = true := by decide
theorem r59_c120 : (((pairs r59.B).drop 120).take 10).all (fun bc => independent (pairCols r59 bc)) = true := by decide
theorem r59_c130 : (((pairs r59.B).drop 130).take 10).all (fun bc => independent (pairCols r59 bc)) = true := by decide
theorem r59_c140 : (((pairs r59.B).drop 140).take 10).all (fun bc => independent (pairCols r59 bc)) = true := by decide
theorem r59_c150 : (((pairs r59.B).drop 150).take 10).all (fun bc => independent (pairCols r59 bc)) = true := by decide
theorem r59_partition : pairs r59.B = (((pairs r59.B).drop 0).take 10) ++ (((pairs r59.B).drop 10).take 10) ++ (((pairs r59.B).drop 20).take 10) ++ (((pairs r59.B).drop 30).take 10) ++ (((pairs r59.B).drop 40).take 10) ++ (((pairs r59.B).drop 50).take 10) ++ (((pairs r59.B).drop 60).take 10) ++ (((pairs r59.B).drop 70).take 10) ++ (((pairs r59.B).drop 80).take 10) ++ (((pairs r59.B).drop 90).take 10) ++ (((pairs r59.B).drop 100).take 10) ++ (((pairs r59.B).drop 110).take 10) ++ (((pairs r59.B).drop 120).take 10) ++ (((pairs r59.B).drop 130).take 10) ++ (((pairs r59.B).drop 140).take 10) ++ (((pairs r59.B).drop 150).take 10) := by decide
theorem r59_checked : rankOK r59 = true := by
  unfold rankOK
  rw [r59_partition]
  simp only [List.all_append, r59_c0, r59_c10, r59_c20, r59_c30, r59_c40, r59_c50, r59_c60, r59_c70, r59_c80, r59_c90, r59_c100, r59_c110, r59_c120, r59_c130, r59_c140, r59_c150, Bool.true_and]
#print axioms r59_checked
