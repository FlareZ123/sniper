import Std

theorem filter_three : (9-3 : Nat)*(1+9*1)=2^2*(3*9-4*3) := by decide

theorem filter_five : (25-5 : Nat)*(1+25*7)=2^6*(3*25-4*5) := by decide

def prefixCoeffs (length : Nat) : List Nat :=
  (List.range 11).map (fun r => if r < length then 1 else 0)

def cycConv (a b : List Nat) : List Nat :=
  (List.range 11).map (fun s => ((List.range 11).map (fun k =>
    a[k]! * b[(s+11-k)%11]!)).foldl (· + ·) 0)

def tripleCoeff (l m n s : Nat) : Nat :=
  (cycConv (cycConv (prefixCoeffs l) (prefixCoeffs m)) (prefixCoeffs n))[s]!

theorem branch_coefficients : tripleCoeff 3 3 7 0 = 1 ∧ tripleCoeff 3 5 7 6 = 15 := by decide

theorem branch_signatures :
  ((121*0-3 : Int), (121*0-2*3+2 : Int)) = (-3,-4) ∧
  ((121*1-63 : Int), (121*1-2*63 : Int)) = (58,-5) ∧
  ((121*15-105 : Int), (121*15-2*105+48 : Int)) = (1710,1653) := by decide

theorem filter_eleven : (-3 : Int)*58*1710+9*(-4)*(-5)*1653=0 := by decide

theorem smaller_three_root : (9 : Int)^3-17*9^2+87*9-135=0 := by decide

#print axioms filter_three

#print axioms filter_five

#print axioms branch_coefficients

#print axioms branch_signatures

#print axioms filter_eleven

#print axioms smaller_three_root
