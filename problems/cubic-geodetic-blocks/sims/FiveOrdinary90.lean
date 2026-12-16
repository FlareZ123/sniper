import Std
namespace FiveOrdinary90
def arms : List Nat := List.range 5
def nodes : List Nat := List.range 10
def out (i : Nat) : List Nat :=
  if i < 5 then [5 + (i+2)%5, 5 + (i+3)%5]
  else [(i-5+1)%5, (i-5+4)%5]
def zeros (mask : Nat) : List Nat := nodes.filter (fun i => mask.testBit i)
def crossing (mask : Nat) : List (Nat × Nat) :=
  (zeros mask).flatMap (fun i => ((out i).filter (fun j => !(mask.testBit j))).map (fun j => (i,j)))
def targets (mask : Nat) : List Nat := nodes.filter (fun j => (crossing mask).any (fun e => e.2 == j))
def targetArms (mask : Nat) : List Nat := arms.filter (fun i => (targets mask).any (fun j => j%5 == i))
def feasible (mask : Nat) : Bool :=
  (zeros mask).length > 0 && (zeros mask).length <= 5 &&
  (zeros mask).all (fun i => (out i).any (fun j => mask.testBit j)) &&
  (crossing mask).length <= 4 && (targetArms mask).length <= 2
def boundaryConclusion (mask : Nat) : Bool :=
  (zeros mask).length == 4 && (crossing mask).length == 4 &&
  arms.any (fun i => targets mask == [i,i+5])
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem zero_cut_rigidity :
    (List.range 1024).all (fun m => !feasible m || boundaryConclusion m) = true := by decide
def E : List Int := [0,1,1,0]
def M : List Int := [1,0,0,1]
def norm (xs : List Int) : List Int :=
  let mn := xs.foldl min (xs.headD 0)
  xs.map (fun x => x-mn)
def C0 : List Int := [0,0,1,1,1]
def D3 : List Int := [1,1,1,0,1]
def gate0 : List Int := [0,1,2,2,1]
def gate1 : List Int := [1,0,1,2,2]
def gate3 : List Int := [2,2,1,0,1]
def p5Row (gate : List Int) (j : Nat) : List Int :=
  [D3[j]!,D3[j]!,C0[j]!,gate[j]!-1]
def forkRow (j : Nat) : List Int :=
  [gate3[j]!-1,D3[j]!,D3[j]!,C0[j]!]
def avoidsEM (row : List Int) : Bool := norm row != E && norm row != M
theorem alternate_path5_shapes : arms.all (fun j => avoidsEM (p5Row gate0 j) && avoidsEM (p5Row gate1 j)) = true := by decide
theorem alternate_fork_shapes : arms.all (fun j => avoidsEM (forkRow j)) = true := by decide
#print axioms zero_cut_rigidity
#print axioms alternate_path5_shapes
#print axioms alternate_fork_shapes
end FiveOrdinary90
