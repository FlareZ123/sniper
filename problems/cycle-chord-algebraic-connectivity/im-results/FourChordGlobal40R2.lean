import FourChordGlobal40
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FourChordGlobal40

theorem r2 : survivors 2 = [[2,1,0,0,-1,0],[2,0,-1,0,0,1]] := by decide
theorem r2Strict : ([[2,1,0,0,-1,0],[2,0,-1,0,0,1]] : List Vec).all (fun z => pdAux 5 (capMat 2 z)) = true := by decide
#print axioms r2
#print axioms r2Strict
