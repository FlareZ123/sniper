import FourChordGlobal40
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FourChordGlobal40

theorem r5 : survivors 5 = [[2,1,0,1,0,1]] := by decide
theorem r5Strict : ([[2,1,0,1,0,1]] : List Vec).all (fun z => pdAux 5 (capMat 5 z)) = true := by decide
#print axioms r5
#print axioms r5Strict
