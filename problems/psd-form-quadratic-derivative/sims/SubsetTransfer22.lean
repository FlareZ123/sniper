import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

/- Integer certificate for the unperturbed 33-coordinate load transfer.
   Load unit = 1/300000; the additional center costs have unit
   1/(300000*200000000). No native_decide or extra axioms. -/
def children : List (Nat × Nat) := [(0,1),(2,3),(4,5),(6,7),(8,9),(10,11),(12,13),(14,15),(17,18),(25,19),(20,21),(22,23),(24,16),(26,27),(28,29),(27,31)]
def masks : Array Nat := children.foldl (fun a (u,v) => a.push (a[u]! ||| a[v]!)) ((List.range 17).map (fun i => 2^i)).toArray
def groupId (i : Nat) : Nat := if i < 16 then 17+i/2 else 16
def queries : Array (List Nat) := #[[32,19,18],[32,19,17],[32,25],[31,26,21],[31,26,20],[30,29,23],[30,29,22],[30,28,16],[30,28,24]]
def parts (i : Nat) : List Nat := queries[if i < 16 then i/2 else 8]!
def disjointCover (i : Nat) : Bool :=
  let init := masks[groupId i]!
  let (covered,ok) := (parts i).foldl (fun (s,b) j => (s ||| masks[j]!, b && ((s &&& masks[j]!) == 0))) (init,true)
  ok && covered == 131071 && (parts i).length <= 3

theorem children_disjoint : (children.all fun (u,v) => (masks[u]! &&& masks[v]!) == 0) = true := by decide
theorem query_covers : ((List.range 17).all disjointCover) = true := by decide
theorem masks_proper : (masks.toList.all fun a => a > 0 && a < 131071) = true := by decide
def inc (a : Array Int) (i : Nat) (v : Int) : Array Int := a.set! i (a[i]! + v)
def initial : Array Int := (List.range 17).foldl (fun a i =>
  let a := inc a i (if i < 16 then 18000000 else 18848000)
  (parts i).foldl (fun b j => inc b j (if i < 16 then -1200000 else -1216000)) a) (Array.replicate 33 0)
def center (j : Nat) : Nat := ((List.range 17).find? fun i => !(masks[j]!.testBit i)).getD 17
def step (s : Array Int × Array Int × Bool) (j : Nat) : Array Int × Array Int × Bool :=
  let (a,c,ok) := s
  let (u,v) := children[j-17]!
  let k := center j
  let t := -a[j]! - 3
  let b := inc (inc (a.set! j (-3)) u (-t)) v (-t)
  (b, inc c k (15*t), ok && t > 0 && k < 17 && !(masks[j]!.testBit k))
def final : Array Int × Array Int × Bool := ((List.range 16).map (·+17)).reverse.foldl step (initial,Array.replicate 33 0,true)
theorem transfers_valid : final.2.2 = true := by decide
theorem final_loads_negative : ((List.range 33).all fun i => final.1[i]! * 200000000 + final.2.1[i]! < 0) = true := by decide
#print axioms children_disjoint
#print axioms query_covers
#print axioms masks_proper
#print axioms transfers_valid
#print axioms final_loads_negative
