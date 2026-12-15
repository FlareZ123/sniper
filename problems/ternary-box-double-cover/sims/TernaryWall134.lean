import Std

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TernaryWall134
abbrev Word := List Nat

def words : Nat → List Word
  | 0 => [[]]
  | n+1 => [0,1,2].flatMap (fun c => (words n).map (fun w => c :: w))

def validWord (d : Nat) (w : Word) : Bool :=
  w.length == d && w.all (fun c => c < 3)

def hit (t x : Word) : Bool :=
  t.length == x.length && (t.zip x).all (fun (a,b) => a != b)

def countAt (ts : List Word) (x : Word) : Nat :=
  (ts.filter (fun t => hit t x)).length

def skeleton (d : Nat) (ts : List Word) : Bool :=
  !ts.isEmpty && ts.all (validWord d) && ts.eraseDups.length == ts.length &&
  (words d).all (fun x => countAt ts x == 0 || countAt ts x == 2)

def C3 : List Word := [[0,0,0],[0,1,1],[1,2,0],[1,1,2],[2,2,1],[2,0,2]]
def C4 : List Word := [[0,0,0,0],[0,1,1,1],[1,2,0,0],[1,1,2,0],[1,1,1,2],
  [2,2,1,1],[2,0,2,1],[2,0,0,2]]
def Q : List Word := (List.range 3).flatMap (fun a => (List.range 3).map
  (fun b => [a,b,(a+b)%3,(a+2*b)%3]))

def bit (m i : Nat) : Nat := m / 2^(5-i) % 2

def colored (m : Nat) : List (Word × Nat) := C3.zip ((List.range 6).map (bit m))
def side (m c : Nat) : List Word := ((colored m).filter (fun p => p.2 == c)).map Prod.fst

-- Literal allowed words: their boxes avoid points covered twice by the same class.
def allowed (m : Nat) : List Word := (words 3).filter (fun z =>
  (words 3).all (fun x => !hit z x || (countAt (side m 0) x <= 1 && countAt (side m 1) x <= 1)))

def dist (u v : Word) : Nat := ((u.zip v).filter (fun (a,b) => a != b)).length

def parityAllowed (m : Nat) : List Word := (words 3).filter (fun z =>
  ((colored m).drop 1).all (fun (t,b) => (1 + dist t [0,0,0] + dist t z + dist [0,0,0] z) % 2 == b))

def sameSet (xs ys : List Word) : Bool := xs.length == ys.length && xs.all ys.contains && ys.all xs.contains

def extension (m : Nat) : List Word := (colored m).map (fun (t,b) => t ++ [b]) ++
  (allowed m).map (fun z => z ++ [2])

def aWeight (m : Nat) (t : Word) : Nat := ((allowed m).map (fun z => 2^(3-dist t z))).sum

def bWeight (m : Nat) (t : Word) (b : Nat) : Nat := ((side m (1-b)).map (fun u => 2^(3-dist t u))).sum

def cutTable : List (Nat × List Word × Nat) := [
 (1,[[2,0,2]],2),(2,[[2,2,1]],1),(4,[[1,1,2]],1),(7,[[0,1,2],[2,2,0]],4),
 (8,[[1,2,0]],2),(11,[[0,2,0],[2,1,2]],5),(13,[[0,0,2],[1,2,1]],5),
 (14,[[0,2,1],[1,0,2]],4),(16,[[0,1,1]],2),(19,[[1,1,1],[2,0,0]],5),
 (21,[[0,1,0],[2,2,2]],5),(22,[[1,1,0],[2,0,1]],4),
 (25,[[0,2,2],[1,0,1],[2,1,0]],6),(26,[[0,0,1],[1,2,2]],5),
 (28,[[1,0,0],[2,1,1]],5),(31,[[0,0,0]],8)]

def actualTable : List (Nat × List Word × Nat) :=
  ((List.range 32).filter (fun m => !(allowed m).isEmpty)).map
    (fun m => (m, allowed m, aWeight m [0,0,0]))

theorem literal_seeds : skeleton 3 C3 = true ∧ skeleton 4 C4 = true ∧ skeleton 4 Q = true := by decide

theorem literal_cut_table : actualTable = cutTable := by decide

theorem parity_matches_literal : (List.range 32).all (fun m => allowed m == parityAllowed m) = true := by decide

theorem valid_extensions_and_kraft : (List.range 32).all (fun m =>
  (allowed m).isEmpty || (skeleton 4 (extension m) && (colored m).all (fun (t,b) => aWeight m t == bWeight m t b))) = true := by decide

def perm (n : Nat) (p : List Nat) : Bool := p.length == n && (List.range n).all p.contains

def transform (p : List Nat) (maps : List (List Nat)) (w : Word) : Word :=
  (p.zip maps).map (fun (j,s) => s.getD (w.getD j 3) 3)

def witnessTable : List (Nat × List Nat × List (List Nat)) := [
 (7,[0,1,2,3],[[1,0,2],[2,1,0],[0,2,1],[0,1,2]]),
 (11,[0,2,1,3],[[1,0,2],[1,2,0],[2,0,1],[0,1,2]]),
 (13,[0,1,2,3],[[1,2,0],[1,2,0],[2,0,1],[0,1,2]]),
 (14,[0,2,1,3],[[1,2,0],[2,1,0],[0,2,1],[0,1,2]]),
 (19,[0,1,2,3],[[0,1,2],[0,1,2],[0,1,2],[0,1,2]]),
 (21,[0,1,3,2],[[1,0,2],[2,1,0],[0,1,2],[0,2,1]]),
 (22,[0,1,3,2],[[0,1,2],[0,1,2],[0,1,2],[0,1,2]]),
 (25,[0,1,2,3],[[0,1,2],[0,1,2],[0,1,2],[0,2,1]]),
 (26,[0,1,3,2],[[1,2,0],[1,2,0],[1,0,2],[2,0,1]]),
 (28,[0,2,1,3],[[0,2,1],[0,1,2],[0,1,2],[0,1,2]])]

def checkIso (w : Nat × List Nat × List (List Nat)) : Bool :=
  let (m,p,maps) := w
  let target := if (allowed m).length == 2 then C4 else Q
  perm 4 p && maps.length == 4 && maps.all (perm 3) &&
    sameSet ((extension m).map (transform p maps)) target

theorem all_nonsingleton_fibers_have_witnesses :
  ((List.range 32).filter (fun m => (allowed m).length >= 2)) = witnessTable.map Prod.fst := by decide

theorem all_witnesses_are_literal_isomorphisms : witnessTable.all checkIso = true := by decide

#print axioms literal_seeds
#print axioms literal_cut_table
#print axioms parity_matches_literal
#print axioms valid_extensions_and_kraft
#print axioms all_nonsingleton_fibers_have_witnesses
#print axioms all_witnesses_are_literal_isomorphisms
end TernaryWall134
