import Std
namespace MinDArm90
abbrev Req := Nat × Nat -- one and zero masks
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
def cost (x y : Nat) : Nat := 10-pop x + (10-pop (x ||| y))
def firstReq (x : Nat) : Req := pairs.foldl (fun r p =>
  let (i,j) := p
  if E x i && F x j then
    setReq (setReq r i (adjacent i j)) (j+5) (!adjacent i j)
  else r) (0,0)

-- Third column: each nonadditive rectangle forces one long block and
-- one short block, with full start sum at the lower of the two offsets.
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

def firsts : List Nat := masks.filter fun x => 10-pop x <= 6 && consistent (firstReq x)
def seconds (x : Nat) : List Nat := masks.filter fun y =>
  satisfies (firstReq x) y && cost x y <= 6

def verify (x : Nat) : Bool := (seconds x).all fun y => !thirdPossible x y
#eval firsts.length
#eval (firsts.flatMap fun x => (seconds x).map fun y => (x,y)).length
#eval firsts.all verify
#eval firsts
def firstTable : List Nat := [15,23,27,29,30,31,45,51,71,90,99,142,149,165,198,226,267,284,297,330,360,396,417,452,480,534,537,561,594,609,660,676,720,736,792,816,834,864,904,928,960,992]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem firsts_complete : firsts = firstTable := by decide
#print axioms firsts_complete
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded15 : verify 15 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded23 : verify 23 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded27 : verify 27 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded29 : verify 29 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded30 : verify 30 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded31 : verify 31 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded45 : verify 45 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded51 : verify 51 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded71 : verify 71 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded90 : verify 90 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded99 : verify 99 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded142 : verify 142 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded149 : verify 149 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded165 : verify 165 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded198 : verify 198 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded226 : verify 226 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded267 : verify 267 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded284 : verify 284 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded297 : verify 297 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded330 : verify 330 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded360 : verify 360 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded396 : verify 396 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded417 : verify 417 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded452 : verify 452 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded480 : verify 480 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded534 : verify 534 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded537 : verify 537 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded561 : verify 561 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded594 : verify 594 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded609 : verify 609 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded660 : verify 660 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded676 : verify 676 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded720 : verify 720 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded736 : verify 736 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded792 : verify 792 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded816 : verify 816 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded834 : verify 834 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded864 : verify 864 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded904 : verify 904 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded928 : verify 928 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded960 : verify 960 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem excluded992 : verify 992 = true := by decide
theorem allExcluded : firsts.all verify = true := by
  rw [firsts_complete]
  simp [firstTable, excluded15, excluded23, excluded27, excluded29, excluded30, excluded31, excluded45, excluded51, excluded71, excluded90, excluded99, excluded142, excluded149, excluded165, excluded198, excluded226, excluded267, excluded284, excluded297, excluded330, excluded360, excluded396, excluded417, excluded452, excluded480, excluded534, excluded537, excluded561, excluded594, excluded609, excluded660, excluded676, excluded720, excluded736, excluded792, excluded816, excluded834, excluded864, excluded904, excluded928, excluded960, excluded992]
#print axioms allExcluded
end MinDArm90
