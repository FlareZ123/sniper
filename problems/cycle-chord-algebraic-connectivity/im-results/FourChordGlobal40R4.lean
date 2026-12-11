import FourChordGlobal40
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FourChordGlobal40

theorem r4 : survivors 4 = [[2,1,0,1,-1,1],[2,1,-1,1,0,1]] := by decide
theorem r4Strict : ([[2,1,0,1,-1,1],[2,1,-1,1,0,1]] : List Vec).all (fun z => pdAux 5 (capMat 4 z)) = true := by decide
#print axioms r4
#print axioms r4Strict
