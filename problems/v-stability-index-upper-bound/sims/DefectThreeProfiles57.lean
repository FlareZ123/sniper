import Std
namespace DefectThreeProfiles57
abbrev Vec := List Nat

def le (a b : Vec) : Bool := (a.zip b).all fun (x,y) => x <= y
def productVec (u v : Vec) (s t : Nat) : Vec :=
  (u.zip v).map fun (x,y) => s*x+t*y
def H (d : Nat) : List (Nat × Nat) :=
  (List.range d).flatMap fun s => (List.range d).map fun t => (s,t)
def capacity (d : Nat) (u v a : Vec) : Nat :=
  (H d).foldl (fun best (s,t) =>
    let b := productVec u v s t
    if le b a then max best (s+t+((a.zip b).map fun (x,y) => (x-y)/d).sum) else best) 0
def addAt (a : Vec) (i p : Nat) : Vec :=
  (List.range a.length).map fun j => a[j]! + (if i==j then p else 0)
def topIrred (d : Nat) (u v : Vec) : Bool :=
  let a := productVec u v (d-1) (d-1)
  (H d).all fun (s,t) =>
    let b := productVec u v s t
    !(s+t<2*(d-1) && le b a && (a.zip b).all (fun (x,y) => (x-y)%d==0))
structure Case where
  d : Nat
  u : Vec
  v : Vec
  k : Nat
  a : Vec
  axis : Nat
def good (c : Case) : Bool :=
  let p := 2*(c.d-1)
  c.d >= 2 && c.u.length==c.v.length && c.u.length==c.a.length &&
  c.u.sum==c.d && c.v.sum==c.d && c.u != c.v &&
  c.u.all (· < c.d) && c.v.all (· < c.d) &&
  c.k>=1 && c.k<=2*(c.d-1) && c.a.sum+1==c.d*c.k+3 &&
  c.axis<c.a.length && topIrred c.d c.u c.v &&
  capacity c.d c.u c.v c.a < c.k &&
  (List.range c.a.length).all (fun i => capacity c.d c.u c.v (addAt c.a i 1) >= c.k) &&
  capacity c.d c.u c.v (addAt c.a c.axis (c.d*p)) < c.k+p
def cases : List Case := [
  ⟨3, [0, 0, 0, 1, 2], [1, 1, 1, 0, 0], 2, [1, 2, 3, 0, 2], 0⟩,
  ⟨3, [0, 0, 1, 1, 1], [1, 1, 0, 0, 1], 2, [0, 2, 1, 2, 3], 1⟩,
  ⟨4, [0, 0, 0, 1, 3], [1, 1, 1, 0, 1], 3, [2, 3, 4, 0, 5], 0⟩,
  ⟨4, [0, 0, 0, 1, 3], [1, 1, 1, 1, 0], 4, [2, 3, 4, 3, 6], 0⟩,
  ⟨4, [0, 0, 1, 1, 2], [1, 1, 0, 1, 1], 3, [1, 4, 1, 3, 5], 0⟩,
  ⟨4, [0, 1, 1, 1, 1], [1, 0, 1, 1, 1], 3, [0, 2, 3, 4, 5], 0⟩,
  ⟨5, [0, 0, 1, 1, 3], [1, 1, 0, 1, 2], 4, [1, 5, 2, 4, 10], 0⟩,
  ⟨5, [0, 0, 1, 2, 2], [1, 1, 0, 1, 2], 3, [1, 5, 1, 4, 6], 0⟩,
  ⟨5, [0, 0, 1, 1, 3], [1, 1, 1, 2, 0], 4, [1, 5, 2, 4, 10], 0⟩,
  ⟨5, [0, 0, 1, 2, 2], [1, 1, 2, 0, 1], 4, [1, 5, 6, 4, 6], 0⟩,
  ⟨5, [0, 0, 1, 1, 3], [1, 2, 0, 1, 1], 4, [2, 6, 1, 7, 6], 0⟩,
  ⟨5, [0, 0, 1, 1, 3], [1, 2, 0, 2, 0], 7, [4, 8, 4, 9, 12], 0⟩,
  ⟨5, [0, 0, 1, 2, 2], [1, 2, 0, 0, 2], 7, [4, 8, 4, 8, 13], 0⟩,
  ⟨5, [0, 0, 1, 2, 2], [1, 2, 1, 0, 1], 4, [2, 6, 3, 5, 6], 0⟩,
  ⟨5, [0, 0, 1, 1, 3], [1, 3, 0, 1, 0], 7, [4, 12, 4, 5, 12], 0⟩,
  ⟨5, [0, 1, 1, 1, 2], [1, 0, 1, 2, 1], 3, [1, 5, 2, 4, 5], 0⟩,
  ⟨5, [0, 1, 1, 1, 2], [1, 1, 1, 2, 0], 5, [2, 4, 8, 7, 6], 0⟩,
  ⟨6, [0, 1, 1, 1, 3], [1, 0, 1, 2, 2], 5, [2, 6, 5, 6, 13], 0⟩,
  ⟨6, [0, 1, 1, 1, 3], [1, 0, 1, 3, 1], 4, [2, 2, 3, 9, 10], 0⟩
]
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem all_witnesses : cases.all good = true := by decide
#print axioms all_witnesses
end DefectThreeProfiles57
