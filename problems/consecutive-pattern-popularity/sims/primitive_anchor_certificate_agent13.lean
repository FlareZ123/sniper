import Std

/-! Finite integer certificate for the primitive d=6 anchor class.
Analytic estimates and correspondence with permutations are in the manuscript. -/
namespace PrimitiveAnchor

structure V where
  a : Nat
  b0 : Nat
  b1 : Nat
  x : Nat
  y : Nat
  z : Nat

def zeroV : V := ⟨0,0,0,0,0,0⟩
def total (v : V) : Nat := v.a+v.b0+v.b1+v.x+v.y+v.z

def choose5 (n : Nat) : Nat := n*(n-1)*(n-2)*(n-3)*(n-4)/120

def fStep (fs : Array Nat) (n : Nat) : Array Nat :=
  fs.push (if n < 6 then 1 else 2 * choose5 (n-1) * fs.getD (n-6) 0)
def fs : Array Nat := (List.range 61).foldl fStep #[]
def refCount (n : Nat) := fs.getD n 0

-- Counts of distinct standardizations of length-r prefixes of permitted successors.
def tailA (r : Nat) : Nat := [1,1,1,2,2,3].getD r 0
def tailB0 (r : Nat) : Nat := [1,1,1,1,3,5].getD r 0
def tailB1 (r : Nat) : Nat := [1,1,1,1,1,1].getD r 0
def tailX := tailB1
def tailY (r : Nat) : Nat := [1,1,1,1,1,2].getD r 0
def tailZ := tailY

def countStep (vs : Array V) (n : Nat) : Array V := Id.run do
  let r := n-6
  let v := vs.getD r zeroV
  let s := n-5
  let w := vs.getD s zeroV
  let c := choose5 (n-1)
  let a := if n < 6 then 0 else 2*c*(v.a+v.x+v.z+tailA r)
  let b0 := if n < 6 then 0 else c*(v.b1+v.y+tailB0 r)
  let b1 := if n < 6 then 0 else 4*c*(v.b0+tailB1 r)
  let x := if n < 6 then 0 else v.b0+tailX r
  let y := if n < 6 then 0 else v.a+tailY r
  let z := if n < 5 then 0 else w.a+tailZ s
  return vs.push ⟨a,b0,b1,x,y,z⟩
def vs : Array V := (List.range 61).foldl countStep #[]
def counts (n : Nat) := vs.getD n zeroV

def ceilDiv (a b : Nat) : Nat := (a+b-1)/b
-- Upper round each term of 100000 * u_n, for n=12,...,60.
def scaledSum : Nat := ((List.range 49).map (fun i =>
  let n := i+12
  ceilDiv 100000 (choose5 (n-1)) +
  ceilDiv (100000 * refCount (n-5)) (refCount n))).foldl (· + ·) 0

def zA := (counts 60).a+(counts 60).x+(counts 60).z
def zB0 := (counts 60).b1+(counts 60).y
def zB1 := (counts 60).b0
-- Twice the unnormalized W for the two parities. L/6=10 is even.
def evenW := 2*(zA+zB0+zB1)
def oddW := 2*zA+zB0+4*zB1
def denom := refCount 60

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem separation :
  total (counts 0) < 9 * refCount 0 ∧
  total (counts 1) < 9 * refCount 1 ∧
  total (counts 2) < 9 * refCount 2 ∧
  total (counts 3) < 9 * refCount 3 ∧
  total (counts 4) < 9 * refCount 4 ∧
  total (counts 5) < 9 * refCount 5 ∧
  total (counts 6) < 9 * refCount 6 ∧
  total (counts 7) < 9 * refCount 7 ∧
  total (counts 8) < 9 * refCount 8 ∧
  total (counts 9) < 9 * refCount 9 ∧
  total (counts 10) < 9 * refCount 10 ∧
  total (counts 11) < 9 * refCount 11 ∧
  scaledSum + 13 < 2500 ∧
  0 < denom ∧ 0 < evenW ∧ 0 < oddW ∧
  -- err < 1/40. Compare U/(W+err), (U+err)/W using integer scaling by 40*denom.
  46 * (20 * evenW + denom) < 4000 * zA ∧
  100 * (40*zA + denom) < 49 * 20 * evenW ∧
  39 * (20 * oddW + denom) < 4000 * zA ∧
  100 * (40*zA + denom) < 42 * 20 * oddW := by
  decide

#print axioms separation
end PrimitiveAnchor
