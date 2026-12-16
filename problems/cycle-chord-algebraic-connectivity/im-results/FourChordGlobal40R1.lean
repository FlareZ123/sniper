import FourChordGlobal40
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FourChordGlobal40

theorem r1 : survivors 1 = [[2,1,-1,0,-1,0],[2,0,-1,0,-1,1]] := by decide
theorem r1Strict : ([[2,1,-1,0,-1,0],[2,0,-1,0,-1,1]] : List Vec).all (fun z => pdAux 5 (capMat 1 z)) = true := by decide
#print axioms r1
#print axioms r1Strict
