import Std

namespace StrictSurface13

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def d : Nat := 7
def vertices : List Nat := List.range d
def has (m i : Nat) : Bool := Nat.testBit m i
def edgeIn (m i : Nat) : Bool := has m i && has m ((i+1)%d)
def run3 (m i : Nat) : Bool := edgeIn m i && has m ((i+2)%d)
def emask (m : Nat) : Nat := vertices.foldl (fun a i => if edgeIn m i then a+2^i else a) 0
def repMasks : List Nat := (List.range 128).filter (fun m => emask m != 0 && !vertices.any (run3 m))
def card (m : Nat) : Nat := (vertices.filter (has m)).length
def overlap (m n : Nat) : Nat := (vertices.filter (fun i => has m i && has n i)).length
def consecutive (e f : Nat) : Bool := vertices.any (fun i => has e i && (has f ((i+d-1)%d) || has f ((i+1)%d)))
def disjoint (m n : Nat) : Bool := overlap m n == 0
def triMasks : List Nat := (List.range 128).filter (fun m => card m == 3 && emask m == 0)
def compatible (m : Nat) (chosen : List Nat) : Bool := chosen.all (fun n => !(consecutive (emask m) (emask n)) || overlap m n >= 2)

def covers (fuel covered : Nat) (chosen : List Nat) : List (List Nat) :=
  if covered == 127 then [chosen] else
  match fuel with
  | 0 => []
  | fuel+1 =>
    match vertices.find? (fun i => !has covered i) with
    | none => []
    | some i => repMasks.flatMap (fun m =>
      let e := emask m
      if has e i && disjoint e covered && compatible m chosen then
        covers fuel (covered+e) (m::chosen)
      else [])

def missing (chosen : List Nat) : List Nat := triMasks.filter (fun t => !chosen.any (fun m => overlap t m == 3))
def isEnd (m i : Nat) : Bool := edgeIn m i || edgeIn m ((i+d-1)%d)
def forcedDegree (allMasks : List Nat) (m i : Nat) : Nat :=
  (allMasks.filter (fun n => n != m && has n i && overlap n m < 2)).length

def badCover (chosen : List Nat) : Bool :=
  let allMasks := chosen ++ missing chosen
  vertices.any (fun i => chosen.any (fun m => has m i && isEnd m i && forcedDegree allMasks m i > 1))

def allCovers : List (List Nat) := covers 7 0 []

-- The exact finite claims used by the graph-to-mask reduction.
theorem rep_count : repMasks.length = 42 := by decide
theorem triple_count : triMasks.length = 7 := by decide
theorem cover_count : allCovers.length = 14 := by decide
theorem all_covers_obstructed : allCovers.all badCover = true := by decide

#print axioms rep_count
#print axioms triple_count
#print axioms cover_count
#print axioms all_covers_obstructed

end StrictSurface13
