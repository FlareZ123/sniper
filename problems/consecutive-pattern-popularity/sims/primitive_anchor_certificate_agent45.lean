import Std

/-! Finite integer certificate for the length-13 primitive counterexample.
Analytic recurrence and tail reduction are in primitive-popularity-agent45.md. -/
namespace Primitive45
structure V where
  a : Nat
  b0 : Nat
  b1 : Nat
  x : Nat
  z : Nat

def zeroV : V := ⟨0,0,0,0,0⟩
def total (v : V) : Nat := v.a+v.b0+v.b1+v.x+v.z
def choose4 (n : Nat) : Nat := n*(n-1)*(n-2)*(n-3)/24

def fStep (fs : Array Nat) (n : Nat) : Array Nat :=
  fs.push (if n < 5 then 1 else 2 * choose4 (n-1) * fs.getD (n-5) 0)
def fs : Array Nat := (List.range 201).foldl fStep #[]
def F (n : Nat) := fs.getD n 0

def tailA (r : Nat) : Nat := [1,1,1,2,3].getD r 0
def tailB0 (r : Nat) : Nat := [1,1,2,4,5].getD r 0
def tailB1 (r : Nat) : Nat := [1,1,1,1,1].getD r 0
def tailX (r : Nat) : Nat := [1,1,1,1,3].getD r 0
def tailZ (r : Nat) : Nat := [1,1,1,1,2].getD r 0

def countStep (vs : Array V) (n : Nat) : Array V := Id.run do
  let r := n-5
  let v := vs.getD r zeroV
  let s := n-4
  let w := vs.getD s zeroV
  let c := choose4 (n-1)
  let a := if n < 5 then 0 else 2*c*(v.a+v.x+v.z+tailA r)
  let b0 := if n < 5 then 0 else c*(v.b1+v.x+tailB0 r)
  let b1 := if n < 5 then 0 else 4*c*(v.b0+tailB1 r)
  let x := if n < 5 then 0 else v.a+v.b0+tailX r
  let z := if n < 4 then 0 else w.a+tailZ s
  return vs.push ⟨a,b0,b1,x,z⟩
def vs : Array V := (List.range 201).foldl countStep #[]
def counts (n : Nat) := vs.getD n zeroV

def ceilDiv (a b : Nat) : Nat := (a+b-1)/b
def roundedSum : Nat := ((List.range 191).map (fun i =>
  let n := i+10
  ceilDiv 100000 (2*choose4 (n-1)) + ceilDiv (100000*F (n-4)) (F n))).foldl (·+·) 0

def a : Nat := (counts 200).a + (counts 200).x + (counts 200).z
def b : Nat := (counts 200).b1 + (counts 200).x
def c : Nat := (counts 200).b0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem separation :
  total (counts 0) < 9*F 0 ∧
  total (counts 1) < 9*F 1 ∧
  total (counts 2) < 9*F 2 ∧
  total (counts 3) < 9*F 3 ∧
  total (counts 4) < 9*F 4 ∧
  total (counts 5) < 9*F 5 ∧
  total (counts 6) < 9*F 6 ∧
  total (counts 7) < 9*F 7 ∧
  total (counts 8) < 9*F 8 ∧
  total (counts 9) < 9*F 9 ∧
  roundedSum + 17 < 6666 ∧
  0 < F 200 ∧ 0 < a+b+c ∧ 0 < 2*a+b+4*c ∧
  100*30*a > 46*(30*(a+b+c)+F 200) ∧
  100*(30*a+F 200) < 49*30*(a+b+c) ∧
  100*60*a > 39*(30*(2*a+b+4*c)+2*F 200) ∧
  100*2*(30*a+F 200) < 42*30*(2*a+b+4*c) := by
  decide

#print axioms separation
end Primitive45
