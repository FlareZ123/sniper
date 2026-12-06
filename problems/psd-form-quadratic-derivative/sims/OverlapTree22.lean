import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

/- Integer certificate for the 30-coordinate overlapping tree moment.
   Each signed transfer costs 15*|T|/200000000 at its singleton center. -/
def children : List (Nat × Nat) := [(0,1),(2,3),(4,5),(6,7),(8,9),(10,11),(12,13),(14,15),(16,17),(18,19),(20,21),(22,23),(24,25),(26,27)]
def masks : Array Nat := children.foldl (fun a (u,v) => a.push (a[u]! ||| a[v]!)) ((List.range 16).map (fun i => 2^i)).toArray
def pairId (c : Nat) := 16+c/2
def quarterId (c : Nat) := 24+(c/4 ^^^ 1)
def halfId (c : Nat) := 28+(c/8 ^^^ 1)
def popcount (a : Nat) : Nat := ((List.range 16).filter (fun i => a.testBit i)).length
def testOK (c : Nat) : Bool :=
  let p := masks[pairId c]!
  let u := masks[quarterId c]!
  let v := masks[halfId c]!
  p.testBit c && popcount p == 2 && popcount u == 4 && popcount v == 8 && (p &&& u)==0 && (p &&& v)==0 && (u &&& v)==0

theorem tree_valid : (children.all fun (u,v) => (masks[u]! &&& masks[v]!) == 0) = true := by decide
theorem tests_valid : ((List.range 16).all testOK) = true := by decide
theorem masks_proper : (masks.toList.all fun a => a > 0 && a < 65535) = true := by decide
-- Direct differentiation evaluated at the overlap moment.
theorem center_load : 2*(78^2+42^2+12*73^2)+20*36*78+8*36^2 = (210120 : Int) := by decide
theorem pair_load : 4*42*78+8*42^2 = (27216 : Int) := by decide
theorem outside_load : 4*(-73)*78 = (-22776 : Int) := by decide
def inc (a : Array Int) (i : Nat) (v : Int) : Array Int := a.set! i (a[i]! + v)
def initial : Array Int := (List.range 16).foldl (fun a c => inc (inc (inc (inc a c 210120) (pairId c) 27216) (quarterId c) (-22776)) (halfId c) (-22776)) (Array.replicate 30 0)
def projected (a : Nat) : Int := (List.range 30).foldl (fun s j => if masks[j]!.testBit a then s+initial[j]! else s) 0
theorem projected_negative : ((List.range 16).all fun a => projected a == -8760) = true := by decide
def center (j : Nat) : Nat := ((List.range 16).find? fun i => !(masks[j]!.testBit i)).getD 16
def step (s : Array Int × Array Int × Bool) (j : Nat) : Array Int × Array Int × Bool :=
  let (a,c,ok) := s
  let (u,v) := children[j-16]!
  let k := center j
  let t := -a[j]! - 1
  let b := inc (inc (a.set! j (-1)) u (-t)) v (-t)
  (b, inc c k (15*(Int.ofNat t.natAbs)), ok && k < 16 && !(masks[j]!.testBit k))
def final : Array Int × Array Int × Bool := ((List.range 14).map (·+16)).reverse.foldl step (initial,Array.replicate 30 0,true)
theorem transfers_valid : final.2.2 = true := by decide
theorem final_loads_negative : ((List.range 30).all fun i => final.1[i]! * 200000000 + final.2.1[i]! < 0) = true := by decide
#print axioms tree_valid
#print axioms tests_valid
#print axioms masks_proper
#print axioms center_load
#print axioms pair_load
#print axioms outside_load
#print axioms projected_negative
#print axioms transfers_valid
#print axioms final_loads_negative
