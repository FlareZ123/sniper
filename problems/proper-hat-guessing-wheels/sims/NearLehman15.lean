import Std

namespace NearLehman15

def X : List Nat := [18880,9752,9362,9362,4681,4681,9752,4135,3218,4135,18880,24868,18724,18724,4681]
def Y : List Nat := [24576,768,24,6,16385,192,48,12,3,384,96,12288,3072,6144,1536]
def labels := List.range 15

def entry (A : List Nat) (i j : Nat) : Nat := if (A[i]?.getD 0).testBit j then 1 else 0

def reg0 (A : List Nat) (r : Nat) : Bool :=
  labels.all fun i => entry A i i == 0 &&
    (labels.map (entry A i)).sum == r &&
    (labels.map fun j => entry A j i).sum == r

def xy (A B : List Nat) (i j : Nat) : Nat :=
  (labels.map fun h => entry A i h * entry B h j).sum

def circ (ds : List Nat) : List Nat :=
  labels.map fun i => (ds.map fun d => 2^((i+d)%15)).sum

def Z : List Nat := circ [2,4,6,8,10,12,14]

def Q : List Nat := labels.map fun i =>
  (labels.filter fun j => i != j && entry Z i j == 0).foldl (fun a j => a+2^j) 0

theorem X_regular : reg0 X 5 = true := by decide
theorem Y_regular : reg0 Y 2 = true := by decide
theorem Z_regular : reg0 Z 7 = true := by decide
theorem Q_regular : reg0 Q 7 = true := by decide

theorem plateau : labels.all (fun i => labels.all fun j => xy X X i j + entry X i j == 2) = true := by decide
theorem drop : labels.all (fun i => labels.all fun j => xy X Y i j + entry X i j == 1) = true := by decide
theorem exit_cap : labels.all (fun i => labels.all fun j => xy Y Z i j <= 1) = true := by decide

theorem final_complement : labels.all (fun i => labels.all fun j => entry Q i j + entry Z i j + (if i == j then 1 else 0) == 1) = true := by decide

#print axioms X_regular
#print axioms plateau
#print axioms drop
#print axioms exit_cap
#print axioms final_complement

def X4 : List Nat := [30,1052,8800,20738,3201,1297,4230,864,736,26632,30720,4258,26625,1345,540]
def Y3 : List Nat := [608,26624,1281,608,4226,1281,4226,28,28,26624,26624,4354,608,28,1153]

theorem X4_regular : reg0 X4 4 = true := by decide
theorem Y3_regular : reg0 Y3 3 = true := by decide
theorem cap43 : labels.all (fun i => labels.all fun j => 1 <= xy X4 Y3 i j + entry X4 i j) = true := by decide
theorem cap34 : labels.all (fun i => labels.all fun j => xy Y3 X4 i j + entry Y3 i j == 1) = true := by decide
#print axioms X4_regular
#print axioms Y3_regular
#print axioms cap43
#print axioms cap34

end NearLehman15
