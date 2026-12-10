import Std

namespace ClosureWeightCounter17
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def carry (c : List Nat) (i : Nat) : Nat :=
  ((c ++ List.replicate (i+1) 0).take (i+1)).foldl
    (fun q v => q+v-1) 0

def eligible (c : List Nat) (j : Nat) : Bool :=
  j < c.length && (c[j]! == 1 || c[j]! == 2) &&
    ((List.range c.length).all (fun k => k <= j || c[k]! != 1))

def step (c : List Nat) (j : Nat) : Option (Nat × List Nat) := do
  if !eligible c j then none else
    let b ← (List.range (c.length + c.sum + 1)).find? (fun i => j <= i && carry c i == 0)
    some (b-j, c.set j (c[j]!-1))

def run (c : List Nat) : List Nat → Option (List Nat)
  | [] => if c.all (· == 0) then some [] else none
  | j::js => do
    let (d, c') ← step c j
    let ds ← run c' js
    some (d::ds)

def countWord (c : List Nat) : List Nat → Nat
  | [] => if c.all (· == 0) then 1 else 0
  | d::ds => ((List.range c.length).map fun j =>
      match step c j with
      | some (d', c') => if d' == d then countWord c' ds else 0
      | none => 0).sum

def c : List Nat := [0,2,2,1,0,2,2,0,0,2,2]
def w : List Nat := [10,2,1,3,0,2,1,1,0,1,0,1,0]
def hs : List (List Nat) := [
  [3,2,2,5,5,10,10,1,1,6,6,9,9],
  [3,2,2,9,9,6,6,1,1,5,5,10,10],
  [3,6,6,1,1,10,10,2,2,5,5,9,9],
  [3,6,6,9,9,2,2,1,1,5,5,10,10],
  [3,10,10,1,1,6,6,2,2,5,5,9,9],
  [3,10,10,5,5,2,2,1,1,6,6,9,9]]

def layout (js : List Nat) := ((js.zip w).filter (fun (_,d) => d >= 2)).map Prod.fst

def binaryCount (js : List Nat) := (List.range c.length).countP
  (fun j => c[j]! == 2 && !(layout js).contains j)

def fac : Nat → Nat | 0 => 1 | n+1 => (n+1)*fac n

def h : Nat := (c.sum - carry c (c.length-1) + 1)/2

theorem sixCommonWordLayouts :
    hs.length = 6 ∧ (hs.map layout).Nodup ∧
      hs.all (fun js => run c js == some w && binaryCount js == 3) = true := by decide

theorem weightedRelaxationFails :
    h = 5 ∧ w.count 0 = 4 ∧ w.count 1 = 5 ∧
    hs.length * min (fac 5 / fac 2) (fac 4) > fac h := by decide

theorem exactFiberCount : countWord c w = 36 := by decide

#print axioms sixCommonWordLayouts
#print axioms weightedRelaxationFails
#print axioms exactFiberCount
end ClosureWeightCounter17
