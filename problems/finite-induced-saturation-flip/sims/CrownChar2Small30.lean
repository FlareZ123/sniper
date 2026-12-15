import Std

namespace CrownChar2Small30

/-- Multiplication by z in F2[z]/(z^3+z+1), on the three-bit representatives. -/
def xtime (x : Nat) : Nat := if x < 4 then 2*x else Nat.xor (2*x) 11

def adj (u v : Nat) : Bool :=
  let x := Nat.xor (u/8) (v/8)
  let y := Nat.xor (u%8) (v%8)
  u != v && (x == 0 || y == 0 || y == x || y == xtime x)

def common : List Nat := (List.range 64).filter (fun w => adj 0 w && adj 14 w)

def triples : List (List Nat) := common.flatMap fun i => common.flatMap fun j =>
  (common.filter fun k => i<j && j<k && adj i j && adj i k && adj j k).map fun k => [i,j,k]

def timesSlope (s x : Nat) : Nat := if s==0 then 0 else if s==1 then x else xtime x

def lines : List (List Nat) :=
  ((List.range 8).map fun b => (List.range 8).map fun y => 8*b+y) ++
  ([0,1,2].flatMap fun s => (List.range 8).map fun b =>
    (List.range 8).map fun x => 8*x+Nat.xor (timesSlope s x) b)

/-- Distinct singleton labels on a candidate opposite line. -/
def labels (A L : List Nat) : List Nat :=
  A.filter fun a => L.any fun b => !(A.contains b) && (A.filter (adj b)) == [a]

def maxLabels (C : List Nat) : Nat := (lines.map fun L => (labels (0::14::C) L).length).foldl max 0

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem common_exact : common = [4,6,7,8,9,10,16,30,35,45,54,56] := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem triples_exact : triples = [[4,6,7],[4,16,45],[6,30,54],[7,35,56],
    [8,9,10],[8,16,56],[9,45,54],[10,30,35]] := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem singleton_label_certificate : lines.length = 32 ∧ triples.map maxLabels = [4,4,4,4,4,4,4,4] := by decide

#print axioms common_exact
#print axioms triples_exact
#print axioms singleton_label_certificate

end CrownChar2Small30
