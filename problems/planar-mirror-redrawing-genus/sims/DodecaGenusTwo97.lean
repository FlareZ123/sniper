import Std
namespace DodecaGenusTwo97

def rot : List (List Nat) := [
 [1,10,19], [0,2,8], [1,3,6], [2,19,4], [3,17,5],
 [4,15,6], [5,7,2], [6,14,8], [7,9,1], [8,13,10],
 [9,11,0], [10,12,18], [11,13,16], [12,9,14], [13,7,15],
 [14,5,16], [15,17,12], [16,4,18], [17,19,11], [18,3,0]]
def src (d : Nat) : Nat := d / 3
def dst (d : Nat) : Nat := rot[src d]![d%3]!
def dart (u v : Nat) : Nat := 3*u + rot[u]!.idxOf v
def bit (m v : Nat) : Nat := (m / 2^v) % 2
def next (m : Nat) (del : List Nat) (d : Nat) : Nat :=
  let u := src d; let v := dst d
  let j := rot[v]!.idxOf u
  let t := if bit m v == 0 then 2 else 1
  let c := 3*v + (j+t)%3
  if del.contains c then 3*v + (j+2*t)%3 else c

def orbit (m : Nat) (del : List Nat) (start : Nat) : Nat → Nat → List Nat
  | 0, _ => []
  | fuel+1, d => let z := next m del d
                 d :: if z == start then [] else orbit m del start fuel z

def boundaries (m : Nat) (del : List Nat) : List (List Nat) :=
  ((List.range 60).filter (fun d => !del.contains d)).foldl
    (fun acc d => if acc.any (fun c => c.contains d) then acc
       else acc ++ [orbit m del d 60 d]) []
def fid (fs : List (List Nat)) (d : Nat) : Nat :=
  ((fs.find? (fun c => c.contains d)).getD []).head!

abbrev Q := Nat × List Nat
abbrev State := Nat × List Q

def fillDisks (m : Nat) (special : List Q) : List Q :=
  let used := special.flatMap Prod.snd
  special ++ ((boundaries m []).map List.head!).filterMap
    (fun f => if used.contains f then none else some (0,[f]))

def state (m : Nat) (special : List Q) : State := (m,fillDisks m special)

def states : List State := [
 state 0 [(2,[0])],
 state 0 [(1,[0,2])],
 state 1 [(1,[0])],
 state 3 [(0,[0,2])],
 state 7 [],
 state 524303 [],
 state 524319 [],
 state 524415 [],
 state 524799 [],
 state 526335 [],
 state 790527 [],
 state 802815 [],
 state 851967 [(0,[14,23])],
 state 1048575 [(0,[11,38]),(0,[14,23])]]
def edges : List (Nat × Nat) := [(0,1),(0,10),(1,2),(2,3),(3,19),(4,17),(5,6),
 (7,8),(9,10),(11,18),(12,13),(14,15),(16,17)]

def valid (s : State) : Bool :=
 let fs := boundaries s.1 []
 let labels := s.2.flatMap Prod.snd
 let d := fs.flatten
 let k := s.2.foldl (fun t q => t + q.1 + q.2.length - 1) 0
 d.length == 60 && d.eraseDups.length == 60 && fs.length ≤ 12 &&
 labels.length == fs.length && labels.eraseDups.length == fs.length &&
 labels.all (fun f => (fs.map List.head!).contains f) &&
 s.2.all (fun q => !q.2.isEmpty) && 12 - fs.length + 2*k == 4

def remap (old new : List (List Nat)) (bs : List Nat) : List Nat :=
 (new.filter (fun c => c.any (fun d => bs.contains (fid old d)))).map List.head!

def delQ (s : State) (e : Nat × Nat) : List Q :=
  let u := e.1; let v := e.2
  let a := dart u v; let b := dart v u
  let old := boundaries s.1 []; let new := boundaries s.1 [a,b]
  let x := fid old a; let y := fid old b
  let qa := (s.2.find? (fun q => q.2.contains x)).getD (0,[])
  let qb := (s.2.find? (fun q => q.2.contains y)).getD (0,[])
  let rest := s.2.filterMap (fun q => if q == qa || q == qb then none
                             else some (q.1,remap old new q.2))
  let merged := if qa == qb then (qa.1 + (if x == y then 0 else 1), remap old new qa.2)
                else (qa.1+qb.1,remap old new (qa.2++qb.2))
  merged :: rest

def sameSet (a b : List Nat) : Bool := a.length == b.length && a.all (fun x => b.contains x)
def sameQs (a b : List Q) : Bool := a.length == b.length &&
  a.all (fun q => b.any (fun r => q.1 == r.1 && sameSet q.2 r.2))
def stepOK (s t : State) (e : Nat × Nat) : Bool :=
  rot[e.1]!.contains e.2 &&
  (List.range 20).all (fun v => v == e.1 || v == e.2 || bit s.1 v == bit t.1 v) &&
  sameQs (delQ s e) (delQ t e)

def stepAt (i : Nat) : Bool := stepOK states[i]! states[i+1]! edges[i]!

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem valid_states : states.all valid = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem endpoints : states.head!.1 = 0 ∧ states.getLast!.1 = 2^20-1 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem step0 : stepAt 0 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem step1 : stepAt 1 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem step2 : stepAt 2 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem step3 : stepAt 3 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem step4 : stepAt 4 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem step5 : stepAt 5 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem step6 : stepAt 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem step7 : stepAt 7 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem step8 : stepAt 8 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem step9 : stepAt 9 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem step10 : stepAt 10 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem step11 : stepAt 11 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem step12 : stepAt 12 = true := by decide
#print axioms valid_states
#print axioms endpoints
#print axioms step0
#print axioms step1
#print axioms step2
#print axioms step3
#print axioms step4
#print axioms step5
#print axioms step6
#print axioms step7
#print axioms step8
#print axioms step9
#print axioms step10
#print axioms step11
#print axioms step12
end DodecaGenusTwo97
