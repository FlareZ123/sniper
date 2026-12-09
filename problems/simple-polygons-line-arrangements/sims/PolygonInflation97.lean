import Std

/- Finite arithmetic certificates for the four inflation patches and seeds.
   No geometry is formalized here; the geometric inflation lemma is in the manuscripts.
   All theorems below use kernel reduction (decide), not native_decide or added axioms. -/

namespace PolygonInflation

abbrev Vertex := Nat × Nat
abbrev Edge := Vertex × Vertex

def key (i j : Nat) : Vertex := (min i j, max i j)
def edge (u v : Vertex) : Edge := if u.1 < v.1 || (u.1 == v.1 && u.2 ≤ v.2) then (u,v) else (v,u)

def pairs : List α → List (α × α)
  | a :: b :: xs => (a,b) :: pairs xs
  | _ => []

def consecutive : List α → List (α × α)
  | a :: b :: xs => (a,b) :: consecutive (b :: xs)
  | _ => []

def allDistinct [BEq α] : List α → Bool
  | [] => true
  | x :: xs => !(xs.contains x) && allDistinct xs

def idx [BEq α] (x : α) : List α → Nat
  | [] => 0
  | y :: ys => if x == y then 0 else 1 + idx x ys

def crossing (bs : List Int) (t i j : Nat) : Int × Int :=
  if j == t then (0,1)
  else if i > j then (bs[j]! - bs[i]!, Int.ofNat (i-j))
  else (bs[i]! - bs[j]!, Int.ofNat (j-i))

def before (bs : List Int) (t i j k : Nat) : Bool :=
  if i == t then bs[j]! < bs[k]!
  else
    let a := crossing bs t i j
    let b := crossing bs t i k
    a.1*b.2 < b.1*a.2

def rowsOK (bs : List Int) (vertical : Bool) (rows : List (List Nat)) : Bool :=
  let t := bs.length
  let n := t + if vertical then 1 else 0
  rows.length == n &&
  (List.range n).all (fun i =>
    let row := rows[i]!
    row.length == n-1 &&
    allDistinct row &&
    row.all (fun j => j < n && j != i) &&
    (consecutive row).all (fun p => before bs t i p.1 p.2))

def kept (row : List Nat) (mate : Option Nat) : List Nat :=
  row.filter (fun j => some j != mate)

def extEdges (t r e : Nat) : List Edge :=
  (pairs ((List.range t).filter (· != e))).map (fun p => edge (key p.1 r) (key p.2 r))

def allEdges (t eb : Nat) (rows : List (List Nat)) (mates : List (Option Nat)) : List Edge :=
  extEdges t (t+1) 0 ++ extEdges t (t+2) eb ++
  (List.range rows.length).flatMap (fun i =>
    let vs := (kept rows[i]! mates[i]!).map (key i)
    let vs := if i == t then vs else [key i (t+1)] ++ vs ++ [key i (t+2)]
    (pairs vs).map (fun p => edge p.1 p.2))

def pathOK (t eb : Nat) (rows : List (List Nat)) (mates : List (Option Nat)) (path : List Vertex) : Bool :=
  let es := allEdges t eb rows mates
  let ps := (consecutive path).map (fun p => edge p.1 p.2)
  path.head? == some (key 0 (t+1)) &&
  path.getLast? == some (key eb (t+2)) &&
  allDistinct path && allDistinct es && es.length == ps.length &&
  ps.all es.contains

def extPartner (t e i : Nat) : Nat :=
  let row := (List.range t).filter (· != e)
  let p := idx i row
  row[if p%2 == 0 then p+1 else p-1]!

def signs (t eb mark : Nat) (rows : List (List Nat)) (mates : List (Option Nat)) : List Bool :=
  let left := mark == 0 || extPartner t 0 mark < mark
  let right := if mark == eb then eb == t-1 else extPartner t eb mark > mark
  let mids := (kept rows[mark]! mates[mark]!).map (fun j =>
    let pos := idx mark (kept rows[j]! mates[j]!) + (if j == t then 0 else 1)
    (j == t || j > mark) == (pos%2 == 0))
  [left] ++ mids ++ [right]

def badPairs (ss : List Bool) : List Nat :=
  ((pairs ss).zipIdx).filterMap (fun (p,i) => if p.1 == p.2 then some i else none)

def omittedPosition (t i j : Nat) (rows : List (List Nat)) : Nat :=
  idx j rows[i]! + if i == t then 0 else 1

def omitOK (t : Nat) (rows : List (List Nat)) (mates : List (Option Nat)) : Bool :=
  mates.length == rows.length &&
  (List.range rows.length).all (fun i =>
    match mates[i]! with
    | none => true
    | some j => j != i && j < rows.length && mates[j]! == some i &&
      !(omittedPosition t i j rows % 2 == 1 && omittedPosition t j i rows % 2 == 1))

def odd3B : List Int := [-4, 3, 1]
def odd3Rows : List (List Nat) := [[1, 2], [0, 2], [0, 1]]
def odd3Mates : List (Option Nat) := [none, none, none]
def odd3Path : List Vertex := [(0, 4), (0, 1), (1, 4), (2, 4), (0, 2), (0, 5), (1, 5), (1, 2), (2, 5)]
theorem odd3_certificate :
    rowsOK odd3B false odd3Rows = true ∧
    omitOK 3 odd3Rows odd3Mates = true ∧
    pathOK 3 2 odd3Rows odd3Mates odd3Path = true ∧
    (badPairs (signs 3 2 0 odd3Rows odd3Mates)).length = 0 ∧
    odd3Path.length = 9 := by decide

def odd7B : List Int := [-2, 1, 2, -4, -9, -5, -3]
def odd7Rows : List (List Nat) := [[1, 2, 6, 5, 3, 4], [0, 2, 6, 5, 3, 4], [0, 1, 6, 5, 4, 3], [6, 5, 0, 1, 4, 2], [5, 6, 0, 1, 3, 2], [4, 6, 3, 0, 1, 2], [4, 5, 3, 0, 1, 2]]
def odd7Mates : List (Option Nat) := [none, none, none, none, none, none, none]
def odd7Path : List Vertex := [(0, 8), (0, 1), (1, 8), (2, 8), (0, 2), (0, 6), (1, 6), (1, 2), (2, 6), (6, 9), (5, 9), (2, 5), (2, 4), (4, 9), (3, 9), (2, 3), (2, 9), (1, 9), (1, 4), (3, 4), (1, 3), (1, 5), (0, 5), (0, 3), (3, 5), (5, 6), (3, 6), (3, 8), (4, 8), (4, 5), (5, 8), (6, 8), (4, 6), (0, 4), (0, 9)]
theorem odd7_certificate :
    rowsOK odd7B false odd7Rows = true ∧
    omitOK 7 odd7Rows odd7Mates = true ∧
    pathOK 7 0 odd7Rows odd7Mates odd7Path = true ∧
    (badPairs (signs 7 0 0 odd7Rows odd7Mates)).length = 1 ∧
    odd7Path.length = 35 := by decide

def even0B : List Int := [-6, 1, -1, 3, -2]
def even0Rows : List (List Nat) := [[1, 3, 2, 4, 5], [0, 3, 5, 4, 2], [3, 0, 5, 4, 1], [2, 0, 1, 5, 4], [0, 5, 2, 1, 3], [0, 4, 2, 1, 3]]
def even0Mates : List (Option Nat) := [some 2, some 3, some 0, some 1, some 5, some 4]
def even0Path : List Vertex := [(0, 6), (0, 1), (1, 6), (2, 6), (2, 3), (3, 6), (4, 6), (0, 4), (0, 3), (3, 5), (1, 5), (1, 4), (2, 4), (2, 5), (0, 5), (0, 7), (1, 7), (1, 2), (2, 7), (3, 7), (3, 4), (4, 7)]
theorem even0_certificate :
    rowsOK even0B true even0Rows = true ∧
    omitOK 5 even0Rows even0Mates = true ∧
    pathOK 5 4 even0Rows even0Mates even0Path = true ∧
    omittedPosition 5 3 1 even0Rows % 2 = 1 ∧
    omittedPosition 5 3 1 even0Rows / 2 = 1 ∧
    badPairs (signs 5 4 3 even0Rows even0Mates) = [1] ∧
    even0Path.length = 22 := by decide

def even1B : List Int := [1, -5, -2, 3, 5]
def even1Rows : List (List Nat) := [[4, 3, 5, 2, 1], [3, 4, 2, 5, 0], [3, 4, 1, 5, 0], [2, 1, 4, 0, 5], [2, 1, 3, 0, 5], [1, 2, 0, 3, 4]]
def even1Mates : List (Option Nat) := [some 2, some 3, some 0, some 1, some 5, some 4]
def even1Path : List Vertex := [(0, 6), (0, 4), (4, 7), (3, 7), (3, 5), (0, 5), (0, 3), (3, 4), (1, 4), (1, 6), (2, 6), (2, 3), (3, 6), (4, 6), (2, 4), (1, 2), (1, 5), (2, 5), (2, 7), (1, 7), (0, 1), (0, 7)]
theorem even1_certificate :
    rowsOK even1B true even1Rows = true ∧
    omitOK 5 even1Rows even1Mates = true ∧
    pathOK 5 0 even1Rows even1Mates even1Path = true ∧
    omittedPosition 5 1 3 even1Rows % 2 = 1 ∧
    omittedPosition 5 1 3 even1Rows / 2 = 0 ∧
    badPairs (signs 5 0 1 even1Rows even1Mates) = [] ∧
    even1Path.length = 22 := by decide

def seedEdges (rows : List (List Nat)) (mates : List (Option Nat)) : List Edge :=
  (List.range rows.length).flatMap (fun i =>
    (pairs ((kept rows[i]! mates[i]!).map (key i))).map (fun p => edge p.1 p.2))

def cycleEdges (path : List Vertex) : List Edge :=
  ((consecutive path).map (fun p => edge p.1 p.2)) ++
    [edge path.getLast! path.head!]

def cyclesOK (rows : List (List Nat)) (mates : List (Option Nat))
    (cycles : List (List Vertex)) : Bool :=
  let es := seedEdges rows mates
  let ps := cycles.flatMap cycleEdges
  allDistinct cycles.flatten && allDistinct es && allDistinct ps &&
    es.length == ps.length && ps.all es.contains

def seedOmitOK (rows : List (List Nat)) (mates : List (Option Nat)) : Bool :=
  mates.length == rows.length &&
  (List.range rows.length).all (fun i =>
    match mates[i]! with
    | none => true
    | some j => j != i && j < rows.length && mates[j]! == some i &&
      !(idx j rows[i]! % 2 == 1 && idx i rows[j]! % 2 == 1))

def seedSigns (mark : Nat) (rows : List (List Nat)) (mates : List (Option Nat)) : List Bool :=
  (kept rows[mark]! mates[mark]!).map (fun j =>
    (j > mark) == (idx mark (kept rows[j]! mates[j]!) % 2 == 0))

def seed3B : List Int := [0, 1, 0]
def seed3Rows : List (List Nat) := [[1, 2], [0, 2], [0, 1]]
def seed3Mates : List (Option Nat) := [none, none, none]
def seed3Cycles : List (List Vertex) := [[(0, 1), (0, 2), (1, 2)]]
theorem seed3_certificate :
    rowsOK seed3B false seed3Rows = true ∧
    seedOmitOK seed3Rows seed3Mates = true ∧
    cyclesOK seed3Rows seed3Mates seed3Cycles = true ∧
    seed3Cycles.map List.length = [3] ∧
    badPairs (seedSigns 0 seed3Rows seed3Mates) = [0] := by decide

def seed7B : List Int := [-2, 7, 0, 3, -8, -7, 0]
def seed7Rows : List (List Nat) := [[1, 3, 2, 6, 5, 4], [0, 6, 3, 5, 4, 2], [3, 0, 6, 5, 4, 1], [2, 0, 6, 1, 5, 4], [6, 5, 0, 2, 1, 3], [6, 4, 0, 2, 1, 3], [5, 4, 0, 2, 3, 1]]
def seed7Mates : List (Option Nat) := [none, none, none, none, none, none, none]
def seed7Cycles : List (List Vertex) := [[(0, 1), (0, 3), (2, 3), (0, 2), (0, 6), (2, 6), (2, 5), (0, 5), (0, 4), (2, 4), (1, 2), (1, 4), (3, 4), (3, 5), (1, 5), (1, 3), (3, 6), (1, 6)], [(4, 6), (4, 5), (5, 6)]]
theorem seed7_certificate :
    rowsOK seed7B false seed7Rows = true ∧
    seedOmitOK seed7Rows seed7Mates = true ∧
    cyclesOK seed7Rows seed7Mates seed7Cycles = true ∧
    seed7Cycles.map List.length = [18, 3] ∧
    badPairs (seedSigns 0 seed7Rows seed7Mates) = [2] ∧
    (seed7Cycles[1]!).all (fun p => p.1 != 0 && p.2 != 0) = true := by decide

def seed4B : List Int := [-6, 3, -10, 6]
def seed4Rows : List (List Nat) := [[1, 3, 2], [0, 3, 2], [3, 0, 1], [2, 0, 1]]
def seed4Mates : List (Option Nat) := [some 2, some 3, some 0, some 1]
def seed4Cycles : List (List Vertex) := [[(0, 1), (0, 3), (2, 3), (1, 2)]]
theorem seed4_certificate :
    rowsOK seed4B false seed4Rows = true ∧
    seedOmitOK seed4Rows seed4Mates = true ∧
    cyclesOK seed4Rows seed4Mates seed4Cycles = true ∧
    seed4Cycles.map List.length = [4] ∧
    badPairs (seedSigns 1 seed4Rows seed4Mates) = [0] ∧
    idx 3 seed4Rows[1]! % 2 = 1 ∧
    idx 3 seed4Rows[1]! / 2 = 0 := by decide

def seed6B : List Int := [9, 3, -5, -2, 7, 5]
def seed6Rows : List (List Nat) := [[4, 5, 3, 1, 2], [4, 5, 3, 0, 2], [4, 5, 3, 0, 1], [4, 5, 2, 1, 0], [3, 2, 1, 0, 5], [3, 2, 1, 0, 4]]
def seed6Mates : List (Option Nat) := [some 4, some 2, some 1, some 5, some 0, some 3]
def seed6Cycles : List (List Vertex) := [[(0, 5), (0, 3), (1, 3), (0, 1), (0, 2), (2, 3), (3, 4), (2, 4), (2, 5), (1, 5), (1, 4), (4, 5)]]
theorem seed6_certificate :
    rowsOK seed6B false seed6Rows = true ∧
    seedOmitOK seed6Rows seed6Mates = true ∧
    cyclesOK seed6Rows seed6Mates seed6Cycles = true ∧
    seed6Cycles.map List.length = [12] ∧
    badPairs (seedSigns 3 seed6Rows seed6Mates) = [] ∧
    idx 5 seed6Rows[3]! % 2 = 1 ∧
    idx 5 seed6Rows[3]! / 2 = 0 := by decide

end PolygonInflation

#print axioms PolygonInflation.odd3_certificate
#print axioms PolygonInflation.odd7_certificate
#print axioms PolygonInflation.even0_certificate
#print axioms PolygonInflation.even1_certificate
#print axioms PolygonInflation.seed3_certificate
#print axioms PolygonInflation.seed7_certificate
#print axioms PolygonInflation.seed4_certificate
#print axioms PolygonInflation.seed6_certificate
