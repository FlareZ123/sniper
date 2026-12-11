import FourChordGlobal40
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FourChordGlobal40

theorem r3 : survivors 3 = [[2,0,0,1,0,0]] := by decide
theorem r3Strict : ([[2,0,0,1,0,0]] : List Vec).all (fun z => pdAux 5 (capMat 3 z)) = true := by decide
#print axioms r3
#print axioms r3Strict
