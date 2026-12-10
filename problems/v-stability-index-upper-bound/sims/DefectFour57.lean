import Std
namespace DefectFour57
abbrev V3 := Int × Int × Int
def sub3 (a b : V3) : V3 := (a.1-b.1,a.2.1-b.2.1,a.2.2-b.2.2)
def det3 (a b c : V3) : Int :=
  a.1*(b.2.1*c.2.2-b.2.2*c.2.1) - a.2.1*(b.1*c.2.2-b.2.2*c.1) + a.2.2*(b.1*c.2.1-b.2.1*c.1)
theorem extreme_cycle_sharp :
  (det3 (sub3 (1,-4,0) (-4,0,0)) (sub3 (0,1,-4) (-4,0,0)) (sub3 (0,0,1) (-4,0,0))).natAbs = 85 := by decide
#print axioms extreme_cycle_sharp
abbrev Row := List Int
def row6 (i j : Nat) : Row := (List.range 6).map fun l =>
  if l == i then 1 else -(if l == (i+1)%6 || l == (i+5)%6 then 0 else 1) - (if l == j then 1 else 0)
def opts6 (i : Nat) : List Row := (List.range 6).filterMap fun j => if i != j then some (row6 i j) else none
def triples (n : Nat) : List (Nat × Nat × Nat) := (List.range n).flatMap fun i =>
  (List.range n).flatMap fun j => (List.range n).filterMap fun k => if i < j && j < k then some (i,j,k) else none
def restrict3 (a : Row) (ijk : Nat × Nat × Nat) : V3 := (a[ijk.1]!,a[ijk.2.1]!,a[ijk.2.2]!)
def findPivot (n : Nat) (a b c : Row) := (triples n).find? fun ijk =>
  det3 (restrict3 a ijk) (restrict3 b ijk) (restrict3 c ijk) != 0
def rowInSpan (n : Nat) (a b c : Row) (ijk : Nat × Nat × Nat) (r : Row) : Bool :=
  let A := restrict3 a ijk
  let B := restrict3 b ijk
  let C := restrict3 c ijk
  let R := restrict3 r ijk
  let D := det3 A B C
  let da := det3 R B C
  let db := det3 A R C
  let dc := det3 A B R
  (List.range n).all fun j => D*r[j]! == da*a[j]!+db*b[j]!+dc*c[j]!
def noCompletion (n : Nat) (opts : Nat → List Row) (a b c : Row) : Bool :=
  match findPivot n a b c with
  | none => false
  | some ijk => (List.range (n-3)).any fun j => !(opts (j+3)).any (rowInSpan n a b c ijk)
def impossible (n : Nat) (opts : Nat → List Row) : Bool :=
  (opts 0).all fun a => (opts 1).all fun b => (opts 2).all fun c => noCompletion n opts a b c
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem rank_three_six_four : impossible 6 opts6 = true := by decide
#print axioms rank_three_six_four
end DefectFour57
