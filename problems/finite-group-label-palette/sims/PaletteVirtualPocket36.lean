import PaletteGenuineOverlap36

namespace PaletteVirtualPocket36
open PaletteGenuineOverlap36

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def g : State := group 2 2 1 false
def pn : State := plus pos neg
def pg : State := plus pos g
def ng : State := plus neg g
def bad : State := plus g g

def bad44 (s : State) : Bool := s.a==4 && s.b==4 && s.reg && !s.odd &&
  possibleTotal s.m 0 && (s.m.testBit 0 || s.m.testBit 4 || s.m.testBit 32 || s.m.testBit 36) && !s.m.testBit 36

def pairOf (s t x y : State) : Bool := (s==x && t==y) || (s==y && t==x)

def pred44 (s t : State) : Bool :=
  let u := plus s t
  if u==bad then pairOf s t g g || pairOf s t pn g || pairOf s t pg neg || pairOf s t ng pos
  else if u==pn then pairOf s t pos neg
  else if u==pg then pairOf s t pos g
  else if u==ng then pairOf s t neg g
  else if u==pos || u==neg || u==g then s==zero && t==u
  else true

def baseStates : List State := states.filter (fun s => !s.odd)

theorem base_count : baseStates.length=84 := by decide
theorem exact_bad44 : states.filter bad44=[bad] := by decide
theorem bad_mask : bad.m=19140302715748369 := by decide
theorem pred_block_0 : ((baseStates.drop 0).take 14).all (fun s => regular.all (pred44 s)) = true := by decide
theorem pred_block_1 : ((baseStates.drop 14).take 14).all (fun s => regular.all (pred44 s)) = true := by decide
theorem pred_block_2 : ((baseStates.drop 28).take 14).all (fun s => regular.all (pred44 s)) = true := by decide
theorem pred_block_3 : ((baseStates.drop 42).take 14).all (fun s => regular.all (pred44 s)) = true := by decide
theorem pred_block_4 : ((baseStates.drop 56).take 14).all (fun s => regular.all (pred44 s)) = true := by decide
theorem pred_block_5 : ((baseStates.drop 70).take 14).all (fun s => regular.all (pred44 s)) = true := by decide

def spin (b : Bool) : Int := if b then 1 else -1
def signs : List Bool := [false,true]

def sharedCore (S sv a b c d : Bool) : Bool :=
  let p:=spin S; let q:=spin sv
  let A:=spin a; let B:=spin b; let C:=spin c; let D:=spin d
  if A*B*C*D != p then true else
    signs.any fun x => signs.any fun y => signs.any fun r => signs.any fun s =>
      let X:=spin x; let Y:=spin y; let P:=spin r+spin s
      X+Y+C+D==0 && q*X+A+P==0 && p*q*Y+B+p*P==0

def repeatedCore (S sv a b c d : Bool) : Bool :=
  let p:=spin S; let q:=spin sv
  let A:=spin a; let B:=spin b; let C:=spin c; let D:=spin d
  if A*B*C*D != -1 then true else
    signs.any fun x => signs.any fun y => signs.any fun r => signs.any fun s =>
      let X:=spin x; let Y:=spin y; let P:=spin r+spin s
      X+Y+C+D==0 && q*(X-Y)+P==0 && (p*P+A+B)%4==0

theorem shared_core : signs.all (fun S => signs.all (fun sv => signs.all (fun a =>
    signs.all (fun b => signs.all (fun c => signs.all (sharedCore S sv a b c)))))) = true := by decide

theorem repeated_core : signs.all (fun S => signs.all (fun sv => signs.all (fun a =>
    signs.all (fun b => signs.all (fun c => signs.all (repeatedCore S sv a b c)))))) = true := by decide

theorem split_pin (s M other mixed : Bool) :
    let x := spin s*spin M
    let r := (if mixed then 3*x else -x)-spin other
    r.natAbs<=4 ∧ (r.natAbs=4 ↔ mixed=true ∧ spin other= -x) := by
  cases s <;> cases M <;> cases other <;> cases mixed <;> decide

theorem odd_four_cancellation (t a b : Bool) (h : (2*spin t+spin a+spin b)%4=2) :
    (spin t+spin a).natAbs+(spin t+spin b).natAbs<=2 := by
  cases t <;> cases a <;> cases b <;> simp_all [spin] <;> decide

theorem one_pin_cut (e k d : Nat) (he : e>=2) (hk : k+e<=4)
    (hd : d=2) (hc : d+k>=4) : e=2 ∧ k=2 := by omega

theorem repeat_middle_one (t : Bool) :
    spin t- spin t+spin t+spin t=2*spin t ∧ spin t-(-spin t)=2*spin t := by
  cases t <;> decide

#print axioms exact_bad44
#print axioms bad_mask
#print axioms pred_block_0
#print axioms pred_block_5
#print axioms shared_core
#print axioms repeated_core
#print axioms split_pin
#print axioms odd_four_cancellation
#print axioms one_pin_cut
#print axioms repeat_middle_one
end PaletteVirtualPocket36
