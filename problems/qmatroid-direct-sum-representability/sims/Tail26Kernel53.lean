import Tail26KernelBase
open Tail26Kernel
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.unusedSimpArgs false
theorem r53_c0 : (((pairs r53.B).drop 0).take 10).all (fun bc => independent (pairCols r53 bc)) = true := by decide
theorem r53_c10 : (((pairs r53.B).drop 10).take 10).all (fun bc => independent (pairCols r53 bc)) = true := by decide
theorem r53_c20 : (((pairs r53.B).drop 20).take 10).all (fun bc => independent (pairCols r53 bc)) = true := by decide
theorem r53_c30 : (((pairs r53.B).drop 30).take 10).all (fun bc => independent (pairCols r53 bc)) = true := by decide
theorem r53_c40 : (((pairs r53.B).drop 40).take 10).all (fun bc => independent (pairCols r53 bc)) = true := by decide
theorem r53_c50 : (((pairs r53.B).drop 50).take 10).all (fun bc => independent (pairCols r53 bc)) = true := by decide
theorem r53_c60 : (((pairs r53.B).drop 60).take 10).all (fun bc => independent (pairCols r53 bc)) = true := by decide
theorem r53_c70 : (((pairs r53.B).drop 70).take 10).all (fun bc => independent (pairCols r53 bc)) = true := by decide
theorem r53_c80 : (((pairs r53.B).drop 80).take 10).all (fun bc => independent (pairCols r53 bc)) = true := by decide
theorem r53_c90 : (((pairs r53.B).drop 90).take 10).all (fun bc => independent (pairCols r53 bc)) = true := by decide
theorem r53_c100 : (((pairs r53.B).drop 100).take 10).all (fun bc => independent (pairCols r53 bc)) = true := by decide
theorem r53_c110 : (((pairs r53.B).drop 110).take 10).all (fun bc => independent (pairCols r53 bc)) = true := by decide
theorem r53_c120 : (((pairs r53.B).drop 120).take 10).all (fun bc => independent (pairCols r53 bc)) = true := by decide
theorem r53_c130 : (((pairs r53.B).drop 130).take 10).all (fun bc => independent (pairCols r53 bc)) = true := by decide
theorem r53_c140 : (((pairs r53.B).drop 140).take 10).all (fun bc => independent (pairCols r53 bc)) = true := by decide
theorem r53_c150 : (((pairs r53.B).drop 150).take 10).all (fun bc => independent (pairCols r53 bc)) = true := by decide
theorem r53_partition : pairs r53.B = (((pairs r53.B).drop 0).take 10) ++ (((pairs r53.B).drop 10).take 10) ++ (((pairs r53.B).drop 20).take 10) ++ (((pairs r53.B).drop 30).take 10) ++ (((pairs r53.B).drop 40).take 10) ++ (((pairs r53.B).drop 50).take 10) ++ (((pairs r53.B).drop 60).take 10) ++ (((pairs r53.B).drop 70).take 10) ++ (((pairs r53.B).drop 80).take 10) ++ (((pairs r53.B).drop 90).take 10) ++ (((pairs r53.B).drop 100).take 10) ++ (((pairs r53.B).drop 110).take 10) ++ (((pairs r53.B).drop 120).take 10) ++ (((pairs r53.B).drop 130).take 10) ++ (((pairs r53.B).drop 140).take 10) ++ (((pairs r53.B).drop 150).take 10) := by decide
theorem r53_checked : rankOK r53 = true := by
  unfold rankOK
  rw [r53_partition]
  simp only [List.all_append, r53_c0, r53_c10, r53_c20, r53_c30, r53_c40, r53_c50, r53_c60, r53_c70, r53_c80, r53_c90, r53_c100, r53_c110, r53_c120, r53_c130, r53_c140, r53_c150, Bool.true_and]
#print axioms r53_checked
