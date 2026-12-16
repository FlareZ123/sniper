import Lean
namespace EdgeCliqueCensusAgent2
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev G := Array Nat

def pop (n mask : Nat) : Nat := (List.range n).foldl (fun k i => k + if mask.testBit i then 1 else 0) 0

def isClique (g : G) (mask : Nat) : Bool := Id.run do
  for b in [:g.size] do
    if mask.testBit b then
      for a in [:b] do
        if mask.testBit a && !(g[b]!).testBit a then return false
  return true

def graphs : Nat → List G
  | 0 => [#[]]
  | n+1 =>
    if n == 0 then [#[0]]
    else (graphs n).flatMap fun g =>
      ((List.range (2^n)).filter fun s => s != 0 && pop n s <= 3 && isClique g s).map fun s => g.push s

def signWeight (g : G) (m mask : Nat) : Int := Id.run do
  let mut w : Int := 1
  for i in [:g.size] do
    let mut c : Nat := 0
    for a in [:i] do
      if (g[i]!).testBit a && mask.testBit a == mask.testBit i then c := c+1
    w := w * ((m:Int)-c)
  return w

def walsh (g : G) (m : Nat) : Array Int := Id.run do
  let n := g.size
  let mut v := (List.range (2^n)).toArray.map (signWeight g m)
  for i in [:n] do
    let b := 2^i
    for j in [:2^(n-i-1)] do
      for k in [:b] do
        let a := 2*b*j+k
        let x := v[a]!
        let y := v[a+b]!
        v := v.set! a (x+y)
        v := v.set! (a+b) (x-y)
  return v

def counts (m n : Nat) : Nat × Nat × Nat := Id.run do
  let mut gc := 0
  let mut z := 0
  let mut all := 0
  for g in graphs n do
    gc := gc+1
    let w := walsh g m
    for i in [:2^n] do
      if pop n i % 2 == 0 && w[i]! == 0 then z := z+1
    if n%2==0 && w[(2^n)-1]! == 0 then all := all+1
  return (gc,z,all)

-- Pure recursive independent signed-mask evaluator for literal witnesses.
def bit (x : Nat) : Nat → Bool
  | 0 => x%2==1
  | i+1 => bit (x/2) i

def countSame (E mask i : Nat) : Nat :=
  (List.range i).foldl (fun c a => if bit E a && bit mask a == bit mask i then c+1 else c) 0

def pureWeight (m mask : Nat) (i : Nat) : List Nat → Int
  | [] => 1
  | E::Es => ((m:Int)-countSame E mask i) * pureWeight m mask (i+1) Es

def pureZ (g : List Nat) (m marks : Nat) : Int :=
  (List.range (2^g.length)).foldl (fun z mask =>
    z + (if ((List.range g.length).foldl (fun c i => if bit mask i && bit marks i then c+1 else c) 0)%2==0 then 1 else -1) * pureWeight m mask 0 g) 0

theorem pureWitness5 : pureZ [0,1,3,7,3] 3 29 = 0 := by decide
theorem pureWitness6 : pureZ [0,1,3,7,3,2] 3 63 = 0 := by decide
theorem pureWitness7 : pureZ [0,1,3,6,14,12,3] 4 116 = 0 := by decide
theorem pureWitness8 : pureZ [0,1,3,6,14,12,3,8] 4 255 = 0 := by decide
#print axioms pureWitness5
#print axioms pureWitness6
#print axioms pureWitness7
#print axioms pureWitness8

def w6 : G := #[0,1,3,7,3,2]
def w8 : G := #[0,1,3,6,14,12,3,8]

theorem witness6 : (walsh w6 3)[63]! = 0 := by native_decide
theorem witness5 : (walsh #[0,1,3,7,3] 3)[29]! = 0 := by native_decide
theorem witness8 : (walsh w8 4)[255]! = 0 := by native_decide
theorem witness7 : (walsh #[0,1,3,6,14,12,3] 4)[116]! = 0 := by native_decide

theorem lower_small : (List.range 4).map (fun n => counts 3 (n+1)) =
  [(1,0,0),(1,0,0),(3,0,0),(17,0,0)] := by native_decide

theorem lower_h8 : (List.range 6).map (fun n => counts 4 (n+1)) =
  [(1,0,0),(1,0,0),(3,0,0),(17,0,0),(152,0,0),(1943,0,0)] := by native_decide

#print axioms witness5
#print axioms witness6
#print axioms witness7
#print axioms witness8
#print axioms lower_small
#print axioms lower_h8
end EdgeCliqueCensusAgent2
