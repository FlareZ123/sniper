import Std

namespace ForestComplete21

abbrev Label := Nat
def labels : List Label := [1,2,3]

def vectors (alphabet : List α) : Nat → List (List α)
  | 0 => [[]]
  | n+1 => alphabet.flatMap fun a => (vectors alphabet n).map (a :: ·)

-- The two-vertex gadget has parent edges a,b at a degree-3 vertex,
-- c at a degree-2 vertex, and one internal edge of colour d.
def gadgetOK (a b c d : Label) : Bool :=
  a != b && a != d && b != d && c != d

theorem exact_gadget :
    labels.all (fun a => labels.all (fun b => labels.all (fun c =>
      (labels.any (gadgetOK a b c)) == (a != b && (c == a || c == b))))) = true := by decide

-- Critical P*: core six-cycle 0..5, opposite midpoint pairs
-- (0,3) via 6, (1,4) via 7, (2,5) via 8. The third parent is 6.
-- Split preferred edge 2--3 into stubs to leaves 10 and 11;
-- 6--9 is the bridge stub connecting the rest of the graph.
def splitEdges : List (Nat × Nat) :=
  [(0,1),(1,2),(3,4),(4,5),(5,0),(0,6),(3,6),
   (1,7),(4,7),(2,8),(5,8),(6,9),(2,10),(3,11)]

def incident (a b : Nat × Nat) : Bool :=
  a.1 == b.1 || a.1 == b.2 || a.2 == b.1 || a.2 == b.2

def proper (es : List (Nat × Nat)) (cs : List Label) : Bool :=
  es.length == cs.length && cs.all (fun c => labels.contains c) &&
  (List.range es.length).all (fun i => (List.range es.length).all (fun j =>
    if i < j && incident es[i]! es[j]! then cs[i]! != cs[j]! else true))

def sameWitness : List Label := [1,2,1,3,2,3,2,3,2,3,1,1,1,3]
def diffWitness : List Label := [2,1,1,3,1,3,2,3,2,3,2,1,2,3]

theorem bridge_flexibility :
    proper splitEdges sameWitness = true ∧ proper splitEdges diffWitness = true ∧
    sameWitness[11]! = 1 ∧ sameWitness[12]! = 1 ∧
    diffWitness[11]! = 1 ∧ diffWitness[12]! = 2 := by decide

-- A second actual atom: all three parent groups lie in a single
-- preferred path, good exact shape can be lost when all BC are zero.
def groups : List (List Nat) :=
  [[0,1,5],[1,2,6],[0,2,3],[3,4,5],[0,4,6],[1,3],[2,4],[5,6]]

def subsets : List Nat → List (List Nat)
  | [] => [[]]
  | x :: xs => let ss := subsets xs; ss ++ ss.map (x :: ·)

def cutWidth (s : List Nat) : Nat :=
  (groups.filter fun g => g.any s.contains && g.any (fun x => !s.contains x)).length

theorem atom_regular :
    (List.range 7).all (fun p => (groups.filter fun g => g.contains p).length == 3) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem atom_irreducible :
    (subsets (List.range 7)).all (fun s => if 2 <= s.length && s.length <= 5 then 4 <= cutWidth s else true) = true := by decide

-- Path colours e0=a,e1,e2,e3,e4,e5=b.  The central parent label c
-- is e2 xor e3.  Tokens at the other four groups have the matching
-- t1 != t4, t2 != t5.  Canonical parent order (a,c,b).
def pathOK (a c b : Label) (inner : List Label) : Bool :=
  let es := a :: inner ++ [b]
  let ts := (es.zip es.tail).map fun (x,y) => x ^^^ y
  (es.zip es.tail).all (fun (x,y) => x != y) &&
    ts[2]! == c && ts[0]! != ts[3]! && ts[1]! != ts[4]!

def boundaryShapes : List (List Label) := [[1,1,1],[1,1,2],[1,2,1],[1,2,2],[1,2,3]]

def possibleShapes : List (List Label) :=
  boundaryShapes.filter fun p => (vectors labels 4).any (pathOK p[0]! p[1]! p[2]!)

theorem lost_good_shapes : possibleShapes = [[1,1,1],[1,2,1],[1,2,3]] := by decide

-- One nonpreferred BC (port 2) realizes previously impossible shape 112.
def rows : List (List Label) :=
  [[1,2,3],[2,1,3],[1,3,2],[2,3,1],[2,3,1],[1,1],[1,1],[1,1]]

def getLabel (g p : Nat) : Label :=
  ((groups[g]!.zip rows[g]!).find? (fun q => q.1 == p)).map Prod.snd |>.getD 0

def eqAt (p a b : Nat) : Bool := getLabel a p == getLabel b p

def allBalanced : Bool :=
  (groups.zip rows).all fun (g,r) =>
    g.length == r.length && r.all (fun x => labels.contains x) &&
    r.foldl (fun a b => a ^^^ b) 0 == 0

theorem repaired_good_shape :
    allBalanced = true ∧
    (getLabel 0 0, getLabel 2 0, getLabel 4 0) = (1,1,2) ∧
    eqAt 1 0 1 = true ∧ eqAt 3 2 3 = true ∧ eqAt 4 3 4 = true ∧
    eqAt 2 1 6 = true ∧ eqAt 2 1 2 = false ∧
    eqAt 5 0 3 = false ∧ eqAt 6 1 4 = false := by decide

-- Three closure tests, each requiring an unequal pair, ensure at
-- least two good exact-pair shapes.  Index i is the repeated pair.
theorem two_shapes : ∀ x y z : Bool,
    ((y || z) && (x || z) && (x || y)) =
    ((x && y) || (x && z) || (y && z)) := by decide

end ForestComplete21

#print axioms ForestComplete21.exact_gadget
#print axioms ForestComplete21.bridge_flexibility
#print axioms ForestComplete21.atom_regular
#print axioms ForestComplete21.atom_irreducible
#print axioms ForestComplete21.lost_good_shapes
#print axioms ForestComplete21.repaired_good_shape
#print axioms ForestComplete21.two_shapes
