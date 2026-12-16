import Std
namespace CrossingFactorsAgent26
-- Graph-to-factor reduction is proved in the accompanying manuscript.
def suffixes : List Nat → List (List Nat)
| [] => [[]]
| l::ls => (List.range (l+1)).flatMap fun w => (suffixes ls).map (w::·)
def permitted (ls ws : List Nat) : Bool :=
  ((ls.zip ws).filter fun (l,w) => l == w).length <= 1
def factor (ls : List Nat) : List Nat :=
  let choices := (suffixes ls).filter (permitted ls)
  (List.range (ls.sum-ls.length+2)).map fun j => (choices.filter fun ws => ws.sum == j).length
def mul (A B : List Nat) : List Nat :=
  (List.range (A.length+B.length-1)).map fun j =>
    ((List.range (j+1)).map fun i => A[i]?.getD 0 * B[j-i]?.getD 0).sum
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem witness_A8 : mul (factor [1,1]) (factor [1,2]) = [1,4,6,4] := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem witness_B8 : factor [1,1,1,1,3] = [1,5,5,5] := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem witness_A10 : factor [1,4,4] = [1,3,5,7,9,7,5,3] := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem witness_B10 : factor [2,2,5] = [1,3,6,8,8,8,7,3] := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem gadget_A : factor [1,4] = [1,2,2,2,2] := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem gadget_B : mul (factor [2]) (factor [1,1]) = [1,3,3,2] := by decide
#print axioms witness_A8
#print axioms witness_B8
#print axioms witness_A10
#print axioms witness_B10
#print axioms gadget_A
#print axioms gadget_B
end CrossingFactorsAgent26
