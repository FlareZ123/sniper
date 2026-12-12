import Std

namespace ForestCore21

abbrev Label := Nat
def labels : List Label := [1,2,3]

def vectors (alphabet : List α) : Nat → List (List α)
  | 0 => [[]]
  | n+1 => alphabet.flatMap fun a => (vectors alphabet n).map (a :: ·)

def transitions (c : List Label) : List Label :=
  (c.zip c.tail).map fun (a,b) => a ^^^ b

def pathOK (c : List Label) : Bool :=
  (c.zip c.tail).all fun (a,b) => a != b

def petersenD (c : List Label) : Bool :=
  let t := transitions c
  pathOK c && t[0]! != t[3]! && t[1]! != t[4]! && t[2]! != 3

-- The all-zero-BC obstruction: five path vertices between two parent
-- labels, opposite token pairings, and the third parent pair at the middle.
theorem petersen_D_obstruction :
    ((vectors labels 4).any fun inner => petersenD (1 :: inner ++ [2])) = false := by decide

-- Actual width-three irreducible port atom: 0 is parent, 1..4 BC,
-- 5..7 A; group indices 0..4 path triples, 5 parent pair,
-- 6 an auxiliary triple and 7,8 auxiliary pair groups.
def groups : List (List Nat) :=
  [[0,1,5],[1,2,6],[2,3,7],[3,4,5],[0,4,6],[0,7],
   [1,2,3],[4,7],[5,6]]

def ports := List.range 8

def subsets : List Nat → List (List Nat)
  | [] => [[]]
  | x :: xs => let ss := subsets xs; ss ++ ss.map (x :: ·)

def cutWidth (s : List Nat) : Nat :=
  (groups.filter fun g => g.any s.contains && g.any (fun x => !s.contains x)).length

theorem atom_regular :
    ports.all (fun p => (groups.filter fun g => g.contains p).length == 3) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem atom_irreducible :
    (subsets ports).all (fun s => if 2 <= s.length && s.length <= 6 then 4 <= cutWidth s else true) = true := by decide

-- One nonpreferred BC (port 2) is enough to repair D.
def rows : List (List Label) :=
  [[1,2,3],[2,1,3],[3,1,2],[1,3,2],[2,3,1],[3,3],
   [2,1,3],[1,1],[1,1]]

def getLabel (g p : Nat) : Label :=
  ((groups[g]!.zip rows[g]!).find? (fun q => q.1 == p)).map Prod.snd |>.getD 0

def eqAt (p a b : Nat) : Bool := getLabel a p == getLabel b p

def allBalanced : Bool :=
  (groups.zip rows).all fun (g,r) =>
    g.length == r.length && r.all (fun x => labels.contains x) &&
    r.foldl (fun a b => a ^^^ b) 0 == 0

theorem repaired_labels :
    allBalanced = true ∧
    (getLabel 0 0, getLabel 4 0, getLabel 5 0) = (1,2,3) ∧
    eqAt 1 0 1 = true ∧ eqAt 3 2 3 = true ∧ eqAt 4 3 4 = true ∧
    eqAt 2 1 6 = true ∧ eqAt 2 1 2 = false ∧
    eqAt 5 0 3 = false ∧ eqAt 6 1 4 = false ∧ eqAt 7 2 5 = false := by decide

-- A nonzero exceptional row coordinate selected unequal to the only
-- other possible contributing row cannot disappear in either case.
theorem anchor_noncancel : ∀ a b : Fin 4,
    a.val != 0 -> a != b -> ∀ take : Bool,
    a.val ^^^ (if take then b.val else 0) != 0 := by decide

-- The classical 46/17 critical-graph bound forces at most 12 degree-3
-- vertices in a critical theta core (two more core edges than a forest).
-- We formulate using t+1 core edges, degree-2 incidence 2*s=t-2.
theorem theta_bound (t s : Nat) (inc : 2*s + 2 = t)
    (avg : 46*(t+s) <= 17*(3*t+2*s)) : t <= 12 := by omega

end ForestCore21

#print axioms ForestCore21.petersen_D_obstruction
#print axioms ForestCore21.atom_regular
#print axioms ForestCore21.atom_irreducible
#print axioms ForestCore21.repaired_labels
#print axioms ForestCore21.anchor_noncancel
#print axioms ForestCore21.theta_bound
