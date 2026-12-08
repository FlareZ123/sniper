import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

/-- The ten unordered pairs on five vertices, in lexicographic order. -/
def edges : List (Nat × Nat) :=
  [(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,3),(2,4),(3,4)]

def edgeIndex (u v : Nat) : Nat :=
  let a := min u v
  let b := max u v
  a * (9 - a) / 2 + (b - a - 1)

def edgeAt (i : Nat) : Nat × Nat := edges.getD i (0,0)

def permuteMask (mask : Nat) (p : List Nat) : Nat :=
  (List.range 10).foldl (fun out i =>
    if Nat.testBit mask i then
      let e := edgeAt i
      out + 2 ^ (edgeIndex (p.getD e.1 99) (p.getD e.2 99))
    else out) 0

/-- Insert a value in every possible position of a list. -/
def insertions (a : Nat) : List Nat → List (List Nat)
  | [] => [[a]]
  | b::bs => (a::b::bs) :: (insertions a bs).map (fun xs => b::xs)

/-- The standard recursive insertion enumeration of permutations. -/
def permutations : List Nat → List (List Nat)
  | [] => [[]]
  | a::as => (permutations as).flatMap (insertions a)

def allPerms : List (List Nat) := permutations [0,1,2,3,4]

def isPermutation (p : List Nat) : Bool :=
  p.length == 5 && (List.range 5).all (fun v => p.contains v)

def orbit (mask v : Nat) : List Nat :=
  ((allPerms.filter (fun p => permuteMask mask p == mask)).map
    (fun p => p.getD v 99)).eraseDups

def orbitReps (mask : Nat) : List Nat :=
  (List.range 5).filter (fun v => (orbit mask v).foldl Nat.min 99 == v)

/-- P5 is labelled as the path 0-1-2-3-4. -/
def p5Mask : Nat :=
  2 ^ (edgeIndex 0 1) + 2 ^ (edgeIndex 1 2) +
  2 ^ (edgeIndex 2 3) + 2 ^ (edgeIndex 3 4)

def c5Mask : Nat :=
  2 ^ (edgeIndex 0 1) + 2 ^ (edgeIndex 1 2) +
  2 ^ (edgeIndex 2 3) + 2 ^ (edgeIndex 3 4) +
  2 ^ (edgeIndex 4 0)

/-- Triangle 0-1-2, with leaves 3 at 0 and 4 at 1. -/
def bullMask : Nat :=
  2 ^ (edgeIndex 0 1) + 2 ^ (edgeIndex 1 2) + 2 ^ (edgeIndex 2 0) +
  2 ^ (edgeIndex 0 3) + 2 ^ (edgeIndex 1 4)

def coP5Mask : Nat :=
  (List.range 10).foldl (fun m i =>
    if !(Nat.testBit p5Mask i) then m + 2^i else m) 0

theorem allPerms_count : allPerms.length = 120 := by decide

theorem allPerms_are_permutations : allPerms.all isPermutation = true := by decide

theorem allPerms_nodup : allPerms.Nodup := by decide

theorem p5_has_three_vertex_orbits : orbitReps p5Mask = [0,1,2] := by decide

theorem c5_has_one_vertex_orbit : orbitReps c5Mask = [0] := by decide

theorem bull_has_three_vertex_orbits : orbitReps bullMask = [0,2,3] := by decide

theorem complement_p5_has_three_vertex_orbits : orbitReps coP5Mask = [0,1,2] := by decide

theorem p5_orbit0 : orbit p5Mask 0 = [0,4] := by decide

theorem p5_orbit1 : orbit p5Mask 1 = [1,3] := by decide

theorem p5_orbit2 : orbit p5Mask 2 = [2] := by decide

theorem c5_orbit0 : orbit c5Mask 0 = [0,1,2,3,4] := by decide

theorem bull_orbit0 : orbit bullMask 0 = [0,1] := by decide

theorem bull_orbit2 : orbit bullMask 2 = [2] := by decide

theorem bull_orbit3 : orbit bullMask 3 = [3,4] := by decide

theorem coP5_orbit0 : orbit coP5Mask 0 = [0,4] := by decide

theorem coP5_orbit1 : orbit coP5Mask 1 = [1,3] := by decide

theorem coP5_orbit2 : orbit coP5Mask 2 = [2] := by decide
