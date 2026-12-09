import Std

namespace MixedReturn102

def colors : List Nat := [0,1,2]
def f (b : Nat) : Nat := (b+1)%3
def g (b : Nat) : Nat := (b+2)%3
def cnt (w : List Nat) (c : Nat) : Nat := (w.filter (· == c)).length
def unit (a b : Nat) : Bool := (a+1 == b) || (b+1 == a)
def safe (b : Nat) (hi : Bool) (B : Nat) (w : List Nat) : Bool :=
  unit 1 (cnt w (f b)) || (!hi && unit B (cnt w (g b)))
def l3 (b c : Nat) (hi hj : Bool) (B C a z : Nat) : Bool :=
  a != z && colors.any (fun m => safe b hi B [a,m] && safe c hj C [z,m])
def dec2 (b c : Nat) (hi hj : Bool) (B C a z : Nat) : Bool :=
  a != z && colors.any (fun m => safe b hi B [a,z,m] && safe c hj C [a,z,m])

def typHi (t : Nat) : Bool := t == 4
def typRet (t : Nat) : Bool := t == 2 || t == 3
def typDir (t : Nat) : Bool := t == 1 || t == 3

def table : List Nat := [
333012021333, 330021221333, 333012101330, 330012121330, 333021021333, 
303020221333, 301020120333, 303020121330, 301020220330, 303020121333, 
333010201313, 330010221313, 333010101310, 330010121310, 333011021303, 
303010221303, 301010120303, 303010121300, 301010220300, 303010121303, 
333021021333, 330021221333, 333012101330, 330012121330, 333021021333, 
033020201333, 030020221333, 033020101330, 030020121330, 133021020333, 
003021221333, 001012120333, 003012121330, 001021220330, 003012121333, 
033010201303, 030010221303, 033010101300, 030010121300, 033011021313, 
003011221303, 001011210303, 013010121301, 001011220300, 003011221303, 
033021021333, 030021221333, 033012101330, 030012121330, 033021021333, 
333012020233, 330012110233, 333012010230, 330012120230, 333012102033, 
303020110233, 301020212133, 303020120230, 302020120030, 303020112033, 
333010202013, 330010110213, 333010102010, 330010120210, 333010102013, 
303010110203, 301010212103, 303010120200, 301201220100, 303010112003, 
333021020233, 330012110233, 333012102030, 330012120230, 333012102033, 
033020202033, 030020110233, 033020102030, 030020120230, 033020102033, 
003012110233, 001021212133, 003012120230, 002012120030, 003012112033, 
033010202003, 030010110203, 033010102000, 030010120200, 033010102003, 
003011220203, 001011212103, 003011210200, 001211220100, 003011212003, 
033021020233, 030012110233, 033012102030, 030012120230, 033012102033, 
333012021333, 330021221333, 333012121332, 330012121330, 333021021333, 
303020221333, 301020120333, 303020121330, 301020220330, 303020121333, 
333011021303, 330010221313, 333010121312, 330010121310, 333011021303, 
303010221303, 301010120303, 303010121300, 301010220300, 303010121303, 
333021021333, 330021221333, 333012121332, 330012121330, 333021021333
]

def digit (w i : Nat) : Nat := (w / (10^(11-i))) % 10
def dir (w b : Nat) : Nat := digit w b
def portA (w b : Nat) : Nat := digit w (3+2*b)
def portZ (w b : Nat) : Nat := digit w (4+2*b)
def ret (w b : Nat) : List Nat := if digit w (9+b) == 3 then [] else colors.filter (· != digit w (9+b))
def rootWord (w b : Nat) : List Nat :=
  ([dir w b,dir w (g b)].filter (· != 3)) ++ [portA w b,portZ w (g b)] ++ ret w b

def rootOK (ts : List Nat) (w : Nat) : Bool := colors.all fun b =>
  let t := ts[b]!
  let c := f b
  let tc := ts[c]!
  let p := rootWord w b
  let B := cnt p (g b)
  let C := cnt (rootWord w c) (g c)
  let a := portA w b
  let z := portZ w b
  (dir w b < 3) == typDir t && dir w b <= 3 &&
  (digit w (9+b) < 3) == typRet t && digit w (9+b) <= 3 &&
  a < 3 && z < 3 && cnt p (f b) == 1 &&
  (typHi t || B == 0 || B == 2) &&
  l3 b c (typHi t) (typHi tc) B C a z &&
  dec2 b c (typHi t) (typHi tc) B C a z

def rootCheck : Bool := (List.range 125).all fun i =>
  rootOK [i/25,(i/5)%5,i%5] table[i]!

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem root_all : rootCheck = true := by decide

def flags : List Bool := [false,true]
def Bs : List Nat := [0,2]

def defaults : Bool := colors.all fun b => flags.all fun hi => flags.all fun hj =>
  Bs.all fun B => Bs.all fun C => l3 b (f b) hi hj B C b (f b) && dec2 b (f b) hi hj B C b (f b)

def headSwitch : Bool := colors.all fun b => flags.all fun hi => flags.all fun hj =>
  Bs.all fun B => Bs.all fun C => l3 b (f b) hi hj B C b (g b) && dec2 b (f b) hi hj B C b (g b)

def tailSwitch : Bool := colors.all fun b => flags.all fun hj => Bs.all fun C =>
  l3 b (f b) false hj 2 C (g b) (f b) && (hj || dec2 b (f b) false hj 2 C (g b) (f b))

def lowLocal : Bool := colors.all fun b => Bs.all fun B => colors.all fun a =>
  2 <= (colors.filter (fun m => safe b false B [a,m])).length

def highLocal : Bool := colors.all fun b => colors.all fun a =>
  a == f b || 2 <= (colors.filter (fun m => safe b true 0 [a,m])).length

def returns : Bool := colors.all fun b =>
  l3 b b true true 0 0 b (g b) && Bs.all fun B => colors.all fun a => colors.all fun z =>
  a == z || l3 b b false false B B a z

def earCounts : Bool := (List.range 2).all fun hf => (List.range 2).all fun hg =>
  (List.range 2).all fun r =>
  hf+(1-hf) == 1 && ((hg+r+(hg+r)%2 == 0) || (hg+r+(hg+r)%2 == 2))

theorem defaults_ok : defaults = true := by decide
theorem head_switch_ok : headSwitch = true := by decide
theorem tail_switch_ok : tailSwitch = true := by decide
theorem low_local_ok : lowLocal = true := by decide
theorem high_local_ok : highLocal = true := by decide
theorem returns_ok : returns = true := by decide
theorem ear_counts_ok : earCounts = true := by decide

-- A nonbulk count and its comparison do not change under bulk additions.
theorem bulk_add_invariant (w : List Nat) (b c : Nat) (h : b ≠ c) : cnt (b::w) c = cnt w c := by
  have hb : (b == c) = false := beq_eq_false_iff_ne.mpr h
  simp [cnt, List.filter, hb]

#print axioms root_all
#print axioms defaults_ok
#print axioms head_switch_ok
#print axioms tail_switch_ok
#print axioms low_local_ok
#print axioms high_local_ok
#print axioms returns_ok
#print axioms ear_counts_ok
#print axioms bulk_add_invariant

end MixedReturn102
