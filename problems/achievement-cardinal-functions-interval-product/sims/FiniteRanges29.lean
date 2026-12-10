import Std

def subsets : List Nat → List Nat
| [] => [0]
| a :: as => let s := subsets as; s ++ s.map (a + ·)

def coeff (as : List Nat) (k : Nat) : Nat := ((subsets as).filter (· == k)).length

def spectrum (as : List Nat) : List Nat := let cs := (List.range (as.sum + 1)).map (coeff as); (List.range (2^as.length+1)).filter (fun k => k != 0 && cs.contains k)

theorem finite_range_12356 : spectrum [1,1,2,2,3,6] = [1,2,3,5,6] := by decide

theorem finite_range_1345 : spectrum [2,5,6,9,10,11,13] = [1,3,4,5] := by decide

theorem coeff_12356 : (List.range 16).map (coeff [1,1,2,2,3,6]) = [1,2,3,5,5,5,6,5,5,6,5,5,5,3,2,1] := by decide

theorem coeff_1345 : (List.range 57).map (coeff [2,5,6,9,10,11,13]) = [1,0,1,0,0,1,1,1,1,1,1,3,1,3,1,3,3,3,3,3,3,4,4,3,5,3,5,4,4,4,5,3,5,3,4,4,3,3,3,3,3,3,1,3,1,3,1,1,1,1,1,1,0,0,1,0,1] := by decide

#print axioms finite_range_12356
#print axioms finite_range_1345
#print axioms coeff_12356
#print axioms coeff_1345
