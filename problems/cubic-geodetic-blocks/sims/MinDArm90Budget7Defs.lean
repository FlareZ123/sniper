import Std
namespace MinDArm90Budget7
abbrev Req := Nat × Nat
abbrev Pair := Nat × Nat
def arms : List Nat := List.range 5
def bits : List Nat := List.range 10
def masks : List Nat := List.range 1024
def pairs : List Pair := arms.flatMap fun i => (arms.filter (· != i)).map fun j => (i,j)
def adjacent (i j : Nat) : Bool := (i+1)%5==j || (i+4)%5==j
def E (x i : Nat) : Bool := x.testBit i
def F (x i : Nat) : Bool := x.testBit (i+5)
def setReq (r : Req) (i : Nat) (v : Bool) : Req :=
  if v then (r.1 ||| (1 <<< i), r.2) else (r.1, r.2 ||| (1 <<< i))
def consistent (r : Req) : Bool := (r.1 &&& r.2)==0
def satisfies (r : Req) (y : Nat) : Bool := (r.1 &&& y)==r.1 && (r.2 &&& y)==0
def pop (x : Nat) : Nat := bits.countP (x.testBit ·)
def cost (x y : Nat) : Nat := 10-pop x + 10-pop (x ||| y)
def firstReq (x : Nat) : Req := pairs.foldl (fun r p =>
  let (i,j) := p
  if E x i && F x j then
    setReq (setReq r i (adjacent i j)) (j+5) (!adjacent i j)
  else r) (0,0)
def eqReq (x y : Nat) (r : Req) (p : Pair) : Option Req :=
  let (i,j) := p
  if !(E y i && F y j) then some r
  else if adjacent i j then
    if E x i then none
    else some (setReq (setReq r i (!F x j)) (j+5) false)
  else if F x j then none
  else some (setReq (setReq r i false) (j+5) (!E x i))
def shiftReq (x y : Nat) (r : Req) (p : Pair) : Option Req :=
  let (i,j) := p
  if adjacent i j then
    if E y i && F x j then
      if E x i == F y j then none else some (setReq r i false)
    else some r
  else if E x i && F y j then
    if E y i == F x j then none else some (setReq r (j+5) false)
  else some r
def thirdPossible (x y : Nat) : Bool :=
  let r := pairs.foldl (fun o p => o.bind (fun r => eqReq x y r p)) (some (0,x &&& y))
  let r' := pairs.foldl (fun o p => o.bind (fun r => shiftReq x y r p)) r
  match r' with
  | none => false
  | some r => consistent r
def firsts : List Nat := masks.filter fun x => 10-pop x <= 7 && consistent (firstReq x)
def seconds (x : Nat) : List Nat := masks.filter fun y =>
  satisfies (firstReq x) y && cost x y <= 7
def verify (x : Nat) : Bool := (seconds x).all fun y => !thirdPossible x y
end MinDArm90Budget7
