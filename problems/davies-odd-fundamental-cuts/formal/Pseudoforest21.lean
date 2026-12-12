import Std

namespace Pseudoforest21

abbrev Label := Nat
def labels : List Label := [1,2,3]

def vectors (alphabet : List α) : Nat → List (List α)
  | 0 => [[]]
  | n+1 => alphabet.flatMap fun a => (vectors alphabet n).map (a :: ·)

def cycleOK (c : List Label) : Bool :=
  let pairs := c.zip (c.tail ++ [c.head!])
  let t := pairs.map fun (a,b) => a ^^^ b
  pairs.all (fun (a,b) => a != b) &&
    t[0]! != t[3]! && t[1]! != t[4]! && t[2]! != t[5]!

-- All six BC preferred equalities would three-edge-colour P*.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cycle_obstruction :
    ((vectors labels 6).any cycleOK) = false := by decide

-- A genuine width-three irreducible atom with a preferred cycle disjoint
-- from all parent groups. Groups 0..5 are cycle triples, 6..8 are parent
-- triples, 9 is an auxiliary triple. Ports 1..6 BC, 7..9 A.
def groups : List (List Nat) :=
  [[1,6,7],[1,2,8],[2,3,9],[3,4,7],[4,5,8],[5,6,9],
   [0,4,5],[0,6,7],[0,8,9],[1,2,3]]

def subsets : List Nat → List (List Nat)
  | [] => [[]]
  | x :: xs => let ss := subsets xs; ss ++ ss.map (x :: ·)

def cutWidth (s : List Nat) : Nat :=
  (groups.filter fun g => g.any s.contains && g.any (fun x => !s.contains x)).length

theorem atom_regular :
    (List.range 10).all (fun p => (groups.filter fun g => g.contains p).length == 3) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem atom_irreducible :
    (subsets (List.range 10)).all (fun s => if 2 <= s.length && s.length <= 8 then 4 <= cutWidth s else true) = true := by decide

-- One nonpreferred BC (port 2) repairs D with a repeated cycle group
-- that also meets the zero BC at port 1.
def rows : List (List Label) :=
  [[1,2,3],[1,2,3],[1,3,2],[3,1,2],[1,3,2],[3,2,1],
   [1,2,3],[2,1,3],[3,1,2],[1,2,3]]

def getLabel (g p : Nat) : Label :=
  ((groups[g]!.zip rows[g]!).find? (fun q => q.1 == p)).map Prod.snd |>.getD 0

def eqAt (p a b : Nat) : Bool := getLabel a p == getLabel b p

def allBalanced : Bool :=
  (groups.zip rows).all fun (g,r) =>
    g.length == r.length && r.all (fun x => labels.contains x) &&
    r.foldl (fun a b => a ^^^ b) 0 == 0

theorem repaired_D :
    allBalanced = true ∧
    (getLabel 6 0, getLabel 7 0, getLabel 8 0) = (1,2,3) ∧
    eqAt 1 0 1 = true ∧ eqAt 3 2 3 = true ∧ eqAt 4 3 4 = true ∧
    eqAt 5 4 5 = true ∧ eqAt 6 5 0 = true ∧
    eqAt 2 1 9 = true ∧ eqAt 2 1 2 = false ∧
    eqAt 7 0 3 = false ∧ eqAt 8 1 4 = false ∧ eqAt 9 2 5 = false := by decide

end Pseudoforest21

#print axioms Pseudoforest21.cycle_obstruction
#print axioms Pseudoforest21.atom_regular
#print axioms Pseudoforest21.atom_irreducible
#print axioms Pseudoforest21.repaired_D
